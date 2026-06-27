-- ~/.config/nvim/lua/zeri-core-elite/colors/zeri-core-elite.lua

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end
vim.o.background = "dark"
vim.g.colors_name = "zeri-core-elite"

local c = {
  bg         = "#111619",
  bg_dim     = "#090C0E",
  fg_bright  = "#EBF0F3", -- Reserved for high-emphasis
  fg         = "#D5DCE2",
  fg_mut     = "#8DA0A9",
  comment    = "#58666D",
  cyan       = "#579AA2",
  cyan_b     = "#6EB2BA",
  green      = "#5BA088",
  green_b    = "#70B79E",
  gold       = "#BFA067",
  gold_b     = "#D2B57E",
  blue       = "#4C84BD",
  blue_b     = "#659CD3",
  purple     = "#907CA3",
  purple_b   = "#A895BB",
  red        = "#CE6B7B",
  red_b      = "#DC8391",
}

local hi = function(group, opts) vim.api.nvim_set_hl(0, group, opts) end

-- ============================================================================
-- CORE UI (Modern Specifications)
-- ============================================================================
hi("Normal",        { fg = c.fg, bg = c.bg })
hi("NormalNC",       { fg = c.fg, bg = c.bg })
hi("NormalFloat",    { fg = c.fg, bg = c.bg_dim })
hi("FloatBorder",    { fg = c.comment, bg = c.bg_dim })
hi("FloatTitle",     { fg = c.blue_b, bg = c.bg_dim, bold = true })
hi("FloatFooter",    { fg = c.comment, bg = c.bg_dim })

hi("LineNr",         { fg = c.comment })
hi("CursorLine",     { bg = c.bg_dim })
hi("CursorLineNr",   { fg = c.gold_b, bold = true })
hi("Cursor",         { fg = c.bg_dim, bg = c.blue_b })

-- Visual selection optimized for extreme readability and slick contrast
hi("Visual",         { fg = c.bg_dim, bg = c.blue })
hi("VisualNOS",      { fg = c.bg_dim, bg = c.blue })

hi("WinSeparator",   { fg = c.comment, bold = true })
hi("VertSplit",      { link = "WinSeparator" }) -- Backward compatibility link

hi("Pmenu",          { fg = c.fg, bg = c.bg_dim })
hi("PmenuSel",       { fg = c.bg_dim, bg = c.blue })
hi("PmenuSbar",      { bg = c.bg_dim })
hi("PmenuThumb",     { bg = c.comment })
hi("PmenuKind",      { fg = c.purple_b, bg = c.bg_dim })
hi("PmenuKindSel",   { fg = c.bg_dim, bg = c.blue })
hi("PmenuExtra",     { fg = c.fg_mut, bg = c.bg_dim })
hi("PmenuExtraSel",  { fg = c.bg_dim, bg = c.blue })

-- Command Line & Message UI
hi("ModeMsg",        { fg = c.fg_mut, bold = true })
hi("MoreMsg",        { fg = c.green_b })
hi("MsgArea",        { fg = c.fg })
hi("MsgSeparator",   { fg = c.comment, bg = c.bg_dim })
hi("Question",       { fg = c.cyan_b })

-- Balanced Statusline & Mode Highlight Vectors
hi("StatusLine",     { fg = c.fg, bg = c.bg_dim })
hi("StatusLineNC",   { fg = c.comment, bg = c.bg_dim })
hi("StatusLineNormal", { fg = c.bg_dim, bg = c.blue, bold = true })
hi("StatusLineInsert", { fg = c.bg_dim, bg = c.green, bold = true })
hi("StatusLineVisual", { fg = c.bg_dim, bg = c.purple, bold = true })

hi("TabLine",        { fg = c.comment, bg = c.bg_dim })
hi("TabLineSel",     { fg = c.fg_bright, bg = c.bg, bold = true })
hi("TabLineFill",    { bg = c.bg_dim })

hi("Search",         { fg = c.bg_dim, bg = c.gold_b })
hi("IncSearch",      { fg = c.bg_dim, bg = c.blue_b })
hi("CurSearch",      { fg = c.bg_dim, bg = c.gold_b })

hi("MatchParen",     { fg = c.gold_b, bold = true, underline = true })
hi("Folded",         { fg = c.fg_mut, bg = c.bg_dim, italic = true })
hi("FoldColumn",     { fg = c.comment, bg = c.bg })
hi("SignColumn",     { bg = c.bg })
hi("ColorColumn",    { bg = c.bg_dim })
hi("Whitespace",     { fg = c.bg_dim })
hi("NonText",        { fg = c.bg_dim })
hi("EndOfBuffer",    { fg = c.bg })
hi("Conceal",        { fg = c.comment })
hi("SpecialKey",     { fg = c.comment })

hi("Title",          { fg = c.blue_b, bold = true })
hi("Directory",      { fg = c.cyan })

-- Spell Checking
hi("SpellBad",       { undercurl = true, sp = c.red_b })
hi("SpellCap",       { undercurl = true, sp = c.gold_b })
hi("SpellLocal",     { undercurl = true, sp = c.cyan_b })
hi("SpellRare",      { undercurl = true, sp = c.purple_b })

-- ============================================================================
-- STANDARD SYNTAX
-- ============================================================================
hi("Comment",        { fg = c.comment, italic = true })
hi("String",         { fg = c.green })
hi("Character",      { fg = c.green })
hi("Number",         { fg = c.gold_b })
hi("Boolean",        { fg = c.gold_b })
hi("Float",          { fg = c.gold_b })
hi("Constant",       { fg = c.gold_b })
hi("Identifier",     { fg = c.fg })
hi("Function",       { fg = c.blue_b })
hi("Statement",      { fg = c.purple })
hi("Conditional",    { fg = c.purple_b })
hi("Repeat",         { fg = c.purple_b })
hi("Label",          { fg = c.purple_b })
hi("Operator",       { fg = c.fg_mut })
hi("Keyword",        { fg = c.purple })
hi("Exception",      { fg = c.red_b })
hi("PreProc",        { fg = c.purple_b })
hi("Include",        { fg = c.purple_b })
hi("Define",         { fg = c.purple_b })
hi("Macro",          { fg = c.cyan_b })
hi("Type",           { fg = c.cyan_b })
hi("StorageClass",   { fg = c.purple })
hi("Structure",      { fg = c.cyan_b })
hi("Typedef",        { fg = c.cyan_b })
hi("Special",        { fg = c.cyan })
hi("SpecialChar",    { fg = c.cyan })
hi("Tag",            { fg = c.cyan_b })
hi("Delimiter",      { fg = c.fg_mut })
hi("SpecialComment", { fg = c.gold, italic = true })
hi("Underlined",     { underline = true })
hi("Bold",           { bold = true })
hi("Italic",         { italic = true })
hi("Todo",           { fg = c.bg_dim, bg = c.gold_b, bold = true })

-- ============================================================================
-- DIAGNOSTICS & LSP ECOSYSTEM
-- ============================================================================
hi("Error",            { fg = c.red_b })
hi("ErrorMsg",         { fg = c.red_b, bold = true })
hi("WarningMsg",       { fg = c.gold })

hi("DiagnosticError",  { fg = c.red_b })
hi("DiagnosticWarn",   { fg = c.gold_b })
hi("DiagnosticInfo",   { fg = c.blue_b })
hi("DiagnosticHint",   { fg = c.cyan_b })
hi("DiagnosticOk",     { fg = c.green_b })

hi("DiagnosticUnderlineError", { undercurl = true, sp = c.red_b })
hi("DiagnosticUnderlineWarn",  { undercurl = true, sp = c.gold_b })
hi("DiagnosticUnderlineInfo",  { undercurl = true, sp = c.blue_b })
hi("DiagnosticUnderlineHint",  { undercurl = true, sp = c.cyan_b })
hi("DiagnosticUnderlineOk",    { undercurl = true, sp = c.green_b })

hi("DiagnosticVirtualTextError", { fg = c.red_b, bg = c.bg_dim })
hi("DiagnosticVirtualTextWarn",  { fg = c.gold_b, bg = c.bg_dim })
hi("DiagnosticVirtualTextInfo",  { fg = c.blue_b, bg = c.bg_dim })
hi("DiagnosticVirtualTextHint",  { fg = c.cyan_b, bg = c.bg_dim })

hi("LspReferenceText",  { fg = c.bg_dim, bg = c.blue_b })
hi("LspReferenceRead",  { fg = c.bg_dim, bg = c.blue_b })
hi("LspReferenceWrite", { fg = c.bg_dim, bg = c.blue_b })
hi("LspSignatureActiveParameter", { fg = c.gold_b, bold = true })
hi("LspInlayHint",      { fg = c.comment, italic = true })

-- Semantic Tokens (Modern LSP Styling Mapping)
hi("@lsp.type.class",         { link = "Type" })
hi("@lsp.type.decorator",     { link = "Function" })
hi("@lsp.type.enum",          { link = "Type" })
hi("@lsp.type.enumMember",    { link = "Constant" })
hi("@lsp.type.function",      { link = "Function" })
hi("@lsp.type.interface",     { link = "Type" })
hi("@lsp.type.macro",         { link = "Macro" })
hi("@lsp.type.method",        { link = "@function.method" })
hi("@lsp.type.namespace",     { link = "@module" })
hi("@lsp.type.parameter",     { link = "@variable.parameter" })
hi("@lsp.type.property",      { link = "@property" })
hi("@lsp.type.struct",        { link = "Type" })
hi("@lsp.type.type",          { link = "Type" })
hi("@lsp.type.variable",      { link = "@variable" })

-- ============================================================================
-- DIFF / GIT
-- ============================================================================
hi("DiffAdd",    { fg = c.green_b, bg = c.bg_dim })
hi("DiffChange", { fg = c.gold_b,  bg = c.bg_dim })
-- sp ensures the deleted line decoration looks sleek in diff tools
hi("DiffDelete", { fg = c.red,     bg = c.bg_dim, sp = c.comment })
hi("DiffText",   { fg = c.blue_b,  bg = c.bg_dim })

hi("GitSignsAdd",          { fg = c.green_b })
hi("GitSignsChange",       { fg = c.gold_b })
hi("GitSignsDelete",       { fg = c.red_b })
hi("GitSignsAddNr",        { fg = c.green_b })
hi("GitSignsChangeNr",     { fg = c.gold_b })
hi("GitSignsDeleteNr",     { fg = c.red_b })
hi("GitSignsAddLn",        { bg = c.bg_dim })
hi("GitSignsChangeLn",     { bg = c.bg_dim })
hi("GitSignsDeleteLn",     { bg = c.bg_dim })

-- ============================================================================
-- MODERN TREESITTER CAPTURES (No legacy properties)
-- ============================================================================
hi("@comment",               { link = "Comment" })
hi("@comment.documentation", { fg = c.fg_mut, italic = true })
hi("@string",                { link = "String" })
hi("@string.escape",         { fg = c.cyan_b })
hi("@string.special",        { fg = c.cyan })
hi("@number",                { link = "Number" })
hi("@number.float",          { link = "Float" })
hi("@boolean",               { link = "Boolean" })
hi("@constant",              { link = "Constant" })
hi("@constant.builtin",      { fg = c.gold_b, bold = true })
hi("@constant.macro",        { fg = c.cyan_b })

-- Modern Variable definitions
hi("@variable",              { fg = c.fg })
hi("@variable.builtin",      { fg = c.purple_b, italic = true })
hi("@variable.parameter",    { fg = c.fg_mut })
hi("@variable.member",       { fg = c.fg_mut }) -- Fully replaces deprecated @field

-- Modern Function definitions
hi("@function",              { link = "Function" })
hi("@function.builtin",      { fg = c.blue_b, italic = true })
hi("@function.call",         { fg = c.blue_b })
hi("@function.macro",        { fg = c.cyan_b })
hi("@function.method",       { fg = c.blue_b }) -- Fully replaces deprecated @method
hi("@function.method.call",  { fg = c.blue_b })
hi("@constructor",           { fg = c.cyan_b, bold = true })

-- Keywords
hi("@keyword",               { link = "Keyword" })
hi("@keyword.function",      { fg = c.purple })
hi("@keyword.operator",      { fg = c.purple_b })
hi("@keyword.return",        { fg = c.purple_b, bold = true })
hi("@keyword.import",        { fg = c.purple_b })
hi("@keyword.conditional",   { fg = c.purple_b })
hi("@keyword.repeat",        { fg = c.purple_b })
hi("@keyword.exception",     { fg = c.red_b })

-- Types
hi("@type",                  { link = "Type" })
hi("@type.builtin",          { fg = c.cyan_b, italic = true })
hi("@type.definition",       { fg = c.cyan_b })

hi("@property",              { fg = c.fg_mut })

-- Punctuation & Operators
hi("@punctuation.delimiter", { fg = c.fg_mut })
hi("@punctuation.bracket",   { fg = c.fg_mut })
hi("@punctuation.special",   { fg = c.cyan })
hi("@operator",              { link = "Operator" })

-- HTML/XML Tags
hi("@tag",                   { fg = c.cyan_b })
hi("@tag.attribute",         { fg = c.gold_b, italic = true })
hi("@tag.delimiter",         { fg = c.fg_mut })

hi("@module",                { fg = c.cyan })
hi("@label",                 { fg = c.purple_b })
hi("@attribute",             { fg = c.gold })

-- Markdown (Highly Aesthetic Multi-Level Nesting)
hi("@markup.heading.1",      { fg = c.blue_b, bold = true })
hi("@markup.heading.2",      { fg = c.cyan_b, bold = true })
hi("@markup.heading.3",      { fg = c.purple_b, bold = true })
hi("@markup.heading.4",      { fg = c.green_b, bold = true })
hi("@markup.heading.5",      { fg = c.gold_b, bold = true })
hi("@markup.heading.6",      { fg = c.fg_mut, bold = true })
hi("@markup.italic",         { italic = true, fg = c.fg })
hi("@markup.strong",         { bold = true, fg = c.fg })
hi("@markup.link",           { fg = c.cyan_b, underline = true })
hi("@markup.link.url",       { fg = c.green_b, underline = true })
hi("@markup.raw",            { fg = c.gold_b })
hi("@markup.list",           { fg = c.purple_b })

-- ============================================================================
-- EXTENDED ECOSYSTEM PLUGINS
-- ============================================================================

-- Telescope
hi("TelescopeNormal",         { fg = c.fg, bg = c.bg_dim })
hi("TelescopeBorder",         { fg = c.comment, bg = c.bg_dim })
hi("TelescopePromptNormal",   { fg = c.fg, bg = c.bg_dim })
hi("TelescopePromptBorder",   { fg = c.blue, bg = c.bg_dim })
hi("TelescopePromptTitle",    { fg = c.bg_dim, bg = c.blue_b, bold = true })
hi("TelescopeResultsTitle",   { fg = c.bg_dim, bg = c.cyan_b, bold = true })
hi("TelescopePreviewTitle",   { fg = c.bg_dim, bg = c.green_b, bold = true })
hi("TelescopeSelection",      { fg = c.bg_dim, bg = c.blue })
hi("TelescopeSelectionCaret", { fg = c.gold_b })
hi("TelescopeMatching",        { fg = c.gold_b, bold = true })

-- Which-Key
hi("WhichKey",            { fg = c.blue_b, bold = true })
hi("WhichKeyGroup",       { fg = c.purple_b })
hi("WhichKeyDesc",        { fg = c.fg })
hi("WhichKeySeparator",   { fg = c.comment })
hi("WhichKeyFloat",       { bg = c.bg_dim })

-- Nvim-Notify
hi("NotifyERRORBorder", { fg = c.red_b })
hi("NotifyWARNBorder",  { fg = c.gold_b })
hi("NotifyINFOBorder",  { fg = c.blue_b })
hi("NotifyERRORIcon",   { fg = c.red_b })
hi("NotifyWARNIcon",    { fg = c.gold_b })
hi("NotifyINFOIcon",    { fg = c.blue_b })

-- Bufferline / Indent-Blankline
hi("BufferLineIndicatorSelected", { fg = c.blue_b })
hi("BufferLineFill",              { bg = c.bg_dim })
hi("IblIndent",                   { fg = c.bg_dim })
hi("IblScope",                    { fg = c.comment })

-- Completion Engines: Nvim-Cmp
hi("CmpItemAbbrMatch",        { fg = c.fg_bright, bold = true })
hi("CmpItemAbbrMatchFuzzy",   { fg = c.gold_b })
hi("CmpItemKindFunction",     { fg = c.blue_b })
hi("CmpItemKindVariable",     { fg = c.fg_mut })
hi("CmpItemKindKeyword",      { fg = c.purple })
hi("CmpItemKindClass",        { fg = c.cyan_b })
hi("CmpItemKindModule",       { fg = c.cyan })
hi("CmpItemKindSnippet",      { fg = c.green_b })

-- Completion Engines: Blink.cmp (Modern, Ultra-Fast Engine)
hi("BlinkCmpDoc",            { fg = c.fg, bg = c.bg_dim })
hi("BlinkCmpDocBorder",      { fg = c.comment, bg = c.bg_dim })
hi("BlinkCmpMenu",           { fg = c.fg, bg = c.bg_dim })
hi("BlinkCmpMenuBorder",     { fg = c.comment, bg = c.bg_dim })
hi("BlinkCmpLabelMatch",     { fg = c.fg_bright, bold = true })
hi("BlinkCmpKindFunction",   { fg = c.blue_b })
hi("BlinkCmpKindVariable",   { fg = c.fg_mut })
hi("BlinkCmpKindKeyword",    { fg = c.purple })

