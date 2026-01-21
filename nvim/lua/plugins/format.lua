return {
	"stevearc/conform.nvim",
	opts = {
		formatters_by_ft = {

			lua = { "stylua" },

			go = { "gofumpt", "goimports" }, -- Uses tools you saw in Mason

			python = { "isort", "black" },
		},
		format_on_save = {
			-- I recommend these options. See :help conform.format for details.
			lsp_format = "fallback",

			timeout_ms = 500,
		},
	},
}
