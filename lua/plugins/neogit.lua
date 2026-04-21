return {
	"NeogitOrg/neogit",
  event = "VeryLazy",
	dependencies = {
		"nvim-lua/plenary.nvim", -- required
		"sindrets/diffview.nvim", -- optional - Diff integration
	},
	config = function ()
    require("neogit").setup({
      integrations = {
        diffview = true,
      },
    })
	end,
}
