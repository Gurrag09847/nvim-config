-- Remembers the colorscheme chosen from the theme picker (<leader>th) across
-- restarts. The name lives in Neovim's state dir, not in this config, so
-- switching themes never touches the repo.
local M = {}

local default = "zenwritten"
local state_file = vim.fs.joinpath(vim.fn.stdpath "state", "theme")

-- Only start recording changes once the startup theme has been applied, so
-- lazy's install/fallback schemes can't overwrite the saved choice.
local recording = false

local function read()
  local fd = io.open(state_file, "r")
  if not fd then
    return nil
  end
  local name = vim.trim(fd:read "*l" or "")
  fd:close()
  return name ~= "" and name or nil
end

function M.save(name)
  if not name or name == "" then
    return
  end
  local fd = io.open(state_file, "w")
  if not fd then
    return
  end
  fd:write(name, "\n")
  fd:close()
end

local function apply(name)
  return pcall(vim.cmd.colorscheme, name)
end

-- Apply the remembered theme, falling back to the default if it is gone.
function M.load()
  local saved = read()
  if not (saved and apply(saved)) then
    apply(default)
    -- Overwrite the stale name so we don't hit the fallback every launch.
    M.save(vim.g.colors_name or default)
  end
  recording = true
end

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("ThemePersist", { clear = true }),
  callback = function()
    if recording and vim.g.colors_name then
      M.save(vim.g.colors_name)
    end
  end,
})

return M
