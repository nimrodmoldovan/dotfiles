return {
	"xiyaowong/transparent.nvim",
	config = function()
		require("transparent").setup({
			-- Add any extra groups you want to clear
			extra_groups = {
				"NormalFloat", -- plugins like telescope or mason floating windows
				"NvimTreeNormal", -- if you use nvim-tree
			},
		})
		-- Enable transparency by default
		vim.cmd("TransparentEnable")
	end,
}
