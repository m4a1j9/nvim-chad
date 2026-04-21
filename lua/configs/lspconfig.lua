require("nvchad.configs.lspconfig").defaults()

local servers = {
  "ts_ls",
  "html",
  "cssls",
  "css_variables",
  "cssmodules_ls",
  "lua_ls",
  "eslint",
}
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers 
