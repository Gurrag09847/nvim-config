local autocmd = vim.api.nvim_create_autocmd

-- treesitter highlighting wherever a parser is installed
autocmd("FileType", {
  group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
  callback = function()
    pcall(vim.treesitter.start)
  end,
})

-- flash yanked region
autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("UserYank", { clear = true }),
  callback = function()
    vim.hl.on_yank { timeout = 150 }
  end,
})
