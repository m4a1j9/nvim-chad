return {
	"rmagatti/auto-session",
	lazy = false,
	priority = 1000,
	dependencies = {
		"nvim-telescope/telescope.nvim", -- Only needed if you want to use sesssion lens
	},
	config = function()
		require("auto-session").setup({
			lazy_support = true,
			suppressed_dirs = { "~/", "~/Projects", "~/Downloads", "/" },
		})
	end,
}
