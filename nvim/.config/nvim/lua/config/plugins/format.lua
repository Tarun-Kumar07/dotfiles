local conform = require("conform")

conform.setup({
	formatters_by_ft = {
		python = { "ruff_fix", "ruff_organize_imports", "ruff_format" },
		lua = { "stylua" },
		tex = { "tex-fmt" },
		plaintex = { "tex-fmt" },
		bib = { "tex-fmt" },
		markdown = { "prettier" },
		json = { "prettier" },
		yaml = { "prettier" },
	},
	format_on_save = function(bufnr)
		if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
			return
		end
		return {
			timeout_ms = 500,
			lsp_format = "fallback",
		}
	end,
})

vim.api.nvim_create_user_command("FormatDisable", function(args)
	if args.bang then
		vim.g.disable_autoformat = true
	else
		vim.b.disable_autoformat = true
	end
end, { bang = true })

vim.api.nvim_create_user_command("FormatEnable", function(args)
	if args.bang then
		vim.g.disable_autoformat = false
	else
		vim.b.disable_autoformat = false
	end
end, { bang = true })

vim.keymap.set({ "n", "v" }, "<leader>cf", function()
	conform.format({ async = true, lsp_format = "fallback" })
end)
