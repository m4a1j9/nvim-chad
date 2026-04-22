return {
  "isak102/telescope-git-file-history.nvim",
  dependencies = { "tpope/vim-fugitive", "nvim-lua/plenary.nvim" },
  event = "VeryLazy",
  config = function()
    require("telescope").load_extension("git_file_history")
  end,
}
