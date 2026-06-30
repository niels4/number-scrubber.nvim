local capabilities = vim.lsp.protocol.make_client_capabilities()

local server = {
  cmd = { 'number-scrubber' },
  name = 'number-scrubber-lsp-server',
  capabilities = capabilities,
}

return server
