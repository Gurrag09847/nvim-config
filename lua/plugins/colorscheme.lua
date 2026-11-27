-- Zenwritten: the zero-hue, zero-saturation variant of the zenbones collection.
-- Greyscale syntax (contrast + bold/italic instead of color); color only for
-- diagnostics, diffs and search. Other built-ins: zenbones, neobones, vimbones,
-- rosebones, forestbones, nordbones, tokyobones, seoulbones, duckbones,
-- zenburned, kanagawabones.
return {
  {
    "zenbones-theme/zenbones.nvim",
    dependencies = { "rktjmp/lush.nvim" },
    lazy = false,
    priority = 1000,
    config = function()
      vim.o.background = "dark"
      vim.cmd.colorscheme "zenwritten"
    end,
  },
}
