local M = {}

local function esc(path)
  return vim.fn.fnameescape(path)
end

function M.setup()
  local args = vim.fn.argv()
  local merged = args[1]
  local localf = args[2]
  local basef = args[3]
  local remotef = args[4]

  if not (merged and localf and basef and remotef) then
    vim.notify("Expected: merged local base remote", vim.log.levels.ERROR)
    return
  end

  vim.cmd("edit " .. esc(merged))
  vim.bo.readonly = false
  vim.bo.modifiable = true

  vim.cmd("vsplit " .. esc(localf))
  vim.cmd("wincmd h")
  vim.cmd("split " .. esc(basef))
  vim.cmd("wincmd j")
  vim.cmd("vsplit " .. esc(remotef))

  for _, win in ipairs(vim.api.nvim_list_wins()) do
    vim.api.nvim_win_call(win, function()
      if vim.api.nvim_buf_get_name(0) ~= merged then
        vim.bo.readonly = true
        vim.bo.modifiable = false
      end
    end)
  end

  vim.cmd("wincmd h")
end

return M
