return function()
  local source_path = vim.trim(vim.fn.getreg("+"))
  if source_path == "" then
    vim.notify("System clipboard is empty", vim.log.levels.WARN)
    return
  end

  if vim.fn.filereadable(source_path) == 0 and vim.fn.isdirectory(source_path) == 0 then
    vim.notify("Clipboard path does not exist: " .. source_path, vim.log.levels.ERROR)
    return
  end

  local api = require("nvim-tree.api")
  local node = api.tree.get_node_under_cursor()
  if not node or not node.absolute_path then
    return
  end

  local target_dir = node.type == "directory" and node.absolute_path
      or vim.fn.fnamemodify(node.absolute_path, ":h")
  local cp_args = vim.fn.isdirectory(source_path) == 1 and { "cp", "-R", source_path, target_dir }
      or { "cp", source_path, target_dir }
  local result = vim.system(cp_args, { text = true }):wait()

  if result.code ~= 0 then
    local err = vim.trim(result.stderr or "")
    vim.notify("Paste failed: " .. (err ~= "" and err or "cp returned non-zero exit code"), vim.log.levels.ERROR)
    return
  end

  api.tree.reload()
  vim.notify("Pasted into: " .. target_dir, vim.log.levels.INFO)
end
