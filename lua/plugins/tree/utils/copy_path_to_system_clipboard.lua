return function()
  local node = require("nvim-tree.api").tree.get_node_under_cursor()
  if not node or not node.absolute_path then
    return
  end

  vim.fn.setreg("+", node.absolute_path)
  vim.notify("Copied to system clipboard: " .. node.absolute_path, vim.log.levels.INFO)
end
