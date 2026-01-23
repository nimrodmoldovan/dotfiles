return {
	"pmizio/typescript-tools.nvim",
	dependencies = { "nvim-lua/plenary.nvim", "neovim/nvim-lspconfig" },
	config = function()
		local lsp_zero = require("lsp-zero")

		require("typescript-tools").setup({
			on_attach = function(client, bufnr)
				-- This ensures 'gd', 'K', and other lsp-zero maps work
				lsp_zero.default_keymaps({ buffer = bufnr })

				-- OPTIONAL: Add a specific keymap for organizing imports
				vim.keymap.set(
					"n",
					"<leader>oi",
					":TSToolsOrganizeImports<CR>",
					{ buffer = bufnr, desc = "Organize Imports" }
				)
			end,
			settings = {
				separate_diagnostic_server = true,
				publish_diagnostic_on = "insert_leave",
				expose_as_code_action = "all",
				-- Recommended: include these to get better auto-imports
				tsserver_file_preferences = {
					includeCompletionsForModuleExports = true,
					quotePreference = "single",
				},
			},
		})
	end,
}
