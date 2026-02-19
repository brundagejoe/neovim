-- Cursor Dark Midnight for Neovim (no alpha hexes)
-- Save as: ~/.config/nvim/colors/cursor_dark_midnight.lua

local p = {
  bg = "#191c22", -- terminal.background
  bg_soft = "#1e2127", -- editor.background
  fg = "#d8dee9", -- terminal.foreground
  subtle = "#7b88a1",
  dim = "#4c566a",

  red = "#bf616a",
  orange = "#d08770",
  yellow = "#ebcb8b",
  green = "#a3be8c",
  cyan = "#88c0d0",
  blue = "#81a1c1",
  teal = "#8fbcbb",
  magenta = "#b48ead",
  violet = "#7d7c9b",

  sel = "#434c5e", -- selection background
  cursor = "#8fbcbb",
  gutter = "#1e2127",
  border = "#272c36",
  comment = "#8597bc", -- from #8597BCA6 (alpha dropped)

  -- substitutes for former translucent colors
  splitfg = "#272c36", -- was #ffffff0d (very faint)
  searchbg = "#2a3a42", -- was #88c0d033
  faint = "#4c566a", -- was #4c566ab3
  winbar_nc = "#7b88a1", -- was #7b88a199
}

local function hi(group, opts) vim.api.nvim_set_hl(0, group, opts) end

vim.o.termguicolors = true
vim.o.background = "dark"

-- Core editor
hi("Normal", { fg = p.subtle, bg = p.bg_soft })
hi("NormalNC", { fg = p.subtle, bg = p.bg })
hi("Comment", { fg = p.comment, italic = true })
hi("Cursor", { reverse = false, fg = p.bg_soft, bg = p.cursor })
hi("CursorLine", { bg = "#21242b" })
hi("CursorColumn", { bg = "#21242b" })
hi("ColorColumn", { bg = "#21242b" })
hi("LineNr", { fg = p.dim, bg = p.gutter })
hi("CursorLineNr", { fg = "#687692", bg = p.gutter, bold = true })
hi("SignColumn", { bg = p.gutter })
hi("VertSplit", { fg = p.splitfg, bg = p.bg })
hi("WinSeparator", { fg = p.splitfg })
hi("StatusLine", { fg = "#4b5163", bg = p.bg })
hi("StatusLineNC", { fg = "#4b5163", bg = p.bg })
hi("Pmenu", { fg = p.fg, bg = "#191c22" })
hi("PmenuSel", { fg = p.fg, bg = p.sel })
hi("PmenuSbar", { bg = p.sel })
hi("PmenuThumb", { bg = p.dim })
hi("IncSearch", { bg = p.cyan, fg = "#1d2128" })
hi("Search", { bg = p.searchbg, fg = p.fg })
hi("Visual", { bg = p.sel })
hi("MatchParen", { fg = p.cyan, bold = true })
hi("Whitespace", { fg = p.faint })
hi("NonText", { fg = p.dim })
hi("SpecialKey", { fg = p.dim })
hi("Folded", { fg = p.subtle, bg = "#21242b", italic = true })
hi("FoldColumn", { fg = p.dim, bg = p.gutter })
hi("Directory", { fg = p.cyan })
hi("Title", { fg = p.cyan, bold = true })

-- Syntax (legacy groups)
hi("Constant", { fg = p.magenta })
hi("String", { fg = p.green })
hi("Character", { fg = p.yellow })
hi("Number", { fg = p.magenta })
hi("Boolean", { fg = p.magenta })
hi("Float", { fg = p.magenta })
hi("Identifier", { fg = p.fg })
hi("Function", { fg = p.cyan })
hi("Statement", { fg = p.blue })
hi("Conditional", { fg = p.blue })
hi("Repeat", { fg = p.blue })
hi("Label", { fg = p.yellow })
hi("Operator", { fg = p.blue })
hi("Keyword", { fg = p.blue })
hi("Exception", { fg = p.teal })
hi("PreProc", { fg = "#5e81ac" })
hi("Include", { fg = p.teal })
hi("Define", { fg = p.blue })
hi("Macro", { fg = p.blue })
hi("PreCondit", { fg = p.blue })
hi("Type", { fg = p.teal })
hi("StorageClass", { fg = p.blue })
hi("Structure", { fg = p.teal })
hi("Typedef", { fg = p.teal })
hi("Special", { fg = p.yellow })
hi("SpecialComment", { fg = p.comment, italic = true })
hi("Underlined", { underline = true })
hi("Error", { fg = p.red })
hi("Todo", { fg = p.yellow, bold = true })

-- Diagnostics
hi("DiagnosticError", { fg = p.red })
hi("DiagnosticWarn", { fg = p.yellow })
hi("DiagnosticInfo", { fg = p.cyan })
hi("DiagnosticHint", { fg = p.teal })
hi("DiagnosticOk", { fg = p.green })

hi("DiagnosticUnderlineError", { sp = p.red, undercurl = true })
hi("DiagnosticUnderlineWarn", { sp = p.yellow, undercurl = true })
hi("DiagnosticUnderlineInfo", { sp = p.cyan, undercurl = true })
hi("DiagnosticUnderlineHint", { sp = p.teal, undercurl = true })

-- Diffs
hi("DiffAdd", { fg = p.green })
hi("DiffChange", { fg = p.yellow })
hi("DiffDelete", { fg = p.red })
hi("DiffText", { fg = p.cyan, bold = true })

-- Git signs
hi("GitSignsAdd", { fg = p.green })
hi("GitSignsChange", { fg = p.yellow })
hi("GitSignsDelete", { fg = p.red })

-- Treesitter
local ts = function(g, o) hi(g, o) end
ts("@comment", { fg = p.comment, italic = true })
ts("@punctuation", { fg = p.fg })
ts("@string", { fg = p.green })
ts("@string.regex", { fg = p.yellow })
ts("@number", { fg = p.magenta })
ts("@boolean", { fg = p.magenta })
ts("@constant", { fg = p.magenta })
ts("@constant.builtin", { fg = p.violet })
ts("@variable", { fg = p.fg })
ts("@variable.parameter", { fg = p.fg })
ts("@variable.builtin", { fg = p.blue })
ts("@type", { fg = p.teal })
ts("@type.builtin", { fg = p.teal })
ts("@function", { fg = p.cyan })
ts("@function.builtin", { fg = p.cyan })
ts("@constructor", { fg = p.blue })
ts("@keyword", { fg = p.blue })
ts("@keyword.operator", { fg = p.blue })
ts("@operator", { fg = p.blue })
ts("@tag", { fg = p.blue })
ts("@tag.attribute", { fg = p.teal, italic = true })
ts("@attribute", { fg = p.teal, italic = true })
ts("@property", { fg = p.cyan })
ts("@field", { fg = p.fg })

-- LSP semantic tokens
hi("@lsp.type.class", { link = "Type" })
hi("@lsp.type.function", { link = "Function" })
hi("@lsp.type.interface", { fg = p.teal })
hi("@lsp.type.namespace", { fg = p.teal })
hi("@lsp.typemod.variable.readonly", { fg = p.magenta })

-- UI accents
hi("TabLine", { fg = "#4b5163", bg = p.bg })
hi("TabLineFill", { fg = "#4b5163", bg = p.bg })
hi("TabLineSel", { fg = p.fg, bg = p.bg_soft, bold = true })
hi("WinBar", { fg = p.subtle, bg = p.bg })
hi("WinBarNC", { fg = p.winbar_nc, bg = p.bg })
hi("FloatBorder", { fg = p.border, bg = "#191c22" })
hi("NormalFloat", { fg = p.fg, bg = "#191c22" })

-- Terminal ANSI (matches VS Code terminal.* colors)
vim.g.terminal_color_0 = "#272c36" -- black
vim.g.terminal_color_1 = "#bf616a" -- red
vim.g.terminal_color_2 = "#a3be8c" -- green
vim.g.terminal_color_3 = "#ebcb8b" -- yellow
vim.g.terminal_color_4 = "#81a1c1" -- blue
vim.g.terminal_color_5 = "#7d7c9b" -- magenta
vim.g.terminal_color_6 = "#88c0d0" -- cyan
vim.g.terminal_color_7 = "#e5e9f0" -- white

vim.g.terminal_color_8 = "#4c566a" -- bright black
vim.g.terminal_color_9 = "#bf616a" -- bright red
vim.g.terminal_color_10 = "#a3be8c" -- bright green
vim.g.terminal_color_11 = "#ebcb8b" -- bright yellow
vim.g.terminal_color_12 = "#81a1c1" -- bright blue
vim.g.terminal_color_13 = "#b48ead" -- bright magenta
vim.g.terminal_color_14 = "#8fbcbb" -- bright cyan
vim.g.terminal_color_15 = "#eceff4" -- bright white
