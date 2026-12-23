local ls = require("luasnip")

ls.config.set_config({
  history = true,
  updateevents = "TextChanged,TextChangedI",
  enable_autosnippets = true,
})

require("luasnip.loaders.from_vscode").lazy_load()
require("luasnip-latex-snippets").setup({
  use_treesitter = true,
  allow_on_markdown = true,
})

vim.keymap.set({ "i", "s" }, "<C-K>", function() ls.jump(1) end, { silent = true })
vim.keymap.set({ "i", "s" }, "<C-J>", function() ls.jump(-1) end, { silent = true })
vim.keymap.set({ "i", "s" }, "<C-E>", function()
  if ls.choice_active() then
    ls.change_choice(1)
  end
end, { silent = true })

require("blink.cmp").setup({
  keymap = { preset = "default" },
  appearance = {
    nerd_font_variant = "mono",
  },
  completion = {
    documentation = { auto_show = true },
  },
  snippets = {
    preset = "luasnip",
  },
  signature = { enabled = true },
  sources = {
    default = { "lsp", "path", "snippets" },
  },
})
