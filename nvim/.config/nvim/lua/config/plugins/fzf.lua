local fzf = require("fzf-lua")
local path = require("fzf-lua.path")

fzf.setup({
  winopts = {
    border = "rounded",
    preview = {
      layout = "horizontal",
      horizontal = "right:55%",
    },
  },
  files = {
    hidden = true,
  },
})

local map = vim.keymap.set

map("n", "<leader>ff", fzf.files)
map("n", "<leader>fg", fzf.git_files)
map("n", "<leader>fb", fzf.buffers)
map("n", "<leader>fh", fzf.helptags)
map("n", "<leader>lg", fzf.live_grep)
map("n", "<leader>fs", fzf.lsp_document_symbols)
map("n", "<leader>fS", fzf.lsp_live_workspace_symbols)
map("n", "<leader>ps", fzf.grep)
map("n", "<leader>gs", fzf.git_status)
map("n", "<leader>gc", fzf.git_commits)
map("n", "<leader>gbc", fzf.git_bcommits)

map("n", "<leader>en", function()
  fzf.files({
    cwd = vim.fs.joinpath(vim.fn.stdpath("data"), "site", "pack", "core", "opt"),
    actions = {
      default = function(selected, opts)
        if not selected or not selected[1] then
          return
        end
        local file = path.entry_to_file(selected[1], opts).path
        if file then
          vim.cmd("view " .. vim.fn.fnameescape(file))
          vim.bo.readonly = true
          vim.bo.modifiable = false
        end
      end,
    },
  })
end)
