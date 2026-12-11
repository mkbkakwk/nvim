local map = vim.keymap.set

-- ========================================
-- Leader
-- ========================================

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- ========================================
-- Picker
-- ========================================

map("n", "<leader>ff", function()
	require("mini.pick").builtin.files()
end, { desc = "Find files" })

map("n", "<leader>fb", function()
	require("mini.pick").builtin.buffers()
end, { desc = "Find buffers" })

map("n", "<leader>fg", function()
	require("mini.pick").builtin.grep_live()
end, { desc = "Live grep" })

-- ========================================
-- Format
-- ========================================

map({ "n", "v" }, "<leader>cf", function()
	require("conform").format({
		async = true,
		lsp_format = "fallback",
	})
end, { desc = "Format code" })

-- ========================================
-- LSP
-- ========================================

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspKeymaps", {
		clear = true,
	}),

	callback = function(event)
		map("n", "gd", vim.lsp.buf.definition, {
			buffer = event.buf,
			silent = true,
			desc = "Go to definition",
		})

		map("n", "gD", vim.lsp.buf.declaration, {
			buffer = event.buf,
			silent = true,
			desc = "Go to declaration",
		})
	end,
})
