------------------------------------------------------------
-- LSP + Mason (Neovim 0.11+ 新 API)
------------------------------------------------------------
require("mason").setup()

local servers = { "lua_ls", "gopls", "rust_analyzer", "bashls", "jsonls", "pyright" }

require("mason-lspconfig").setup({
  ensure_installed = servers,
  automatic_installation = true,
})

local capabilities = require("cmp_nvim_lsp").default_capabilities()

local on_attach = function(_, bufnr)
  local map = function(mode, lhs, rhs, desc)
    vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
  end

  map("n", "gd", vim.lsp.buf.definition, "跳转到定义")
  map("n", "gD", vim.lsp.buf.declaration, "跳转到声明")
  map("n", "gr", vim.lsp.buf.references, "查找引用")
  map("n", "gi", vim.lsp.buf.implementation, "跳转到实现")
  map("n", "K", vim.lsp.buf.hover, "悬浮文档")
  map("n", "<leader>rn", vim.lsp.buf.rename, "重命名")
  map("n", "<leader>ca", vim.lsp.buf.code_action, "代码动作")
  map("n", "<leader>fm", function() vim.lsp.buf.format({ async = true }) end, "格式化")
  map("n", "[d", vim.diagnostic.goto_prev, "上一个诊断")
  map("n", "]d", vim.diagnostic.goto_next, "下一个诊断")
end

for _, server in ipairs(servers) do
  vim.lsp.config(server, {
    capabilities = capabilities,
    on_attach = on_attach,
  })
  vim.lsp.enable(server)
end
