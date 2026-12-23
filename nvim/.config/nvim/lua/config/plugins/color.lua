require("catppuccin").setup({
  flavour = "mocha",
  transparent_background = true,
  integrations = {
    blink_cmp = true,
    flash = true,
    fzf = true,
    gitsigns = true,
    render_markdown = true,
    treesitter = true,
  },
})

vim.cmd.colorscheme("catppuccin")

require("lualine").setup({
  options = {
    theme = "catppuccin-nvim",
    globalstatus = true,
  },
})

require("indentmini").setup({
  only_current = true,
})

require("twilight").setup({
  dimming = { alpha = 0.5 },
  context = 20,
})
