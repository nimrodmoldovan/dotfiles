return {
	{
		"rose-pine/neovim",
		name = "rose-pine",
		lazy = false,
	},
	{
		"AlexvZyl/nordic.nvim",
		lazy = false,
	},
	{
		"olivercederborg/poimandres.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("poimandres").setup({})
			vim.cmd.colorscheme("poimandres")
		end,
	},
	{
		"datsfilipe/vesper.nvim",
		lazy = false,
	},
}
