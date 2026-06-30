local M = {}

local clientId = nil
local client = nil

M.start = function(configIn)
  if clientId ~= nil then
    return
  end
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
  return client.notify(method, params)
end

M.request = function(method, params, callback)
  if client == nil then
    return false
  end
  return client.request(method, params, callback)
end

M.on_exit = function()
  clientId = nil
  client = nil
end

return M
