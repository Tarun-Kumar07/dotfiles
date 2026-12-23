local ts = require("nvim-treesitter")

ts.setup({})
ts.install({
  "c",
  "html",
  "lua",
  "python",
  "latex",
  "markdown",
  "markdown_inline",
  "rust",
  "vim",
  "vimdoc",
  "query",
  "yaml",
})

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("treesitter-start", { clear = true }),
  callback = function(ev)
    pcall(vim.treesitter.start, ev.buf)
  end,
})
