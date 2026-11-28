-- Zenwritten: the zero-hue, zero-saturation variant of the zenbones collection.
-- Greyscale syntax (contrast + bold/italic instead of color); color only for
-- diagnostics, diffs and search. Other built-ins: zenbones, neobones, vimbones,
-- rosebones, forestbones, nordbones, tokyobones, seoulbones, duckbones,
-- zenburned, kanagawabones.
--
-- Whatever theme you pick with <leader>th is remembered in the state dir
-- (see lua/config/theme.lua), so it comes back on the next launch.
return {
  {
    "zenbones-theme/zenbones.nvim",
    dependencies = { "rktjmp/lush.nvim" },
    lazy = false,
    priority = 1000,
    config = function()
      vim.o.background = "dark"
      require("config.theme").load()
    end,
  },
}
