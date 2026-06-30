local lsp_config = require('number-scrubber.lsp-config')
local lsp_client = require('number-scrubber.lsp-client')

local M = {}

local last_changenr = nil
local drag_started = false

M.setup = function()
  print('number-scrubber setup')
  vim.opt.mouse = 'a'
  lsp_client.start(lsp_config)
  vim.keymap.set({ 'i', 'n' }, '<RightMouse>', M.drag_start, { silent = true })
  vim.keymap.set({ 'i', 'n' }, '<RightRelease>', M.drag_end, { silent = true })
end

M.drag_start = function()
  if drag_started then
    return
  end
  drag_started = true
  local mouse_pos = vim.api.nvim_eval('getmousepos()')
  local new_cursor_pos = { mouse_pos.line, mouse_pos.column - 1 }
  vim.api.nvim_win_set_cursor(0, new_cursor_pos)
  local changenr = vim.api.nvim_eval('changenr()')
  local file = vim.uri_from_bufnr(vim.api.nvim_win_get_buf(0))

  local params = {
    file = file,
    line = vim.api.nvim_get_current_line(),
    lineNum = mouse_pos.line - 1,
    colNum = mouse_pos.column - 1,
  }
  lsp_client.request('numberScrubber/dragStart', params, function(_, result)
    if result ~= nil and result.scrubStarted then
      last_changenr = changenr
    end
  end)
end

local set_single_undo = function()
  if last_changenr == nil then
    return
  end
  local current_changenr = vim.api.nvim_eval('changenr()')
  if last_changenr >= current_changenr then
    return
  end
  local line = vim.api.nvim_get_current_line()
  vim.cmd('undo ' .. last_changenr)
  vim.api.nvim_set_current_line(line)
  last_changenr = nil
end

M.drag_end = function()
  drag_started = false
  set_single_undo()
  lsp_client.notify('numberScrubber/dragEnd', {})
end

return M
