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
		end,
	},
	{
		"datsfilipe/vesper.nvim",
		lazy = false,
		config = function()
			require("vesper").setup({
				transparent = true, -- Boolean: Sets the background to transparent
				italics = {
					comments = true, -- Boolean: Italicizes comments
					keywords = true, -- Boolean: Italicizes keywords
					functions = true, -- Boolean: Italicizes functions
					strings = true, -- Boolean: Italicizes strings
					variables = true, -- Boolean: Italicizes variables
				},
				overrides = {}, -- A dictionary of group names, can be a function returning a dictionary or a table.
				palette_overrides = {},
				vim.cmd.colorscheme("poimandres"),
			})
		end,
	},
}
