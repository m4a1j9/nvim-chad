vim.g.base46_cache = vim.fn.stdpath "data" .. "/base46/"
vim.g.mapleader = " "

-- bootstrap lazy and all plugins
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system { "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath }
end

vim.opt.rtp:prepend(lazypath)

local lazy_config = require "configs.lazy"

-- load plugins
require("lazy").setup({
  {
    "NvChad/NvChad",
    lazy = false,
    branch = "v2.5",
    import = "nvchad.plugins",
  },

  { import = "plugins" },

  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },
}, lazy_config)

-- load theme
dofile(vim.g.base46_cache .. "defaults")
dofile(vim.g.base46_cache .. "statusline")
vim.cmd "colorscheme tokyonight"

require "options"
require "autocmds"

vim.schedule(function()
  require "mappings"
end)

-- Disabling treesitter during insert mode
vim.api.nvim_create_autocmd("InsertEnter", {
  pattern = "*",
  callback = function(args)
    if vim.api.nvim_buf_line_count(args.buf) > 100 then
      vim.treesitter.stop(args.buf)
    end
  end,
})

vim.api.nvim_create_autocmd("InsertLeave", {
  pattern = "*",
  callback = function(args)
    if vim.api.nvim_buf_line_count(args.buf) > 100 then
      pcall(vim.treesitter.start, args.buf)
    end
  end,
})

-- Номера строк
vim.opt.number = true
-- Первая строка всегда под курсором
vim.opt.relativenumber = true
-- Активная строка всегда по центру
vim.opt.scrolloff = 999

-- Отменить авто-перенос строк
vim.opt.wrap = false
