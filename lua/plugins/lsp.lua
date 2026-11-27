local servers = { "html", "cssls", "gopls", "gleam", "templ" }

return {
  {
    "neovim/nvim-lspconfig",
    lazy = false,
    config = function()
      -- let blink advertise snippet/completion support
      local has_blink, blink = pcall(require, "blink.cmp")
      if has_blink then
        vim.lsp.config("*", { capabilities = blink.get_lsp_capabilities() })
      end

      vim.lsp.enable(servers)

      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
        callback = function(args)
          local function map(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = args.buf, desc = desc })
          end

          map("gd", require("telescope.builtin").lsp_definitions, "LSP definition")
          map("gr", require("telescope.builtin").lsp_references, "LSP references")
          map("gi", require("telescope.builtin").lsp_implementations, "LSP implementation")
          map("<leader>ra", vim.lsp.buf.rename, "LSP rename")
          map("<leader>ca", vim.lsp.buf.code_action, "LSP code action")
        end,
      })
    end,
  },
}
