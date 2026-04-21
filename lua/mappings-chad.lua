local map = vim.keymap.set

map("n", "<Esc>", "<cmd>noh<CR>", { desc = "general clear highlights" })

map({ "n", "x" }, "<leader>gf", function()
  local bufnr = vim.api.nvim_get_current_buf()
  local eslint = vim.lsp.get_clients({ bufnr = bufnr, name = "eslint" })[1]

  local function run_prettier()
    require("conform").format({ async = false, lsp_fallback = true, bufnr = bufnr })
  end

  if eslint then
    vim.lsp.buf.code_action({
      context = { only = { "source.fixAll.eslint" }, diagnostics = {} },
      apply = true,
    })
    -- code_action is async; defer prettier slightly so eslint applies first
    vim.defer_fn(run_prettier, 200)
  else
    run_prettier()
  end
end, { desc = "general format file" })
