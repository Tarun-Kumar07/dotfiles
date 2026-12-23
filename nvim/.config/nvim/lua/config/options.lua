vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local o = vim.o

o.exrc = true
o.relativenumber = true
o.number = true
o.hlsearch = false
o.incsearch = true
o.hidden = true
o.errorbells = false

o.tabstop = 2
o.shiftwidth = 2
o.softtabstop = 2
o.expandtab = true
o.smartindent = true
o.wrap = false

o.backup = false
o.undofile = true
o.undodir = vim.fn.stdpath("state") .. "/undo"

o.scrolloff = 7
o.showmode = false
o.laststatus = 3
o.colorcolumn = "120"
o.signcolumn = "yes"
o.cursorline = true
o.cursorlineopt = "number"
o.cmdheight = 2
o.updatetime = 50
o.clipboard = "unnamed,unnamedplus"
o.conceallevel = 2
o.winborder = "rounded"
o.pumborder = "rounded"

vim.opt.shortmess:append("c")

vim.lsp.log.set_level(vim.log.levels.WARN)

vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
  callback = function()
    vim.hl.hl_op()
  end,
})
