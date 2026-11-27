-- Per-project ignore list for the fuzzy finder.
--
-- Drop a `.nvimignore` file in the project root (git root if there is one):
--
--   # folders the picker should never walk into
--   assets
--   dist/
--   vendor/generated
--
-- One pattern per line, `#` starts a comment, trailing slashes are optional.
-- The patterns are handed to Telescope as `file_ignore_patterns`.
local M = {}

local roots = {}

local function project_root(cwd)
  local out = vim.fn.systemlist { "git", "-C", cwd, "rev-parse", "--show-toplevel" }
  if vim.v.shell_error == 0 and out[1] and out[1] ~= "" then
    return out[1]
  end
  return cwd
end

-- "assets" / "vendor/generated" -> `assets[\/]` / `vendor[\/]generated[\/]`
-- (Telescope matches these against full paths, which use `\` on Windows)
local function to_pattern(entry)
  local parts = {}
  for piece in entry:gmatch "[^/\\]+" do
    parts[#parts + 1] = vim.pesc(piece)
  end
  if #parts == 0 then
    return nil
  end
  return table.concat(parts, "[\\/]") .. "[\\/]"
end

function M.patterns()
  local cwd = vim.fn.getcwd()
  roots[cwd] = roots[cwd] or project_root(cwd)

  local patterns = {}
  local ok, lines = pcall(vim.fn.readfile, roots[cwd] .. "/.nvimignore")
  if ok then
    for _, line in ipairs(lines) do
      local entry = vim.trim(line)
      if entry ~= "" and not entry:match "^#" then
        local pattern = to_pattern((entry:gsub("[\\/]+$", "")))
        if pattern then
          patterns[#patterns + 1] = pattern
        end
      end
    end
  end

  return patterns
end

-- Re-read the ignore list when the working directory changes, so switching
-- projects picks up that project's `.nvimignore`.
function M.watch(on_change)
  vim.api.nvim_create_autocmd({ "DirChanged", "BufEnter" }, {
    group = vim.api.nvim_create_augroup("UserNvimIgnore", { clear = true }),
    callback = function()
      on_change(M.patterns())
    end,
  })
end

return M
