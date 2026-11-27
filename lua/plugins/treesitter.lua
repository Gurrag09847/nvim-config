local parsers = { "vim", "lua", "vimdoc", "html", "css", "go", "gleam", "templ" }

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local ts = require "nvim-treesitter"
      ts.setup()

      -- install missing parsers in the background on startup
      vim.schedule(function()
        pcall(ts.install, parsers)
      end)
    end,
  },
}
