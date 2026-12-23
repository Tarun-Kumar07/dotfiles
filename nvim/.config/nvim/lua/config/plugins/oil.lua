local oil = require("oil")

oil.setup({
  view_options = {
    show_hidden = true,
  },
  float = {
    max_width = 0.6,
    max_height = 0.6,
  },
})

vim.keymap.set("n", "<leader>o", function()
  oil.toggle_float(vim.fn.expand("%:p:h"))
end, { silent = true })

vim.keymap.set("n", "<leader>O", function()
  oil.toggle_float(vim.uv.cwd())
end, { silent = true })

local flash = require("flash")
flash.setup({})

vim.keymap.set({ "n", "x", "o" }, "s", function() flash.jump() end)
vim.keymap.set({ "n", "x", "o" }, "S", function() flash.treesitter() end)
vim.keymap.set("o", "r", function() flash.remote() end)
vim.keymap.set({ "o", "x" }, "R", function() flash.treesitter_search() end)
vim.keymap.set("c", "<c-s>", function() flash.toggle() end)

require("render-markdown").setup({
  latex = { enabled = true },
  bullet = {
    left_pad = 2,
  },
})
