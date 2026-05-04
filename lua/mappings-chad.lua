local map = vim.keymap.set

map("n", "<Esc>", "<cmd>noh<CR>", { desc = "general clear highlights" })

map({ "n", "x" }, "<leader>gf", function()
  require("conform").format { async = false, lsp_fallback = true, timeout_ms = 5000 }
end, { desc = "general format file" })
