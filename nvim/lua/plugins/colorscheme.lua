return {
	{
		"maxmx03/fluoromachine.nvim",
		lazy = false,
		config = function()
			local fm = require("fluoromachine")

			fm.setup({
				glow = true,
				theme = "fluoromachine",
				transparent = true,
			})
		end,
	},
	{
		"bjarneo/ash.nvim",
	},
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
		config = function()
			require("poimandres").setup({})
		end,
	},
	{
		"pbrisbin/vim-colors-off",
		lazy = false,
		config = function()
			vim.g.colors_off_a_little = 1
		end,
	},
	{
		"datsfilipe/vesper.nvim",
		lazy = false,
		priority = 1000,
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
			})
			vim.cmd.colorscheme("vesper")
		end,
	},
}
