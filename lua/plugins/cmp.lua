return {
  "hrsh7th/nvim-cmp",
  opts = function(_, opts)
    local cmp = require "cmp"

    local function abortThenLeave(fallback)
      if cmp.visible() then
        cmp.abort()
        vim.schedule(function()
          vim.cmd "stopinsert"
        end)
      else
        fallback()
      end
    end

    -- local function confirmThenLeave(fallback)
    --   if cmp.visible() and cmp.get_selected_entry() then
    --     cmp.confirm { select = false }
    --     vim.schedule(function()
    --       vim.cmd "stopinsert"
    --     end)
    --   else
    --     fallback()
    --   end
    -- end

    opts.mapping = vim.tbl_extend("force", opts.mapping or {}, {
      ["<Up>"] = cmp.mapping.select_prev_item(),
      ["<Down>"] = cmp.mapping.select_next_item(),
      ["<C-b>"] = cmp.mapping.scroll_docs(-4),
      ["<C-f>"] = cmp.mapping.scroll_docs(4),
      ["<C-Space>"] = cmp.mapping.complete(),
      ["<Esc>"] = cmp.mapping(abortThenLeave, { "i", "s" }),
      ["<CR>"] = cmp.mapping.confirm { select = false },
    })
    return opts
  end,
}
