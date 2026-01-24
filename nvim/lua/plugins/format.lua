return {
	"stevearc/conform.nvim",
	opts = {
		formatters_by_ft = {

			lua = { "stylua" },

			go = { "gofumpt", "goimports" }, -- Uses tools you saw in Mason

			python = { "isort", "black" },
			javascript = { "prettier" },
			typescript = { "prettier" },
			javascriptreact = { "prettier" },
			typescriptreact = { "prettier" },
		},
		format_on_save = {
			lsp_format = "fallback",

			timeout_ms = 500,
		},
	},
}
