-- load defaults i.e lua_lsp
require("nvchad.configs.lspconfig").defaults()

local lspconfig = require "lspconfig"

-- EXAMPLE
local servers = { "html", "cssls", "basedpyright", "bashls", "ts_ls", "solidity_ls_nomicfoundation" }
local nvlsp = require "nvchad.configs.lspconfig"

-- lsps with default config
for _, lsp in ipairs(servers) do
  lspconfig[lsp].setup {
    on_attach = nvlsp.on_attach,
    on_init = nvlsp.on_init,
    capabilities = nvlsp.capabilities,
  }
end

-- configuring single server, example: based-pyright, typescript
----------------------------------------------------------------

-- based-pyright specific setup (override defaults)
local basedpyright_settings = {
  python = {
    analysis = {
      typeCheckingMode = "standard",          -- off | basic | standard | strict
      autoSearchPaths = true,
      useLibraryCodeForTypes = true,
      diagnosticMode = "workspace",
      diagnosticSeverityOverrides = {
        -- tune specific diagnostics (example: silence undefined class in-class annotations)
        reportUndefinedVariable = "none",
      },
    },
  },
}

-- if your server binary is named differently, set cmd
-- local cmd = { "based-pyright-langserver", "--stdio" } -- adjust if not needed

lspconfig.basedpyright.setup {
  on_attach = nvlsp.on_attach,
  on_init = nvlsp.on_init,
  capabilities = nvlsp.capabilities,
  settings = basedpyright_settings,
  -- uncomment the following line if based-pyright binary isn't detected automatically
  -- cmd = cmd,
}

-- lspconfig.ts_ls.setup {
--   on_attach = nvlsp.on_attach,
--   on_init = nvlsp.on_init,
--   capabilities = nvlsp.capabilities,
-- }

-- vim.api.nvim_create_autocmd('FileType', {
--   pattern = 'sh',
--   callback = function()
--     vim.lsp.start({
--       name = 'bash-language-server',
--       cmd = { 'bash-language-server', 'start' },
--     })
--   end,
-- })
--
-- >= nvim 0.11
-- local servers = {
--   html = {},
--   awk_ls = {},
--   bashls = {},
--
--   pyright = {
--     settings = {
--       python = {
--         analysis = {
--           autoSearchPaths = true,
--           typeCheckingMode = "basic",
--         },
--       },
--     },
--   },
-- }
--
-- for name, opts in pairs(servers) do
--   vim.lsp.enable(name)  -- nvim v0.11.0 or above required
--   vim.lsp.config(name, opts) -- nvim v0.11.0 or above required
-- end
