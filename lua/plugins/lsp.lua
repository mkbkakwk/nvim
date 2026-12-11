return {
	{
		"neovim/nvim-lspconfig",

		dependencies = {
			"mason-org/mason.nvim",
			"saghen/blink.cmp",
			"b0o/schemastore.nvim",
		},

		config = function()
			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						runtime = {
							version = "LuaJIT",
						},

						completion = {
							callSnippet = "Replace",
						},
					},
				},
			})

			vim.lsp.config("yamlls", {
				settings = {
					yaml = {
						format = {
							enable = false,
						},

						schemaStore = {
							enable = false,
							url = "",
						},

						schemas = require("schemastore").yaml.schemas(),
					},
				},
			})

			vim.lsp.enable("lua_ls")
			vim.lsp.enable("clangd")
			vim.lsp.enable("yamlls")
		end,
	},
}
