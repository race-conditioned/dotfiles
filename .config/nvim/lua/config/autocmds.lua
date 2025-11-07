-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here

-- Fix Neo-tree tab colors overriding to blue
vim.api.nvim_create_autocmd({ "ColorScheme", "User" }, {
  pattern = { "*", "NeoTreeBufferEnter" },
  callback = function()
    -- Active tab
    vim.api.nvim_set_hl(0, "NeoTreeTabActive", {
      fg = "#ffffff",
      bg = "#111111",
      bold = true,
    })

    -- Inactive tab
    vim.api.nvim_set_hl(0, "NeoTreeTabInactive", {
      fg = "#ffffff",  -- or "#888888" when you’re ready to dim it
      bg = "#111111",
    })

    -- Optional: clean up separators to match
    vim.api.nvim_set_hl(0, "NeoTreeTabSeparatorActive", {
      fg = "#111111",
      bg = "#111111",
    })
    vim.api.nvim_set_hl(0, "NeoTreeTabSeparatorInactive", {
      fg = "#111111",
      bg = "#111111",
    })
  end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.go",
  callback = function()
    local params = vim.lsp.util.make_range_params()
    params.context = { only = { "source.organizeImports" } }

    -- Try to organize imports
    local result = vim.lsp.buf_request_sync(0, "textDocument/codeAction", params, 3000)
    for cid, res in pairs(result or {}) do
      for _, r in pairs(res.result or {}) do
        if r.edit then
          local enc = (vim.lsp.get_client_by_id(cid) or {}).offset_encoding or "utf-16"
          vim.lsp.util.apply_workspace_edit(r.edit, enc)
        end
      end
    end

    -- Format after imports are organized
    vim.lsp.buf.format({ async = false })
  end,
})
