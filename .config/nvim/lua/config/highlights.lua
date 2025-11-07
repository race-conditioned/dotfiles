-- lua/config/highlights.lua

-- This runs after the colorscheme loads
-- return function()
--   -- Example: make LSP diagnostics and syntax groups your own
--   vim.api.nvim_set_hl(0, "Normal", { bg = "#1a1b26", fg = "#c0caf5" })
--   vim.api.nvim_set_hl(0, "Comment", { fg = "#565f89", italic = true })
--   vim.api.nvim_set_hl(0, "Keyword", { fg = "#9d7cd8", bold = true })
--   vim.api.nvim_set_hl(0, "Function", { fg = "#7aa2f7" })
--   vim.api.nvim_set_hl(0, "LspReferenceText", { bg = "#3b4261" })
--   vim.api.nvim_set_hl(0, "DiagnosticError", { fg = "#db4b4b" })
--   vim.api.nvim_set_hl(0, "DiagnosticWarn", { fg = "#e0af68" })
-- end
--
--#1793d1 -- arch color
-- lua/config/highlights.lua
-- Global UI colors
vim.api.nvim_set_hl(0, "lualine_a_command", { bg = "#111111", fg = "#ffffff" })
vim.api.nvim_set_hl(0, "Normal",         { fg = "#ffffff" }) -- bacground here
vim.api.nvim_set_hl(0, "Directory",           { fg = "#999999" })
vim.api.nvim_set_hl(0, "NeoTreeDirectoryName",           { fg = "#999999" })
vim.api.nvim_set_hl(0, "NormalFloat",    { bg = "#222222" })
vim.api.nvim_set_hl(0, "FloatBorder",    { fg = "#1793d1", bg = "#2a2a37" })
vim.api.nvim_set_hl(0, "CursorLine",     { bg = "#222222" })
vim.api.nvim_set_hl(0, "CursorLineNr",   { fg = "#1793d1", bold = true })
vim.api.nvim_set_hl(0, "LineNrAbove",         { fg = "#555555" })
vim.api.nvim_set_hl(0, "LineNrBelow",         { fg = "#555555" })
vim.api.nvim_set_hl(0, "StatusLine",     { fg = "#ff00ff", bg = "#2a2a37" })
vim.api.nvim_set_hl(0, "StatusLineNC",   { fg = "#ff0000", bg = "#2a2a37" })
vim.api.nvim_set_hl(0, "StatusLineTerm",   { fg = "#ff0000", bg = "#2a2a37" })
vim.api.nvim_set_hl(0, "StatusLineTermNC",   { fg = "#ff0000", bg = "#2a2a37" })
vim.api.nvim_set_hl(0, "Pmenu",          { bg = "#2a2a37", fg = "#dcd7ba" })
vim.api.nvim_set_hl(0, "PmenuSel",       { bg = "#1793d1", fg = "#ffffff" }) -- fg is first recommendation autocomplete, and bg is it's bg highlight
vim.api.nvim_set_hl(0, "Visual",         { bg = "#363646" })
vim.api.nvim_set_hl(0, "NeoTreeFileName",         { fg = "#bbbbbb" })
vim.api.nvim_set_hl(0, "NeoTreeNormal",         { fg = "#ffffff" })
vim.api.nvim_set_hl(0, "NeoTreeNormalNC",         { fg = "#ffffff" })
vim.api.nvim_set_hl(0, "NeoTreeRootName",         { fg = "#ffffff" })
vim.api.nvim_set_hl(0, "NeoTreeTabSeparatorInactive",         { fg = "#ffffff" })
vim.api.nvim_set_hl(0, "NeoTreeSignColumn",         { fg = "#ffffff" })

vim.api.nvim_set_hl(0, "BufferLineFill",         { fg = "#ffffff" })

vim.api.nvim_set_hl(0, "NeoTreeTabTitle", { fg = "#ffffff", bg = "#111111" })
vim.api.nvim_set_hl(0, "NeoTreeSourceName", { fg = "#ffffff", bg = "#111111" })
vim.api.nvim_set_hl(0, "NeoTreeNormal", { fg = "#ffffff" })
vim.api.nvim_set_hl(0, "NeoTreeNormalNC", { fg = "#ffffff" })
-- NeoTreeFileName xxx guifg=#828bb8
--
-- MAIN MENU
--
vim.api.nvim_set_hl(0, "SnacksDashboardDesc",         { fg = "#ffffff" })
-- SnacksDashboardFooter xxx guifg=#65bcff

-- Diagnostics
vim.api.nvim_set_hl(0, "DiagnosticError", { fg = "#c34043" })
vim.api.nvim_set_hl(0, "DiagnosticWarn",  { fg = "#dca561" })
vim.api.nvim_set_hl(0, "DiagnosticInfo",  { fg = "#7e9cd8" })
vim.api.nvim_set_hl(0, "DiagnosticHint",  { fg = "#98bb6c" })


vim.api.nvim_set_hl(0, "@comment.error", { fg = "#c34043" })
vim.api.nvim_set_hl(0, "@comment.warning",  { fg = "#dca561" })
vim.api.nvim_set_hl(0, "@comment.todo",  { fg = "#7e9cd8" })
vim.api.nvim_set_hl(0, "@comment.note",  { fg = "#98bb6c" })





-- @comment.error xxx guifg=#c53b53
-- @comment.warning xxx guifg=#ffc777
-- @comment.note  xxx guifg=#4fd6be
-- @comment.todo  xxx guifg=#82aaff


-- @keyword.function xxx guifg=#c099ff

-- Treesitter and LSP
vim.api.nvim_set_hl(0, "@keyword",        { fg = "#1793d1", bold = true })
vim.api.nvim_set_hl(0, "@keyword.function",        { fg = "#1793d1", bold = true })
vim.api.nvim_set_hl(0, "Statement",       { fg = "#1793d1" })
vim.api.nvim_set_hl(0, "@function",       { fg = "#f25f43" })
vim.api.nvim_set_hl(0, "@function.method",       { fg = "#f25f43" })
vim.api.nvim_set_hl(0, "@function.method.call",       { fg = "#f25f43" })
vim.api.nvim_set_hl(0, "@constructor",       { fg = "#f25f43" })

vim.api.nvim_set_hl(0, "Function",       { fg = "#ffffff" })
vim.api.nvim_set_hl(0, "Special",       { fg = "#1149a1", })
vim.api.nvim_set_hl(0, "PreProc",       { fg = "#86D4DE" })
--#7e9cd8
vim.api.nvim_set_hl(0, "@variable",       { fg = "#a4daf5" })
vim.api.nvim_set_hl(0, "@variable.member",       { fg = "#3bc4c3" })
vim.api.nvim_set_hl(0, "@variable.builtin",       { fg = "#ffffff" })
vim.api.nvim_set_hl(0, "@variable.parameter",       { fg = "#a4daf5" })
vim.api.nvim_set_hl(0, "@variable.parameter.builtin",       { fg = "#ffffff" })
vim.api.nvim_set_hl(0, "@type",       { fg = "#676ea8" })
vim.api.nvim_set_hl(0, "Type",       { fg = "#676ea8" })
vim.api.nvim_set_hl(0, "@type.builtin",       { fg = "#1f56b1" })
vim.api.nvim_set_hl(0, "@lsp.type.typeParameter",       { fg = "#cccccc" })
vim.api.nvim_set_hl(0, "@lsp.type.parameter",       { fg = "#cccccc" })



-- @lsp.type.typeParameter xxx links to @type.definition
-- @lsp.type.parameter xxx guifg=#ff966c

-- @variable.builtin xxx guifg=#ff757f
-- @variable.parameter xxx guifg=#ffc777
-- @variable.parameter.builtin xxx guifg=#f4c990
vim.api.nvim_set_hl(0, "@string",         { fg = "#aaaaaa" })
vim.api.nvim_set_hl(0, "@string.escape",         { fg = "#f25f43" })
vim.api.nvim_set_hl(0, "String",         { fg = "#aaaaaa" })
vim.api.nvim_set_hl(0, "@number",         { fg = "#f25f43" })
vim.api.nvim_set_hl(0, "@comment",        { fg = "#666666", italic = true })
vim.api.nvim_set_hl(0, "@constant",        { fg = "#f25f43" })
vim.api.nvim_set_hl(0, "Constant",        { fg = "#f25f43" })
--vim.api.nvim_set_hl(0, "@spell",        { fg = "#555555", italic = true })


vim.api.nvim_set_hl(0, "@operator", { fg = "#ffffff" })
vim.api.nvim_set_hl(0, "@field", { fg = "#ffffff" })
vim.api.nvim_set_hl(0, "@property", { fg = "#3bc4c3" })
vim.api.nvim_set_hl(0, "@parameter", { fg = "#ffffff" })
vim.api.nvim_set_hl(0, "@punctuation", { fg = "#ffffff" })
vim.api.nvim_set_hl(0, "@punctuation.bracket", { fg = "#ffffff" })
vim.api.nvim_set_hl(0, "@punctuation.delimiter", { fg = "#ffffff" })

-- Telescope, CMP, Noice, etc.
vim.api.nvim_set_hl(0, "TelescopeNormal",   { bg = "#1f1f28", fg = "#dcd7ba" })
vim.api.nvim_set_hl(0, "TelescopeBorder",   { fg = "#7e9cd8", bg = "#1f1f28" })
vim.api.nvim_set_hl(0, "CmpPmenu",          { bg = "#1f1f28" })
vim.api.nvim_set_hl(0, "CmpItemAbbrMatch",  { fg = "#7fb4ca", bold = true })

vim.api.nvim_set_hl(0, "VertSplit",    { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "PmenuSbar",    { bg = "#111111", fg = "#ffffff" })
-- PmenuThumb     xxx guibg=#3b4261
vim.api.nvim_set_hl(0, "PmenuThumb",    { bg = "#111111", fg = "#ffffff" })
-- TabLine        xxx guifg=#3b4261 guibg=#1e2030
-- TabLineSel     xxx guifg=#1b1d2b guibg=#82aaff
-- TabLineFill    xxx guibg=#1b1d2b
vim.api.nvim_set_hl(0, "Tabline",    { bg = "#111111", fg = "#ffffff" })
vim.api.nvim_set_hl(0, "TablineSel",    { bg = "#111111", fg = "#ffffff" })
vim.api.nvim_set_hl(0, "TablineFill",    { bg = "#111111", fg = "#ffffff" })
-- CursorColumn   xxx guibg=#2f334d
vim.api.nvim_set_hl(0, "CursorColumn",    { bg = "#111111", fg = "#ff0000" })
-- QuickFixLine   xxx cterm=bold gui=bold guibg=#2d3f76
-- Whitespace     xxx guifg=#3b4261
-- NormalNC       xxx guifg=#c8d3f5
-- MsgSeparator   xxx links to StatusLine
-- MsgArea        xxx guifg=#828bb8
vim.api.nvim_set_hl(0, "MsgArea",    { bg = "#111111", fg = "#ffffff" })
vim.api.nvim_set_hl(0, "Whitespace",    { fg = "#111111" })
-- WinBar         xxx links to StatusLine
-- WinBarNC       xxx links to StatusLineNC
-- Cursor         xxx guifg=#222436 guibg=#c8d3f5
vim.api.nvim_set_hl(0, "Cursor",    { bg = "#00ff00", fg = "#ff0000" })
vim.api.nvim_set_hl(0, "TermCursor",    { bg = "#00ff00", fg = "#ff0000" })
-- FloatTitle     xxx guifg=#589ed7
vim.api.nvim_set_hl(0, "FloatTitle",    { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "LspCodeLens",    { bg = "#111111", fg = "#0000ff" })
-- LspCodeLensSeparator xxx links to LspCodeLens
vim.api.nvim_set_hl(0, "LspCodeLensSeparator",    { bg = "#111111", fg = "#ffffff" })
-- LspInlayHint   xxx guifg=#545c7e guibg=#24283c
vim.api.nvim_set_hl(0, "LspInlayHint",    { bg = "#555555", fg = "#ffffff" })
-- LspReferenceRead xxx guibg=#3b4261
vim.api.nvim_set_hl(0, "LspReferenceRead",    { bg = "#333333"})
-- LspReferenceText xxx guibg=#3b4261
vim.api.nvim_set_hl(0, "LspReferenceText",    { bg = "#333333" })
-- LspReferenceWrite xxx guibg=#3b4261
vim.api.nvim_set_hl(0, "LspReferenceWrite",    { bg = "#333333" })
-- LspReferenceTarget xxx links to LspReferenceText
-- LspSignatureActiveParameter xxx cterm=bold gui=bold guibg=#262f50
vim.api.nvim_set_hl(0, "LspSignatureActiveParameter",    { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "NvimINternalError",    { bg = "#ff0000", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "SnacksInputIcon",    { fg = "#ffffff" })

vim.api.nvim_set_hl(0, "SnacksProfilerBadgeInfo",    { bg="#222222", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "SnacksDashboardFooter",    { bg = "#111111", fg = "#ffffff" })
vim.api.nvim_set_hl(0, "SnacksDashboardDir",    { fg = "#ffffff" })

vim.api.nvim_set_hl(0, "SnacksProfilerIconTrace", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "SnacksIndentMarker", { fg= "#ff0000" })
vim.api.nvim_set_hl(0, "SnacksIndentBlank", { fg= "#ff0000" })
vim.api.nvim_set_hl(0, "NeoTreeIndentMarker", { fg= "#f25f43" })

vim.api.nvim_set_hl(0, "NeoTreeTabSeparatorActive", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "diffLine",    { fg = "#ffffff" })
vim.api.nvim_set_hl(0, "FzfLuaPreviewTitle", { fg = "#ffffff" })

vim.api.nvim_set_hl(0, "SnacksIndent", {  fg = "#111111" })
vim.api.nvim_set_hl(0, "SnacksIndentScope", {  fg = "#111111" })

vim.api.nvim_set_hl(0, "NeoTreeDimText", { fg = "#ffffff" })
vim.api.nvim_set_hl(0, "NeoTreeTitleBar", { bg = "#333333", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "NeoTreeTabActive",    { bg = "#111111", fg = "#ffffff" })
vim.api.nvim_set_hl(0, "NeoTreeTabInactive",    { bg = "#111111", fg = "#ffffff" })
vim.api.nvim_set_hl(0, "SnacksProfilerIconInfo", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "diffNewFile", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "NoiceCmdlinePopupBorderLua",    { fg = "#ffffff" })

vim.api.nvim_set_hl(0, "SnacksProfilerBadgeTrace", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "SnacksPickerPickWin", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "helpCommand", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_a_command", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_b_inactive", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_inactive", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_a_inactive", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_b_normal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_normal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_a_normal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_b_terminal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_a_terminal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_b_visual", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_a_visual", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_5_normal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_5_insert", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_5_visual", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_5_replace", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_5_command", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_5_terminal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_5_inactive", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_error_normal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_error_insert", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_error_visual", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_error_replace", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_error_command", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_error_terminal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_error_inactive", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_warn_normal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_warn_insert", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_warn_visual", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_warn_replace", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_warn_command", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_warn_terminal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_warn_inactive", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_info_normal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_info_insert", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_info_visual", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_info_replace", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_info_command", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_info_terminal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_info_inactive", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_hint_normal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_hint_insert", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_hint_visual", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_hint_replace", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_hint_command", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_hint_terminal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_c_diagnostics_hint_inactive", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_11_normal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_11_insert", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_11_visual", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_11_replace", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_11_command", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_11_terminal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_11_inactive", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_12_normal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_12_insert", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_12_visual", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_12_replace", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_12_command", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_12_terminal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_12_inactive", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_13_normal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_13_insert", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_13_visual", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_13_replace", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_13_command", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_13_terminal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_13_inactive", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_14_normal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_14_insert", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_14_visual", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_14_replace", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_14_command", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_14_terminal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_14_inactive", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_15_normal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_15_insert", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_15_visual", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_15_replace", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_15_command", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_15_terminal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_15_inactive", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_diff_added_normal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_diff_added_insert", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_diff_added_visual", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_diff_added_replace", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_diff_added_command", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_diff_added_terminal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_diff_added_inactive", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_diff_modified_normal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_diff_modified_insert", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_diff_modified_visual", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_diff_modified_replace", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_diff_modified_command", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_diff_modified_terminal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_diff_modified_inactive", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_diff_removed_normal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_diff_removed_insert", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_diff_removed_visual", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_diff_removed_replace", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_diff_removed_command", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_diff_removed_terminal", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "lualine_x_diff_removed_inactive", { bg = "#111111", fg = "#ffffff" })

vim.api.nvim_set_hl(0, "BufferLineTabSeparatorSelected",    { bg = "#111111", fg = "#ffffff" })
vim.api.nvim_set_hl(0, "BufferLineTabSeparator",    { bg = "#111111", fg = "#ffffff" })
vim.api.nvim_set_hl(0, "BufferLineTab",    { bg = "#111111", fg = "#ffffff" })
vim.api.nvim_set_hl(0, "BufferLineTabClose",    { bg = "#111111", fg = "#ffffff" })
vim.api.nvim_set_hl(0, "BufferLineTabSelected",    { bg = "#111111", fg = "#ffffff" })
vim.api.nvim_set_hl(0, "DiagnosticSignInfo",    { fg = "#ffffff" })
vim.api.nvim_set_hl(0, "NoiceCmdlinePopupBorderHelp",    { fg = "#ffffff" })
vim.api.nvim_set_hl(0, "NoiceCmdline",    { fg = "#ffffff" })
vim.api.nvim_set_hl(0, "NoiceCmdlineIconCmdline",    { fg = "#ffffff" })


vim.api.nvim_set_hl(0, "MiniIconsBlue", { fg = "#ffffff" })
vim.api.nvim_set_hl(0, "MiniIconsAzure", { fg = "#ffffff" })
vim.api.nvim_set_hl(0, "MiniIconsCyan", { fg = "#ffffff" })


