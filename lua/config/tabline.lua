-- Minimal, dependency-free tab bar: one entry per listed buffer, colored from
-- the current theme (so it follows zenwritten and any other colorscheme).
local M = {}

local active = "MinimalTabActive"
local inactive = "MinimalTabInactive"
local fill = "MinimalTabFill"

local function define_highlights()
  local function hl(name, key)
    local group = vim.api.nvim_get_hl(0, { name = name, link = false })
    return group[key]
  end

  local normal_fg, normal_bg = hl("Normal", "fg"), hl("Normal", "bg")
  local comment_fg = hl("Comment", "fg") or normal_fg
  local cursorline_bg = hl("CursorLine", "bg") or normal_bg

  vim.api.nvim_set_hl(0, active, { fg = normal_fg, bg = cursorline_bg, bold = true })
  vim.api.nvim_set_hl(0, inactive, { fg = comment_fg, bg = normal_bg })
  vim.api.nvim_set_hl(0, fill, { bg = normal_bg })
end

local function label(buf)
  local name = vim.api.nvim_buf_get_name(buf)
  local text = name == "" and "[No Name]" or vim.fn.fnamemodify(name, ":t")
  if vim.bo[buf].modified then
    text = text .. " +"
  end
  return text
end

local function render()
  local current = vim.api.nvim_get_current_buf()
  local width = vim.o.columns
  local used = 0
  local segments = {}

  for _, info in ipairs(vim.fn.getbufinfo { buflisted = 1 }) do
    local text = label(info.bufnr)
    if used + #text + 2 > width then
      break
    end
    used = used + #text + 2
    local group = info.bufnr == current and active or inactive
    segments[#segments + 1] = string.format("%%#%s# %s ", group, text)
  end

  return table.concat(segments) .. string.format("%%#%s#%%=", fill)
end

function M.setup()
  define_highlights()
  _G.minimal_tabline = render
  vim.o.showtabline = 2
  vim.o.tabline = "%!v:lua.minimal_tabline()"

  vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("MinimalTabline", { clear = true }),
    callback = define_highlights,
  })
end

return M
