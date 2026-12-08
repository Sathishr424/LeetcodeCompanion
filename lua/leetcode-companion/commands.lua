local M = {}
local utils = require("leetcode-companion.utils")

function M.createFile(data)
  assert(type(data) == "table", "Expected a table")
  assert(type(data.name) == "string", "Missing file name")
  assert(type(data.functionName) == "string", "Missing functionNmae")
  assert(type(data.code) == "string", "Missing code")
  assert(type(data.testcases) == "string", "Missing testcases")
  assert(type(data.parameterCount) == "string", "Missing parameterCount")
  -- assert(type(data.code) == "table", "Expected code to be a list of lines")
  -- Get the project root (LazyVim utility)
  local root = LazyVim.root()

  local filepath = vim.fs.joinpath(root, data.name .. '.py')

  if vim.uv.fs_stat(filepath) then
    vim.cmd.edit(vim.fn.fnameescape(filepath))
    return
  end

  -- Create parent directories if needed
  vim.fn.mkdir(vim.fn.fnamemodify(filepath, ":h"), "p")

  -- Write the file
  local lines = vim.split(data.code, "\n", { plain = true })
  local header = utils.getHeader()
  local footer = utils.getFooter(data.testcases, data.functionName, data.parameterCount)

  local result = {}

  -- Add imports first
  vim.list_extend(result, header)

  -- Optional blank line
  table.insert(result, "")

  -- Add the user's code
  vim.list_extend(result, lines)

  -- Optional blank line
  table.insert(result, "")

  vim.list_extend(result, footer)

  vim.fn.writefile(result, filepath)

  -- Open it in the current window/buffer
  vim.cmd.edit(vim.fn.fnameescape(filepath))
end

return M
