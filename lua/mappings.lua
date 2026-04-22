require "mappings-chad"

local copy_path_to_system_clipboard = require("plugins.tree.utils.copy_path_to_system_clipboard")
local paste_from_system_clipboard = require("plugins.tree.utils.paste_from_system_clipboard")

-- add yours here

local map = vim.keymap.set

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

-- Delete unused keymaps --
-- Toggle comment
vim.keymap.del("n", "gcc")

-- Set new maps --

local opts = {
  noremap = true,
  silent = true,
}

--===== native =====--

-- Move thorugh windows --

opts.desc = "Go to the left window"
map("n", "<A-h>", ":wincmd h<CR>", opts)

opts.desc = "Go to the bottom window"
map("n", "<A-j>", ":wincmd j<CR>", opts)

opts.desc = "Go to the top window"
map("n", "<A-k>", ":wincmd k<CR>", opts)

opts.desc = "Go to the right window"
map("n", "<A-l>", ":wincmd l<CR>", opts)

-- shared keys --

map("n", ";", ":")

opts.desc = "Get relative file path"
map(
  "n",
  "cp",
  ":let @a = substitute(expand('%:p'), '.*\\/src', 'src', '') .. ':' .. line('.') | call system('xclip -selection clipboard', @a)<CR>",
  opts
)

opts.desc = "Edit macro"
map("n", "<leader>em", function()
  local register = vim.fn.input("Input the register to edit: ")
  if register == "" then
    return
  end
  -- open a new buffer
  vim.cmd("new")
  -- put a entered register
  vim.cmd("put " .. register)
  -- sen a simple action after that
  vim.api.nvim_feedkeys("A", "n", false)
end, opts)

opts.desc = "Save macro"
map("n", "<leader>sm", function()
  local register = vim.fn.input("Input the register to save: ")
  if register == "" then
    return
  end
  vim.api.nvim_feedkeys('"' .. register .. "yy", "n", false)
  vim.cmd("bd!")
end, opts)

-- Search highlighted --

opts.desc = "Search for highlighted text in current buffer"
map("v", "/s", 'y/<C-R>"<CR>', opts)

opts.desc = "Show off search highlight"
map("n", "<leader>nh", ":nohlsearch<CR>", opts)

-- mass replace shortcut

map("v", "/rr", 'y:%s/<C-R>"//g<Left><Left>', { noremap = true, desc = "Mass replace" })
map("v", "/rc", 'y:%s/<C-R>"//gc<Left><Left><Left>', { noremap = true, desc = "Mass replace with asking" })
map(
  "v",
  "/ri",
  'y:%s/<C-R>"//gi<Left><Left><Left>',
  { noremap = true, desc = "Mass replace with case sentetive" }
)
map(
  "v",
  "/ra",
  'y:%s/<C-R>"//gci<Left><Left><Left><Left>',
  { noremap = true, desc = "Mass replace with case and asking" }
)
-- g => global search
-- c => Ask for confirmation first
-- i => Case insensitive

opts.desc = "Exit terminal mode"
map("t", "<Esc>", "<C-\\><C-n>", opts)

--===== native end =====--

--===== plugins =====--

-- Tabs (tabufline) --

if require("nvconfig").ui.tabufline.enabled then
  map("n", "<tab>", function()
    require("nvchad.tabufline").next()
  end, { desc = "Next buffer" })

  map("n", "<S-tab>", function()
    require("nvchad.tabufline").prev()
  end, { desc = "Prev buffer" })

  map("n", "<leader>x", function()
    require("nvchad.tabufline").close_buffer()
  end, { desc = "Close buffer" })

  map("n", "<leader>ww", function()
    require("nvchad.tabufline").closeAllBufs(false)
  end, { desc = "Close others buffers" })
end

-- Telescope in specific dirrectory --

opts.desc = "Search in specific dir"
map("n", "<leader>fd", "<cmd>Telescope dir live_grep<CR>", opts)

opts.desc = "Find files in specific dir"
map("n", "<leader>fs", "<cmd>Telescope dir find_files<CR>", opts)

-- Telescope --

local builtin = require("telescope.builtin")

opts.desc = "Find files"
map("n", "<leader>ff", builtin.find_files, opts)

opts.desc = "Search"
map("n", "<leader>fg", builtin.live_grep, opts)

opts.desc = "Search exact word"
map("n", "<leader>fw", 'yiw:Telescope live_grep<CR>\\<<C-R>"\\><Left><Left>', opts)

opts.desc = "Find buffer"
map("n", "<leader>fb", builtin.buffers, opts)

opts.desc = "Find tags"
map("n", "<leader>fh", builtin.help_tags, opts)

opts.desc = "Recent files"
map("n", "<leader>fo", builtin.oldfiles, opts)

opts.desc = "Global search highlighted"
map("v", "/fs", 'y:Telescope live_grep<CR><C-R>"', opts)

opts.desc = "Open files git history"
map("n", "<leader>fh", '<cmd>Telescope git_file_history<CR>', opts)

-- Neogit --

opts.desc = "Open Neogit"
map("n", "<leader>no", ":Neogit<CR>", opts)

-- Flash --

-- Enter is now set for Flash search, but we still need for common Enter key for select something
map("n", "<A-CR>", "<CR>")

-- Gitsigns --

local gitsigns = require("gitsigns")

opts.desc = "Next hunk"
map("n", "]c", function()
  if vim.wo.diff then
    vim.cmd.normal({ "]c", bang = true })
  else
    gitsigns.nav_hunk("next")
  end
end)

opts.desc = "Prev hunk"
map("n", "[c", function()
  if vim.wo.diff then
    vim.cmd.normal({ "[c", bang = true })
  else
    gitsigns.nav_hunk("prev")
  end
end)

opts.desc = "Stage hunk"
map("n", "<leader>hs", gitsigns.stage_hunk, opts)

opts.desc = "Reset hunk"
map("n", "<leader>hr", gitsigns.reset_hunk, opts)

opts.desc = "Stage hunk v"
map("v", "<leader>hs", function()
  gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
end, opts)

opts.desc = "Reset hunk v"
map("v", "<leader>hr", function()
  gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
end, opts)

opts.desc = "Stage buffer"
map("n", "<leader>hS", gitsigns.stage_buffer, opts)

opts.desc = "Undo stage hunk"
map("n", "<leader>hu", gitsigns.undo_stage_hunk, opts)

opts.desc = "Reset buffer"
map("n", "<leader>hR", gitsigns.reset_buffer, opts)

opts.desc = "Preview hunk"
map("n", "<leader>hp", gitsigns.preview_hunk, opts)

opts.desc = "Blame line"
map("n", "<leader>hb", function()
  gitsigns.blame_line({ full = true })
end, opts)

opts.desc = "Toggle current line blame"
map("n", "<leader>tb", gitsigns.toggle_current_line_blame, opts)

opts.desc = "Diffthis"
map("n", "<leader>hd", gitsigns.diffthis, opts)

opts.desc = "Diffthis ~"
map("n", "<leader>hD", function()
  gitsigns.diffthis("~")
end, opts)

opts.desc = "toggle deleted"
map("n", "<leader>td", gitsigns.toggle_deleted, opts)

opts.desc = "select hunk"
map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", opts)

-- Project tree (nvim-tree)--

local nvimTreeApi = require("nvim-tree.api")

opts.desc = "Tree reveal"
map("n", "<A-1>", function()
  nvimTreeApi.tree.find_file({ open = true, focus = true })
end, opts)

opts.desc = "Tree toggle"
map("n", "<A-2>", "<cmd>NvimTreeToggle<CR>", opts)

map("n", "<leader>y", copy_path_to_system_clipboard, opts)

map("n", "<leader>p", paste_from_system_clipboard, opts)

-- LSP --

opts.desc = "Restart LSP server"
map("n", "<leader>rs", function()
  local bufnr = vim.api.nvim_get_current_buf()
  local clients = vim.lsp.get_clients({ bufnr = bufnr })
  for _, client in ipairs(clients) do
    client.stop(client, true)
  end
  vim.cmd("edit")
end, opts)

-- LSP (buffer-local) --

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local bufopts = function(desc)
      return { buffer = args.buf, noremap = true, silent = true, desc = desc }
    end

    map("n", "gr", "<cmd>Telescope lsp_references<CR>", bufopts("LSP references"))
    map("n", "gi", "<cmd>Telescope lsp_implementations<CR>", bufopts("LSP implementations"))
    map("n", "gy", "<cmd>Telescope lsp_type_definitions<CR>", bufopts("LSP type definitions"))
    map("n", "<leader>ds", "<cmd>Telescope lsp_document_symbols<CR>", bufopts("Document symbols"))
    map("n", "<leader>ws", "<cmd>Telescope lsp_dynamic_workspace_symbols<CR>", bufopts("Workspace symbols"))

    map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, bufopts("Code action"))
    map("n", "<leader>k", vim.lsp.buf.signature_help, bufopts("Signature help"))

    map("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, bufopts("Prev diagnostic"))
    map("n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, bufopts("Next diagnostic"))
    map("n", "<leader>e", vim.diagnostic.open_float, bufopts("Line diagnostics"))
  end,
})

-- vtsls source actions --

local function ts_action(kind)
  return function()
    vim.lsp.buf.code_action({
      context = { only = { kind }, diagnostics = {} },
      apply = true,
    })
  end
end

opts.desc = "Add missing imports"
map("n", "<leader>ia", ts_action("source.addMissingImports.ts"), opts)

opts.desc = "Remove unused imports"
map("n", "<leader>ir", ts_action("source.removeUnused.ts"), opts)

opts.desc = "Organize imports"
map("n", "<leader>io", ts_action("source.organizeImports"), opts)

--===== plugins end =====--
