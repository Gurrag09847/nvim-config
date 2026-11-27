return {
  {
    "saghen/blink.cmp",
    version = "1.*",
    lazy = false,
    priority = 100,
    opts = {
      keymap = {
        preset = "default",
        -- <Tab> / <S-Tab> walk the suggestion list; when no menu is open they
        -- jump snippets, otherwise fall back to their normal indent behaviour.
        ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
        ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
        -- <CR> picks the highlighted suggestion, and is a plain newline when
        -- the menu is closed
        ["<CR>"] = { "accept", "fallback" },
      },
      completion = { documentation = { auto_show = false } },
      sources = { default = { "lsp", "path", "buffer" } },
    },
  },
}
