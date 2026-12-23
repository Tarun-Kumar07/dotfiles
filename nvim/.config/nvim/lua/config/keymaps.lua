local map = vim.keymap.set

map("n", "<space><space>x", "<cmd>source %<CR>")
map("n", "<space>x", ":.lua<CR>")
map("v", "<space>x", ":lua<CR>")

map("n", "q[", "<cmd>cprevious<CR>")
map("n", "q]", "<cmd>cnext<CR>")
map("n", "Q[", "<cmd>cfirst<CR>")
map("n", "Q]", "<cmd>clast<CR>")

map("n", "qt", function()
  for _, win in ipairs(vim.fn.getwininfo()) do
    if win.quickfix == 1 then
      vim.cmd("cclose")
      return
    end
  end
  vim.cmd("copen")
end)

map("n", "<leader>tw", "<cmd>Twilight<CR>")
