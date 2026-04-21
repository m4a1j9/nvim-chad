local map = vim.keymap.set

map("n", "<Esc>", "<cmd>noh<CR>", { desc = "general clear highlights" })

map({ "n", "x" }, "<leader>gf", function()
  require("conform").format { async = true, lsp_fallback = true }
end, { desc = "general format file" })
