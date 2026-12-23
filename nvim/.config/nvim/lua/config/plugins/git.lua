local map = vim.keymap.set

map("n", "<leader>go", "<cmd>vertical Git<CR>", { silent = true })
map({ "n", "v" }, "<leader>dl", "<cmd>diffget //2<CR>")
map({ "n", "v" }, "<leader>dr", "<cmd>diffget //3<CR>")
map({ "n", "v" }, "<leader>dp", "<cmd>diffput //1<CR>")

require("gitsigns").setup({})
