vim.diagnostic.config({
  virtual_text = true,
  signs = true,
})

vim.lsp.config("*", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
})

vim.lsp.enable({
  "lua_ls",
  "pyright",
  "clangd",
  "cmake",
  "marksman",
  "rust_analyzer",
  "texlab",
})

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
  callback = function(ev)
    local map = function(keys, func)
      vim.keymap.set("n", keys, func, { buffer = ev.buf })
    end

    map("gd", vim.lsp.buf.definition)
    map("gD", vim.lsp.buf.declaration)
    map("gr", vim.lsp.buf.references)
    map("gi", vim.lsp.buf.implementation)
    map("<space>D", vim.lsp.buf.type_definition)
    map("K", vim.lsp.buf.hover)
    map("<C-k>", vim.lsp.buf.signature_help)
    map("<space>rn", vim.lsp.buf.rename)
    map("<space>ca", vim.lsp.buf.code_action)
    map("gl", vim.diagnostic.open_float)
    map("<space>q", vim.diagnostic.setqflist)
  end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
  group = vim.api.nvim_create_augroup("lsp-format", { clear = true }),
  callback = function(ev)
    if #vim.lsp.get_clients({ bufnr = ev.buf, method = "textDocument/formatting" }) > 0 then
      vim.lsp.buf.format({ bufnr = ev.buf, async = false })
    end
  end,
})
