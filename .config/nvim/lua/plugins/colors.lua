-- lua/plugins/colors.lua
return {
  {
    "folke/tokyonight.nvim",
    opts = {
      on_highlights = function(hl, c)
        hl.Comment = { fg = c.comment, italic = true }
        hl["@lsp.type.variable"] = { fg = c.fg } -- LSP semantic tokens
        hl["@lsp.type.function"] = { fg = c.blue }
        hl["@lsp.type.parameter"] = { fg = c.orange }
        hl["@lsp.mod.readonly"] = { italic = true }
      end,
    },
  },
}
