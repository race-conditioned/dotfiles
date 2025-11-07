-- Import the lspconfig plugin

require("config.lazy")
require("config.highlights")
require("plugins.lualine")
require("config.autocmds")
require("plugins.neotree")
require("config.dashboard")



vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = function()
    -- override tab text color explicitly
    vim.api.nvim_set_hl(0, "NeoTreeTabActive", { fg = "#ffffff", bg = "#111111", bold = true })
    vim.api.nvim_set_hl(0, "NeoTreeTabInactive", { fg = "#aaaaaa", bg = "#111111" })
    vim.api.nvim_set_hl(0, "NeoTreeTabTitle", { fg = "#ffffff", bg = "#111111" })

    -- optional: force tab source title text (filesystem, buffers, git)
    vim.api.nvim_set_hl(0, "NeoTreeTitleBarText", { fg = "#ffffff", bg = "#111111", bold = true })
  end,
})
-- local lspconfig = require("lspconfig")
--
-- --Deno configuration
-- lspconfig.deno.setup({
--   on_attach = function(client, bufnr)
--     -- Disable Deno for TypeScript/JavaScript files if you're using tsserver
--     if client.name == "deno" then
--       client.resolved_capabilities.document_formatting = false
--       client.resolved_capabilities.document_range_formatting = false
--     end
--   end,
--   root_dir = lspconfig.util.root_pattern("deno.json", "deno.jsonc"),
-- })
--
-- --TypeScript/JavaScript configuration with tsserver
-- lspconfig.tsserver.setup({
--   on_attach = function(client, bufnr)
--     -- Disable tsserver formatting if you prefer formatting with another tool
--     client.resolved_capabilities.document_formatting = false
--   end,
--   root_dir = lspconfig.util.root_pattern("package.json", "tsconfig.json", "jsconfig.json"),
-- })
--
-- -- If you're using LazyVim, it might have some custom setup for LSP, so make sure to hook into that:
-- require("lazyvim.util").on_attach(function(client, bufnr)
--   -- Your additional on_attach code here
-- end)
--
--
--- HERE IS DENO DOCS
-- local nvim_lsp = require("lspconfig")
-- nvim_lsp.denols.setup({
--   on_attach = on_attach,
--   root_dir = nvim_lsp.util.root_pattern("deno.json", "deno.jsonc"),
-- })
--
-- nvim_lsp.tsserver.setup({
--   on_attach = on_attach,
--   root_dir = nvim_lsp.util.root_pattern("package.json"),
--   single_file_support = false,
-- })

--- HERE ONWARDS
-- bootstrap lazy.nvim, LazyVim and your plugins
--require("config.lazy")

-- lua/plugins/lspconfig.lua
-- local lspconfig = require("lspconfig")
--
-- -- List all LSP servers that you want to disable inlay hints for
-- local servers = { "tsserver" }
--
-- for _, server in ipairs(servers) do
--   lspconfig[server].setup({
--     on_attach = function(client)
--       if client.server_capabilities.inlayHintProvider then
--         client.server_capabilities.inlayHintProvider = false
--       end
--     end,
--   })
-- end
