# Neovim config

Minimal, plain [lazy.nvim](https://github.com/folke/lazy.nvim) setup — no NvChad, no distribution.

- Telescope (fuzzy finder), nvim-treesitter, LSP via nvim-lspconfig, blink.cmp completion, mini.pairs (auto-closing brackets and quotes), conform (format on save), which-key
- Buffer tab bar is hand-rolled in `lua/config/tabline.lua` (no plugin), colors derived from the theme
- Fuzzy finder skips the folders listed in a project's `.nvimignore` (`lua/config/ignore.lua`)
- Theme: `zenwritten` (zenbones' zero-saturation variant), `lua/plugins/colorscheme.lua`; a theme picked with `<leader>th` is remembered across restarts (`lua/config/theme.lua`)

## Layout

```
init.lua              leader + lazy bootstrap
lua/config/           options, keymaps, autocmds, term helper, lazy settings
lua/plugins/          one file per plugin
```
