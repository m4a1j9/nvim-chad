return {
  "pmizio/typescript-tools.nvim",
  dependencies = { "nvim-lua/plenary.nvim", "neovim/nvim-lspconfig" },
  ft = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
  opts = {
    settings = {
      tsserver_max_memory = "auto",
      expose_as_code_action = "all",
      complete_function_calls = false,
      include_completions_with_insert_text = true,
    },
  },
}
