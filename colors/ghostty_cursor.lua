-- ghostty_cursor: matches Ghostty's Cursor Dark / Cursor Light themes exactly
-- Switches based on vim.o.background ("dark" | "light")

local hi = function(g, o) vim.api.nvim_set_hl(0, g, o) end

vim.o.termguicolors = true

local dark = {
  bg       = "#141414",
  bg_soft  = "#1c1c1c",
  fg       = "#ffffff",
  subtle   = "#d8dee9",
  dim      = "#505050",
  comment  = "#6a7a8a",

  red      = "#bf616a",
  green    = "#a3be8c",
  yellow   = "#ebcb8b",
  blue     = "#81a1c1",
  magenta  = "#b48ead",
  cyan     = "#88c0d0",

  sel      = "#303030",
  gutter   = "#1c1c1c",
  border   = "#2a2a2a",
  faint    = "#2a2a2a",
  float_bg = "#141414",
}

local light = {
  bg       = "#F3F3F3",
  bg_soft  = "#EBEBEB",
  fg       = "#141414",
  subtle   = "#2a2a2a",
  dim      = "#909090",
  comment  = "#A0A0A0",

  red      = "#CF2D56",
  green    = "#1F8A65",
  yellow   = "#A16900",
  blue     = "#3C7CAB",
  magenta  = "#B8448B",
  cyan     = "#4C7F8C",

  sel      = "#141414",
  gutter   = "#E8E8E8",
  border   = "#CCCCCC",
  faint    = "#E3E3E3",
  float_bg = "#F3F3F3",
}

local p = vim.o.background == "light" and light or dark
local is_light = vim.o.background == "light"

vim.cmd "highlight clear"
if vim.fn.exists "syntax_on" == 1 then vim.cmd "syntax reset" end
vim.g.colors_name = "ghostty_cursor"

-- Core editor
hi("Normal",         { fg = p.subtle,  bg = p.bg_soft })
hi("NormalNC",       { fg = p.subtle,  bg = p.bg })
hi("Comment",        { fg = p.comment, italic = true })
hi("Cursor",         { fg = p.bg_soft, bg = p.fg })
hi("CursorLine",     { bg = p.faint })
hi("CursorColumn",   { bg = p.faint })
hi("ColorColumn",    { bg = p.faint })
hi("LineNr",         { fg = p.dim,     bg = p.gutter })
hi("CursorLineNr",   { fg = p.dim,     bg = p.gutter, bold = true })
hi("SignColumn",     { bg = p.gutter })
hi("VertSplit",      { fg = p.border,  bg = p.bg })
hi("WinSeparator",   { fg = p.border })
hi("StatusLine",     { fg = p.dim,     bg = p.bg })
hi("StatusLineNC",   { fg = p.dim,     bg = p.bg })
hi("Pmenu",          { fg = p.subtle,  bg = p.bg })
hi("PmenuSel",       { fg = p.fg,      bg = p.sel })
hi("PmenuSbar",      { bg = p.sel })
hi("PmenuThumb",     { bg = p.dim })
hi("IncSearch",      { bg = p.cyan,    fg = p.bg_soft })
hi("Search",         { bg = p.faint,   fg = p.fg })
hi("Visual",         { bg = p.sel,     fg = is_light and "#FCFCFC" or nil })
hi("MatchParen",     { fg = p.cyan,    bold = true })
hi("Whitespace",     { fg = p.faint })
hi("NonText",        { fg = p.dim })
hi("SpecialKey",     { fg = p.dim })
hi("Folded",         { fg = p.subtle,  bg = p.faint, italic = true })
hi("FoldColumn",     { fg = p.dim,     bg = p.gutter })
hi("Directory",      { fg = p.cyan })
hi("Title",          { fg = p.cyan,    bold = true })
hi("FloatBorder",    { fg = p.border,  bg = p.float_bg })
hi("NormalFloat",    { fg = p.subtle,  bg = p.float_bg })

-- Syntax (legacy groups)
hi("Constant",       { fg = p.magenta })
hi("String",         { fg = p.green })
hi("Character",      { fg = p.yellow })
hi("Number",         { fg = p.magenta })
hi("Boolean",        { fg = p.magenta })
hi("Float",          { fg = p.magenta })
hi("Identifier",     { fg = p.subtle })
hi("Function",       { fg = p.cyan })
hi("Statement",      { fg = p.blue })
hi("Conditional",    { fg = p.blue })
hi("Repeat",         { fg = p.blue })
hi("Label",          { fg = p.yellow })
hi("Operator",       { fg = p.blue })
hi("Keyword",        { fg = p.blue })
hi("Exception",      { fg = p.cyan })
hi("PreProc",        { fg = p.blue })
hi("Include",        { fg = p.cyan })
hi("Define",         { fg = p.blue })
hi("Macro",          { fg = p.blue })
hi("PreCondit",      { fg = p.blue })
hi("Type",           { fg = p.cyan })
hi("StorageClass",   { fg = p.blue })
hi("Structure",      { fg = p.cyan })
hi("Typedef",        { fg = p.cyan })
hi("Special",        { fg = p.yellow })
hi("SpecialComment", { fg = p.comment, italic = true })
hi("Underlined",     { underline = true })
hi("Error",          { fg = p.red })
hi("Todo",           { fg = p.yellow,  bold = true })

-- Diagnostics
hi("DiagnosticError",            { fg = p.red })
hi("DiagnosticWarn",             { fg = p.yellow })
hi("DiagnosticInfo",             { fg = p.cyan })
hi("DiagnosticHint",             { fg = p.cyan })
hi("DiagnosticOk",               { fg = p.green })
hi("DiagnosticUnderlineError",   { sp = p.red,    undercurl = true })
hi("DiagnosticUnderlineWarn",    { sp = p.yellow, undercurl = true })
hi("DiagnosticUnderlineInfo",    { sp = p.cyan,   undercurl = true })
hi("DiagnosticUnderlineHint",    { sp = p.cyan,   undercurl = true })

-- Diffs
hi("DiffAdd",    { fg = p.green })
hi("DiffChange", { fg = p.yellow })
hi("DiffDelete", { fg = p.red })
hi("DiffText",   { fg = p.cyan, bold = true })

-- Git signs
hi("GitSignsAdd",    { fg = p.green })
hi("GitSignsChange", { fg = p.yellow })
hi("GitSignsDelete", { fg = p.red })

-- Treesitter
hi("@comment",                { fg = p.comment, italic = true })
hi("@punctuation",            { fg = p.subtle })
hi("@string",                 { fg = p.green })
hi("@string.regex",           { fg = p.yellow })
hi("@number",                 { fg = p.magenta })
hi("@boolean",                { fg = p.magenta })
hi("@constant",               { fg = p.magenta })
hi("@constant.builtin",       { fg = p.magenta })
hi("@variable",               { fg = p.subtle })
hi("@variable.parameter",     { fg = p.subtle })
hi("@variable.builtin",       { fg = p.blue })
hi("@type",                   { fg = p.cyan })
hi("@type.builtin",           { fg = p.cyan })
hi("@function",               { fg = p.cyan })
hi("@function.builtin",       { fg = p.cyan })
hi("@constructor",            { fg = p.blue })
hi("@keyword",                { fg = p.blue })
hi("@keyword.operator",       { fg = p.blue })
hi("@operator",               { fg = p.blue })
hi("@tag",                    { fg = p.blue })
hi("@tag.attribute",          { fg = p.cyan, italic = true })
hi("@attribute",              { fg = p.cyan, italic = true })
hi("@property",               { fg = p.cyan })
hi("@field",                  { fg = p.subtle })

-- LSP semantic tokens
hi("@lsp.type.class",                  { link = "Type" })
hi("@lsp.type.function",               { link = "Function" })
hi("@lsp.type.interface",              { fg = p.cyan })
hi("@lsp.type.namespace",              { fg = p.cyan })
hi("@lsp.typemod.variable.readonly",   { fg = p.magenta })

-- Tabs / winbar
hi("TabLine",     { fg = p.dim,    bg = p.bg })
hi("TabLineFill", { fg = p.dim,    bg = p.bg })
hi("TabLineSel",  { fg = p.fg,     bg = p.bg_soft, bold = true })
hi("WinBar",      { fg = p.subtle, bg = p.bg })
hi("WinBarNC",    { fg = p.comment, bg = p.bg })

-- Terminal ANSI palette (exact Ghostty Cursor Dark / Cursor Light values)
local tc = is_light and {
  [0]  = "#141414", [1]  = "#CF2D56", [2]  = "#1F8A65", [3]  = "#A16900",
  [4]  = "#3C7CAB", [5]  = "#B8448B", [6]  = "#4C7F8C", [7]  = "#FCFCFC",
  [8]  = "#141414", [9]  = "#E75E78", [10] = "#55A583", [11] = "#C08532",
  [12] = "#6299C3", [13] = "#D06BA6", [14] = "#6F9BA6", [15] = "#FFFFFF",
} or {
  [0]  = "#2a2a2a", [1]  = "#bf616a", [2]  = "#a3be8c", [3]  = "#ebcb8b",
  [4]  = "#81a1c1", [5]  = "#b48ead", [6]  = "#88c0d0", [7]  = "#d8dee9",
  [8]  = "#505050", [9]  = "#bf616a", [10] = "#a3be8c", [11] = "#ebcb8b",
  [12] = "#81a1c1", [13] = "#b48ead", [14] = "#88c0d0", [15] = "#ffffff",
}
for i = 0, 15 do
  vim.g["terminal_color_" .. i] = tc[i]
end
