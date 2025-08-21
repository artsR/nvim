-- Use Neovim >= 0.11 declarative LSP API and keep NvChad hooks

local nvlsp = require("nvchad.configs.lspconfig")
local mason_lspconfig = require("mason-lspconfig")

-- Servers with default minimal opts; per-server table can include settings/cmd/on_attach/etc.
local servers = {
  html = {},
  cssls = {},
  bashls = {},
  ts_ls = {},
  solidity_ls_nomicfoundation = {},
  -- based-pyright will be configured below with custom settings
}

-- Register default servers using vim.lsp.enable/config
for name, opts in pairs(servers) do
  vim.lsp.enable(name)
  -- merge common hooks if not provided
  opts.on_attach = opts.on_attach or nvlsp.on_attach
  opts.on_init = opts.on_init or nvlsp.on_init
  opts.capabilities = opts.capabilities or nvlsp.capabilities
  vim.lsp.config(name, opts)
end

-- based-pyright specific config
local basedpyright_opts = {
  on_attach = nvlsp.on_attach,
  on_init = nvlsp.on_init,
  capabilities = nvlsp.capabilities,

  -- optional: uncomment/change cmd if the executable name differs
  -- cmd = { "based-pyright-langserver", "--stdio" },

  settings = {
    python = {
      analysis = {
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        typeCheckingMode = "standard",      -- off | basic | standard | strict
        diagnosticMode = "workspace",
        diagnosticSeverityOverrides = {
          -- tune as needed; example: silence undefined-variable warnings inside class bodies
          reportUndefinedVariable = "none",
        },
      },
    },
  },
}

vim.lsp.enable("basedpyright")
vim.lsp.config("basedpyright", basedpyright_opts)

-- Ensure Mason will manage installation; map mason names if needed
-- If mason installs with a different package name, ensure it's included in mason_lspconfig.setup
-- Example: mason_lspconfig.setup({ ensure_installed = { "based-pyright" } }) -- run elsewhere as desired

