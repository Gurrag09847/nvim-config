-- Minimal terminal helper: plain splits for new terminals and stable,
-- toggleable (horizontal / vertical / floating) terminals.
local M = {}

local buffers = {}

local function buf_for(id)
  if buffers[id] and vim.api.nvim_buf_is_valid(buffers[id]) then
    return buffers[id]
  end

  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_call(buf, function()
    vim.fn.termopen(vim.o.shell)
  end)
  buffers[id] = buf
  return buf
end

local function win_for(buf)
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    if vim.api.nvim_win_get_buf(win) == buf then
      return win
    end
  end
end

function M.new(pos)
  vim.cmd(pos == "vsp" and "vsplit | terminal" or "split | terminal")
  vim.cmd "startinsert"
end

function M.toggle(opts)
  local buf = buf_for(opts.id or opts.pos)
  local win = win_for(buf)

  if win then
    vim.api.nvim_win_hide(win)
    return
  end

  if opts.pos == "float" then
    local width = math.floor(vim.o.columns * 0.8)
    local height = math.floor(vim.o.lines * 0.8)
    win = vim.api.nvim_open_win(buf, true, {
      relative = "editor",
      width = width,
      height = height,
      row = math.floor((vim.o.lines - height) / 2),
      col = math.floor((vim.o.columns - width) / 2),
      style = "minimal",
      border = "rounded",
    })
  else
    vim.cmd(opts.pos == "vsp" and "botright vsplit" or "botright split")
    win = vim.api.nvim_get_current_win()
    vim.api.nvim_win_set_buf(win, buf)
  end

  vim.wo[win].number = false
  vim.wo[win].relativenumber = false
  vim.wo[win].signcolumn = "no"
  vim.cmd "startinsert"
end

return M
