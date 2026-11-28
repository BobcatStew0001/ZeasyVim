-- Colors: tokyonight (LazyVim's default). Styles: "storm", "moon", "night", "day".
-- Try others live with <leader>uC.
return {
  {
    "folke/tokyonight.nvim",
    priority = 1000, -- load before everything else so the UI is colored from the start
    opts = { style = "moon" },
    config = function(_, opts)
      require("tokyonight").setup(opts)
      vim.cmd.colorscheme("tokyonight")
    end,
  },
  { "catppuccin/nvim", name = "catppuccin", lazy = true }, -- spare theme: :colorscheme catppuccin
}
