local function gh(repo)
  return "https://github.com/" .. repo
end

vim.api.nvim_create_autocmd("PackChanged", {
  group = vim.api.nvim_create_augroup("pack-hooks", { clear = true }),
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == "LuaSnip" and (kind == "install" or kind == "update") then
      vim.system({ "make", "install_jsregexp" }, { cwd = ev.data.path }):wait()
    end
    if name == "nvim-treesitter" and kind == "update" then
      if not ev.data.active then
        vim.cmd.packadd("nvim-treesitter")
      end
      pcall(vim.cmd, "TSUpdate")
    end
  end,
})

vim.pack.add({
  { src = gh("catppuccin/nvim"), name = "catppuccin" },
  gh("nvim-tree/nvim-web-devicons"),
  gh("nvim-lualine/lualine.nvim"),
  gh("nvimdev/indentmini.nvim"),
  gh("folke/twilight.nvim"),

  gh("stevearc/oil.nvim"),
  gh("folke/flash.nvim"),
  gh("ibhagwan/fzf-lua"),
  gh("MeanderingProgrammer/render-markdown.nvim"),

  gh("tpope/vim-fugitive"),
  gh("lewis6991/gitsigns.nvim"),

  { src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },

  { src = gh("L3MON4D3/LuaSnip"), version = vim.version.range("2.*") },
  gh("rafamadriz/friendly-snippets"),
  gh("iurimateus/luasnip-latex-snippets.nvim"),
  { src = gh("saghen/blink.cmp"), version = vim.version.range("1.*") },

  gh("neovim/nvim-lspconfig"),
  gh("stevearc/conform.nvim"),
})
