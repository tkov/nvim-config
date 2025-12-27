-- ~/.config/nvim/lua/lsp.lua

-- Ignore diagnostics in empty files
--[[
vim.lsp.handlers["textDocument/publishDiagnostics"] = function(_, result, ctx, config)
    if not result or not result.diagnostics then return end
    local bufnr = ctx.bufnr
    if not bufnr or not vim.api.nvim_buf_is_valid(bufnr) then
        return
    end
    local line_count = vim.api.nvim_buf_line_count(bufnr)
    if line_count == 0 then
        return  -- skip diagnostics for empty buffers
    end
    -- fallback to default handler
    vim.lsp.diagnostic.on_publish_diagnostics(_, result, ctx, config)
end
--]]
-- Modern Neovim LSP config using vim.lsp

-- ~/.config/nvim/lua/lsp.lua

-- ~/.config/nvim/lua/lsp.lua

local capabilities = require("cmp_nvim_lsp").default_capabilities()

local on_attach = function(_, bufnr)
  local opts = { noremap = true, silent = true, buffer = bufnr }
  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
  vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
  vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
  vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
end

--------------------------------------------------
-- C / C++ (clangd)
--------------------------------------------------
vim.lsp.config.clangd = {
  cmd = { "clangd" },
  filetypes = { "c", "cpp", "objc", "objcpp" },
  root_markers = { "compile_commands.json", ".git" },
  capabilities = capabilities,
  on_attach = on_attach,
}

--------------------------------------------------
-- Go (gopls)
--------------------------------------------------
vim.lsp.config.gopls = {
  cmd = { "gopls" },
  filetypes = { "go", "gomod", "gowork" },
  root_markers = { "go.work", "go.mod", ".git" },
  capabilities = capabilities,
  on_attach = on_attach,
  settings = {
    gopls = {
      analyses = {
        unusedparams = true,
        nilness = true,
      },
      staticcheck = true,
    },
  },
}

--------------------------------------------------
-- JavaScript / TypeScript (tsserver / ts_ls)
--------------------------------------------------
vim.lsp.config.ts_ls = {
  cmd = { "typescript-language-server", "--stdio" },
  filetypes = {
    "javascript",
    "javascriptreact",
    "typescript",
    "typescriptreact",
  },
  root_markers = { "package.json", "tsconfig.json", ".git" },
  capabilities = capabilities,
  on_attach = on_attach,
}

--------------------------------------------------
-- C# (csharp-ls)
--------------------------------------------------
vim.lsp.config.csharp_ls = {
  cmd = { "csharp-ls" },
  filetypes = { "cs" },
  root_markers = { "*.sln", "*.csproj", ".git" },
  capabilities = capabilities,
  on_attach = on_attach,
}


