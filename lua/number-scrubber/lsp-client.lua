local M = {}

local clientId = nil
local client = nil
local started = false

local augroup = vim.api.nvim_create_augroup('WebsocketTextRelay-start', { clear = true })

M.start = function(configIn)
  if started then
    return
  end
  local file_path = vim.api.nvim_buf_get_name(0)
  if #file_path == 0 then
    vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufNewFile' }, {
      group = augroup,
      once = true,
      callback = function()
        M.start(configIn)
      end,
    })
    return
  end
  started = true

  local config = vim.tbl_extend('force', configIn, { on_exit = M.on_exit })
  local id = vim.lsp.start(config)
  if not id then
    return
  end
  clientId = id
  client = vim.lsp.get_client_by_id(clientId)
  vim.lsp.enable(config.name)
end

M.notify = function(method, params)
  if client == nil then
    return false
  end
  return client:notify(method, params)
end

M.request = function(method, params, callback)
  if client == nil then
    return false
  end
  return client:request(method, params, callback)
end

M.on_exit = function()
  clientId = nil
  client = nil
end

return M
