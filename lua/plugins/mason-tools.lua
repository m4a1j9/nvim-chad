return {
  "WhoIsSethDaniel/mason-tool-installer.nvim",
  dependencies = { "mason-org/mason.nvim" },
  lazy = false,
  config = function()
    require("mason-tool-installer").setup({
      ensure_installed = {
        -- LSPs
        "lua-language-server",
        "html-lsp",
        "css-lsp",
        -- Formatters / Linters
        "stylua",
        "prettierd",
        "eslint_d",
      },
      auto_update = false,
      run_on_start = true,
    })

    -- If setup ran after VimEnter (e.g. on :Lazy reload), kick install now.
    if vim.v.vim_did_enter == 1 then
      vim.cmd("MasonToolsInstall")
    end
  end,
}
