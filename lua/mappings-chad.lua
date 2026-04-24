local map = vim.keymap.set

map("n", "<Esc>", "<cmd>noh<CR>", { desc = "general clear highlights" })

-- omg wt a slop
map({ "n", "x" }, "<leader>gf", function()
  local bufnr = vim.api.nvim_get_current_buf()
  local eslint = vim.lsp.get_clients({ bufnr = bufnr, name = "eslint" })[1]

  local function run_prettier()
    require("conform").format { async = false, lsp_fallback = true, bufnr = bufnr }
  end

  if not eslint then
    run_prettier()
    return
  end

  local encoding = eslint.offset_encoding or "utf-16"
  local params = {
    textDocument = vim.lsp.util.make_text_document_params(bufnr),
    range = {
      start = { line = 0, character = 0 },
      ["end"] = { line = 0, character = 0 },
    },
    context = { only = { "source.fixAll.eslint" }, diagnostics = {} },
  }

  eslint:request("textDocument/codeAction", params, function(_, result)
    for _, action in ipairs(result or {}) do
      if action.edit then
        vim.lsp.util.apply_workspace_edit(action.edit, encoding)
      end
    end
    vim.schedule(run_prettier)
  end, bufnr)
end, { desc = "general format file" })
