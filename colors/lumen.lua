-- Lumen v3 - A grounded, amber-lit workspace theme for deep creative flow
-- Green as earth, amber as light, ivory as breath
--
-- GitHub: https://github.com/TobiasDev/lumen-nvim
-- Part of the Lumen Theme Suite: https://github.com/TobiasDev/lumen

vim.cmd('hi clear')
if vim.fn.exists('syntax_on') then
  vim.cmd('syntax reset')
end

vim.o.background = 'dark'
vim.g.colors_name = 'lumen'

-- =============================================================================
-- Color Palette
-- =============================================================================
local colors = {
  -- Core Backgrounds
  bg_primary = '#252E25',      -- Main surface
  bg_secondary = '#2B362B',    -- Panels, sidebars
  bg_tertiary = '#1E261E',     -- Depth layers
  bg_active = '#37483A',       -- Active selection, soft moss
  bg_inactive = '#1A211A',     -- Restful dimmed layer
  
  -- Core Text
  fg_primary = '#EAE6D5',      -- Main text - soft ivory
  fg_secondary = '#C0BCA5',    -- Labels, metadata - warm beige-gray
  fg_muted = '#8A9A88',        -- Comments, hints - soft sage
  
  -- UI Elements
  border = '#2C3A2C',          -- Separators
  selection = '#4A5A49',       -- Soft moss highlight
  scrollbar = '#5C6B5A',       -- Calm sage-gray
  
  -- Accent (Primary brand color)
  accent = '#E7B77A',          -- Amber/orange - cursor, important elements
  
  -- Semantic Colors (Soft variants - blend with theme)
  red_soft = '#E3947D',
  orange_soft = '#E7B77A',     -- Same as accent
  yellow_soft = '#ECD2A5',
  green_soft = '#A3C9A9',
  cyan_soft = '#A2D1CC',
  blue_soft = '#AAC0C9',
  purple_soft = '#C2B2D1',
  magenta_soft = '#D4A8B8',
  
  -- Semantic Colors (Strong variants - high visibility)
  red_strong = '#F1735D',
  orange_strong = '#F5B53C',
  yellow_strong = '#FFD67C',
  green_strong = '#78A67E',
  cyan_strong = '#5FB8B0',
  blue_strong = '#6B9AB8',
  purple_strong = '#9B7BB8',
  magenta_strong = '#C97A9A',
  
  -- Syntax Colors (Custom tones for code hierarchy)
  keyword = '#E0D0A0',         -- Ochre - distinct from all semantics
  func = '#C3D9B7',            -- Sage-green - organic, calm
  string = '#ECD2A5',          -- Warm data literal
  number = '#DAB77F',          -- Muted gold - numeric distinction
  type = '#D8CFB0',            -- Creamy beige - structural
  constant = '#E7B77A',        -- Accent color
  parameter = '#CBC0A8',       -- Neutral tan - supporting role
  operator = '#ABB59E',        -- Gray-green - quiet structure
  bracket = '#ABB59E',         -- Matches operator
  comment = '#8A9A88',         -- Muted sage (same as fg_muted)
  
  -- State Colors
  error = '#F1735D',           -- Red strong
  warning = '#ECD2A5',         -- Yellow soft
  info = '#A2D1CC',            -- Cyan soft
  success = '#A3C9A9',         -- Green soft
  hint = '#C0BCA5',            -- Secondary text
  
  -- Git Colors
  git_add = '#A3C9A9',         -- Green soft
  git_change = '#E7B77A',      -- Accent
  git_delete = '#E3947D',      -- Red soft
  
  -- Diff backgrounds (subtle)
  diff_add_bg = '#2D3A2D',     -- Subtle forest floor green
  diff_change_bg = '#35352A',  -- Muted amber/brown
  diff_delete_bg = '#3A2D2D',  -- Soft clay red
}

-- =============================================================================
-- Helper Function
-- =============================================================================
local function hi(group, opts)
  local cmd = 'hi ' .. group
  if opts.fg then cmd = cmd .. ' guifg=' .. opts.fg end
  if opts.bg then cmd = cmd .. ' guibg=' .. opts.bg end
  if opts.sp then cmd = cmd .. ' guisp=' .. opts.sp end
  if opts.style then cmd = cmd .. ' gui=' .. opts.style end
  if opts.link then cmd = 'hi! link ' .. group .. ' ' .. opts.link end
  vim.cmd(cmd)
end

-- =============================================================================
-- Editor UI
-- =============================================================================
hi('Normal', { fg = colors.fg_primary, bg = colors.bg_primary })
hi('NormalFloat', { fg = colors.fg_primary, bg = colors.bg_secondary })
hi('NormalNC', { fg = colors.fg_primary, bg = colors.bg_primary })
hi('Cursor', { fg = colors.bg_primary, bg = colors.accent })
hi('CursorLine', { bg = colors.bg_active })
hi('CursorColumn', { bg = colors.bg_active })
hi('LineNr', { fg = colors.fg_muted })
hi('CursorLineNr', { fg = colors.accent, style = 'bold' })
hi('SignColumn', { bg = colors.bg_primary })
hi('ColorColumn', { bg = colors.bg_secondary })
hi('VertSplit', { fg = colors.border })
hi('WinSeparator', { fg = colors.border })
hi('Folded', { fg = colors.fg_secondary, bg = colors.bg_secondary })
hi('FoldColumn', { fg = colors.fg_muted, bg = colors.bg_primary })
hi('EndOfBuffer', { fg = colors.bg_primary })

-- Statusline & Tabline
hi('StatusLine', { fg = colors.fg_primary, bg = colors.bg_secondary })
hi('StatusLineNC', { fg = colors.fg_muted, bg = colors.bg_inactive })
hi('TabLine', { fg = colors.fg_secondary, bg = colors.bg_secondary })
hi('TabLineFill', { bg = colors.bg_primary })
hi('TabLineSel', { fg = colors.accent, bg = colors.bg_active, style = 'bold' })

-- Pmenu (Completion Menu)
hi('Pmenu', { fg = colors.fg_primary, bg = colors.bg_secondary })
hi('PmenuSel', { fg = colors.bg_primary, bg = colors.accent })
hi('PmenuSbar', { bg = colors.scrollbar })
hi('PmenuThumb', { bg = colors.accent })
hi('PmenuKind', { fg = colors.accent, bg = colors.bg_secondary })
hi('PmenuKindSel', { fg = colors.bg_primary, bg = colors.accent })
hi('PmenuExtra', { fg = colors.fg_secondary, bg = colors.bg_secondary })
hi('PmenuExtraSel', { fg = colors.bg_secondary, bg = colors.accent })

-- Search & Selection
hi('Search', { fg = colors.fg_primary, bg = colors.selection })
hi('IncSearch', { fg = colors.bg_primary, bg = colors.accent })
hi('CurSearch', { fg = colors.bg_primary, bg = colors.accent })
hi('Visual', { bg = colors.bg_active })
hi('VisualNOS', { bg = colors.bg_active })

-- Messages & Command Line
hi('ModeMsg', { fg = colors.accent, style = 'bold' })
hi('MoreMsg', { fg = colors.info })
hi('Question', { fg = colors.info })
hi('ErrorMsg', { fg = colors.error })
hi('WarningMsg', { fg = colors.warning })

-- Spell Checking
hi('SpellBad', { sp = colors.error, style = 'undercurl' })
hi('SpellCap', { sp = colors.warning, style = 'undercurl' })
hi('SpellLocal', { sp = colors.info, style = 'undercurl' })
hi('SpellRare', { sp = colors.hint, style = 'undercurl' })

-- Whitespace
hi('Whitespace', { fg = colors.border })
hi('NonText', { fg = colors.border })
hi('SpecialKey', { fg = colors.border })

-- =============================================================================
-- Diff Mode
-- =============================================================================
hi('DiffAdd', { fg = colors.git_add, bg = colors.diff_add_bg })
hi('DiffChange', { fg = colors.git_change, bg = colors.diff_change_bg })
hi('DiffDelete', { fg = colors.git_delete, bg = colors.diff_delete_bg })
hi('DiffText', { fg = colors.bg_primary, bg = colors.git_change, style = 'bold' })

-- Git Signs (gitsigns.nvim)
hi('GitSignsAdd', { fg = colors.git_add })
hi('GitSignsChange', { fg = colors.git_change })
hi('GitSignsDelete', { fg = colors.git_delete })
hi('GitSignsAddNr', { fg = colors.git_add })
hi('GitSignsChangeNr', { fg = colors.git_change })
hi('GitSignsDeleteNr', { fg = colors.git_delete })
hi('GitSignsAddLn', { bg = colors.diff_add_bg })
hi('GitSignsChangeLn', { bg = colors.diff_change_bg })
hi('GitSignsDeleteLn', { bg = colors.diff_delete_bg })

-- =============================================================================
-- Standard Syntax Highlighting
-- =============================================================================
hi('Comment', { fg = colors.comment, style = 'italic' })

hi('Constant', { fg = colors.constant })
hi('String', { fg = colors.string })
hi('Character', { fg = colors.string })
hi('Number', { fg = colors.number })
hi('Boolean', { fg = colors.constant })
hi('Float', { fg = colors.number })

hi('Identifier', { fg = colors.fg_primary })
hi('Function', { fg = colors.func })

hi('Statement', { fg = colors.keyword })
hi('Conditional', { fg = colors.keyword })
hi('Repeat', { fg = colors.keyword })
hi('Label', { fg = colors.keyword })
hi('Operator', { fg = colors.operator })
hi('Keyword', { fg = colors.keyword })
hi('Exception', { fg = colors.keyword })

hi('PreProc', { fg = colors.keyword })
hi('Include', { fg = colors.keyword })
hi('Define', { fg = colors.keyword })
hi('Macro', { fg = colors.keyword })
hi('PreCondit', { fg = colors.keyword })

hi('Type', { fg = colors.type })
hi('StorageClass', { fg = colors.keyword })
hi('Structure', { fg = colors.type })
hi('Typedef', { fg = colors.type })

hi('Special', { fg = colors.accent })
hi('SpecialChar', { fg = colors.accent })
hi('Tag', { fg = colors.accent })
hi('Delimiter', { fg = colors.bracket })
hi('SpecialComment', { fg = colors.comment, style = 'italic' })
hi('Debug', { fg = colors.error })

hi('Underlined', { style = 'underline' })
hi('Ignore', { fg = colors.fg_muted })
hi('Error', { fg = colors.error })
hi('Todo', { fg = colors.warning, style = 'bold' })

-- =============================================================================
-- Treesitter Syntax
-- =============================================================================
-- Variables & Parameters
hi('@variable', { fg = colors.fg_primary })
hi('@variable.builtin', { fg = colors.constant })
hi('@variable.parameter', { fg = colors.parameter })
hi('@variable.member', { fg = colors.fg_primary })

hi('@parameter', { fg = colors.parameter })

-- Constants & Literals
hi('@constant', { fg = colors.constant })
hi('@constant.builtin', { fg = colors.constant })
hi('@constant.macro', { fg = colors.keyword })

hi('@string', { fg = colors.string })
hi('@string.escape', { fg = colors.accent })
hi('@string.special', { fg = colors.accent })
hi('@string.regexp', { fg = colors.accent })

hi('@character', { fg = colors.string })
hi('@character.special', { fg = colors.accent })

hi('@number', { fg = colors.number })
hi('@number.float', { fg = colors.number })

hi('@boolean', { fg = colors.constant })

-- Functions & Methods
hi('@function', { fg = colors.func })
hi('@function.builtin', { fg = colors.func })
hi('@function.call', { fg = colors.func })
hi('@function.macro', { fg = colors.keyword })

hi('@method', { fg = colors.func })
hi('@method.call', { fg = colors.func })

hi('@constructor', { fg = colors.type })

-- Keywords & Operators
hi('@keyword', { fg = colors.keyword })
hi('@keyword.function', { fg = colors.keyword })
hi('@keyword.operator', { fg = colors.operator })
hi('@keyword.return', { fg = colors.keyword })
hi('@keyword.conditional', { fg = colors.keyword })
hi('@keyword.repeat', { fg = colors.keyword })
hi('@keyword.import', { fg = colors.keyword })
hi('@keyword.exception', { fg = colors.keyword })

hi('@operator', { fg = colors.operator })

hi('@conditional', { fg = colors.keyword })
hi('@repeat', { fg = colors.keyword })
hi('@exception', { fg = colors.keyword })

-- Types
hi('@type', { fg = colors.type })
hi('@type.builtin', { fg = colors.type })
hi('@type.definition', { fg = colors.type })
hi('@type.qualifier', { fg = colors.keyword })

hi('@storageclass', { fg = colors.keyword })
hi('@attribute', { fg = colors.accent })
hi('@field', { fg = colors.fg_primary })
hi('@property', { fg = colors.fg_primary })

-- Punctuation
hi('@punctuation.delimiter', { fg = colors.operator })
hi('@punctuation.bracket', { fg = colors.bracket })
hi('@punctuation.special', { fg = colors.accent })

-- Comments & Documentation
hi('@comment', { fg = colors.comment, style = 'italic' })
hi('@comment.documentation', { fg = colors.comment, style = 'italic' })
hi('@comment.error', { fg = colors.error })
hi('@comment.warning', { fg = colors.warning })
hi('@comment.todo', { fg = colors.warning, style = 'bold' })
hi('@comment.note', { fg = colors.info })

-- Tags (HTML, XML, JSX)
hi('@tag', { fg = colors.accent })
hi('@tag.attribute', { fg = colors.parameter })
hi('@tag.delimiter', { fg = colors.bracket })

-- Misc
hi('@label', { fg = colors.keyword })
hi('@namespace', { fg = colors.type })
hi('@symbol', { fg = colors.constant })

-- Text & Markup (for Markdown, etc.)
hi('@text', { fg = colors.fg_primary })
hi('@text.strong', { fg = colors.fg_primary, style = 'bold' })
hi('@text.emphasis', { fg = colors.fg_secondary, style = 'italic' })
hi('@text.underline', { style = 'underline' })
hi('@text.strike', { style = 'strikethrough' })
hi('@text.title', { fg = colors.keyword, style = 'bold' })
hi('@text.literal', { fg = colors.accent })
hi('@text.uri', { fg = colors.fg_muted, style = 'italic,underline' })
hi('@text.math', { fg = colors.accent })
hi('@text.reference', { fg = colors.accent })
hi('@text.environment', { fg = colors.accent })
hi('@text.environment.name', { fg = colors.type })

hi('@text.note', { fg = colors.info })
hi('@text.warning', { fg = colors.warning })
hi('@text.danger', { fg = colors.error })

-- =============================================================================
-- LSP Semantic Tokens
-- =============================================================================
hi('@lsp.type.class', { fg = colors.type })
hi('@lsp.type.comment', { link = '@comment' })
hi('@lsp.type.decorator', { fg = colors.accent })
hi('@lsp.type.enum', { fg = colors.type })
hi('@lsp.type.enumMember', { fg = colors.constant })
hi('@lsp.type.function', { fg = colors.func })
hi('@lsp.type.interface', { fg = colors.type })
hi('@lsp.type.macro', { fg = colors.keyword })
hi('@lsp.type.method', { fg = colors.func })
hi('@lsp.type.namespace', { fg = colors.type })
hi('@lsp.type.parameter', { fg = colors.parameter })
hi('@lsp.type.property', { fg = colors.fg_primary })
hi('@lsp.type.struct', { fg = colors.type })
hi('@lsp.type.type', { fg = colors.type })
hi('@lsp.type.typeParameter', { fg = colors.parameter })
hi('@lsp.type.variable', { fg = colors.fg_primary })

-- LSP Modifiers
hi('@lsp.mod.readonly', { fg = colors.constant })
hi('@lsp.mod.deprecated', { style = 'strikethrough' })

-- =============================================================================
-- LSP Diagnostics
-- =============================================================================
hi('DiagnosticError', { fg = colors.error })
hi('DiagnosticWarn', { fg = colors.warning })
hi('DiagnosticInfo', { fg = colors.info })
hi('DiagnosticHint', { fg = colors.hint })
hi('DiagnosticOk', { fg = colors.success })

hi('DiagnosticUnderlineError', { sp = colors.error, style = 'undercurl' })
hi('DiagnosticUnderlineWarn', { sp = colors.warning, style = 'undercurl' })
hi('DiagnosticUnderlineInfo', { sp = colors.info, style = 'undercurl' })
hi('DiagnosticUnderlineHint', { sp = colors.hint, style = 'undercurl' })
hi('DiagnosticUnderlineOk', { sp = colors.success, style = 'undercurl' })

hi('DiagnosticVirtualTextError', { fg = colors.error, bg = colors.bg_primary })
hi('DiagnosticVirtualTextWarn', { fg = colors.warning, bg = colors.bg_primary })
hi('DiagnosticVirtualTextInfo', { fg = colors.info, bg = colors.bg_primary })
hi('DiagnosticVirtualTextHint', { fg = colors.hint, bg = colors.bg_primary })

hi('DiagnosticSignError', { fg = colors.error })
hi('DiagnosticSignWarn', { fg = colors.warning })
hi('DiagnosticSignInfo', { fg = colors.info })
hi('DiagnosticSignHint', { fg = colors.hint })

hi('DiagnosticFloatingError', { fg = colors.error, bg = colors.bg_secondary })
hi('DiagnosticFloatingWarn', { fg = colors.warning, bg = colors.bg_secondary })
hi('DiagnosticFloatingInfo', { fg = colors.info, bg = colors.bg_secondary })
hi('DiagnosticFloatingHint', { fg = colors.hint, bg = colors.bg_secondary })

-- =============================================================================
-- LSP References
-- =============================================================================
hi('LspReferenceText', { bg = colors.selection })
hi('LspReferenceRead', { bg = colors.selection })
hi('LspReferenceWrite', { bg = colors.selection, style = 'bold' })

-- LSP Signature Help
hi('LspSignatureActiveParameter', { fg = colors.accent, style = 'bold' })

-- LSP Code Lens
hi('LspCodeLens', { fg = colors.fg_muted, style = 'italic' })
hi('LspCodeLensSeparator', { fg = colors.border })

-- =============================================================================
-- Plugin Support: Telescope
-- =============================================================================
hi('TelescopeBorder', { fg = colors.border, bg = colors.bg_tertiary })
hi('TelescopePromptBorder', { fg = colors.border, bg = colors.bg_tertiary })
hi('TelescopeResultsBorder', { fg = colors.border, bg = colors.bg_tertiary })
hi('TelescopePreviewBorder', { fg = colors.border, bg = colors.bg_tertiary })

hi('TelescopeNormal', { fg = colors.fg_primary, bg = colors.bg_tertiary })
hi('TelescopePromptNormal', { fg = colors.fg_primary, bg = colors.bg_tertiary })
hi('TelescopeResultsNormal', { fg = colors.fg_primary, bg = colors.bg_tertiary })
hi('TelescopePreviewNormal', { fg = colors.fg_primary, bg = colors.bg_tertiary })

hi('TelescopeSelection', { fg = colors.accent, bg = colors.selection })
hi('TelescopeSelectionCaret', { fg = colors.accent, bg = colors.selection })
hi('TelescopeMultiSelection', { fg = colors.success, bg = colors.selection })

hi('TelescopeMatching', { fg = colors.accent, style = 'bold' })
hi('TelescopePromptPrefix', { fg = colors.accent })

hi('TelescopeTitle', { fg = colors.accent, style = 'bold' })
hi('TelescopePromptTitle', { fg = colors.accent, style = 'bold' })
hi('TelescopeResultsTitle', { fg = colors.accent, style = 'bold' })
hi('TelescopePreviewTitle', { fg = colors.accent, style = 'bold' })

-- =============================================================================
-- Plugin Support: NvimTree
-- =============================================================================
hi('NvimTreeNormal', { fg = colors.fg_primary, bg = colors.bg_secondary })
hi('NvimTreeNormalNC', { fg = colors.fg_primary, bg = colors.bg_secondary })
hi('NvimTreeEndOfBuffer', { fg = colors.bg_secondary, bg = colors.bg_secondary })

hi('NvimTreeFolderName', { fg = colors.fg_primary })
hi('NvimTreeOpenedFolderName', { fg = colors.accent, style = 'bold' })
hi('NvimTreeEmptyFolderName', { fg = colors.fg_muted })
hi('NvimTreeFolderIcon', { fg = colors.accent })

hi('NvimTreeRootFolder', { fg = colors.accent, style = 'bold' })
hi('NvimTreeSymlink', { fg = colors.info })
hi('NvimTreeExecFile', { fg = colors.success })
hi('NvimTreeOpenedFile', { fg = colors.accent })
hi('NvimTreeSpecialFile', { fg = colors.accent })
hi('NvimTreeImageFile', { fg = colors.purple_soft })

hi('NvimTreeGitDirty', { fg = colors.git_change })
hi('NvimTreeGitStaged', { fg = colors.git_add })
hi('NvimTreeGitMerge', { fg = colors.warning })
hi('NvimTreeGitRenamed', { fg = colors.git_change })
hi('NvimTreeGitNew', { fg = colors.git_add })
hi('NvimTreeGitDeleted', { fg = colors.git_delete })

hi('NvimTreeIndentMarker', { fg = colors.border })

hi('NvimTreeWindowPicker', { fg = colors.bg_primary, bg = colors.accent, style = 'bold' })

-- =============================================================================
-- Plugin Support: Neo-tree
-- =============================================================================
hi('NeoTreeNormal', { fg = colors.fg_primary, bg = colors.bg_secondary })
hi('NeoTreeNormalNC', { fg = colors.fg_primary, bg = colors.bg_secondary })
hi('NeoTreeDirectoryIcon', { fg = colors.accent })
hi('NeoTreeDirectoryName', { fg = colors.fg_primary })
hi('NeoTreeRootName', { fg = colors.accent, style = 'bold' })
hi('NeoTreeFileName', { fg = colors.fg_primary })
hi('NeoTreeFileIcon', { fg = colors.fg_primary })
hi('NeoTreeFileNameOpened', { fg = colors.accent })
hi('NeoTreeIndentMarker', { fg = colors.border })
hi('NeoTreeGitAdded', { fg = colors.git_add })
hi('NeoTreeGitConflict', { fg = colors.warning })
hi('NeoTreeGitDeleted', { fg = colors.git_delete })
hi('NeoTreeGitIgnored', { fg = colors.fg_muted })
hi('NeoTreeGitModified', { fg = colors.git_change })
hi('NeoTreeGitUnstaged', { fg = colors.git_change })
hi('NeoTreeGitUntracked', { fg = colors.git_add })
hi('NeoTreeGitStaged', { fg = colors.git_add })

-- =============================================================================
-- Plugin Support: Which-key
-- =============================================================================
hi('WhichKey', { fg = colors.accent })
hi('WhichKeyGroup', { fg = colors.keyword })
hi('WhichKeyDesc', { fg = colors.fg_primary })
hi('WhichKeySeparator', { fg = colors.fg_muted })
hi('WhichKeyFloat', { bg = colors.bg_secondary })
hi('WhichKeyBorder', { fg = colors.border, bg = colors.bg_secondary })

-- =============================================================================
-- Plugin Support: Indent Blankline
-- =============================================================================
hi('IblIndent', { fg = colors.border })
hi('IblScope', { fg = colors.accent })

-- =============================================================================
-- Plugin Support: nvim-cmp
-- =============================================================================
hi('CmpItemAbbrDeprecated', { fg = colors.fg_muted, style = 'strikethrough' })
hi('CmpItemAbbrMatch', { fg = colors.accent, style = 'bold' })
hi('CmpItemAbbrMatchFuzzy', { fg = colors.accent })
hi('CmpItemKindVariable', { fg = colors.fg_primary })
hi('CmpItemKindInterface', { fg = colors.type })
hi('CmpItemKindText', { fg = colors.fg_primary })
hi('CmpItemKindFunction', { fg = colors.func })
hi('CmpItemKindMethod', { fg = colors.func })
hi('CmpItemKindKeyword', { fg = colors.keyword })
hi('CmpItemKindProperty', { fg = colors.fg_primary })
hi('CmpItemKindUnit', { fg = colors.number })
hi('CmpItemKindConstant', { fg = colors.constant })

-- =============================================================================
-- Markdown Highlighting
-- =============================================================================
hi('markdownH1', { fg = colors.keyword, style = 'bold' })
hi('markdownH2', { fg = colors.keyword })
hi('markdownH3', { fg = colors.type })
hi('markdownH4', { fg = colors.fg_primary })
hi('markdownH5', { fg = colors.fg_secondary })
hi('markdownH6', { fg = colors.fg_muted })

hi('markdownHeadingDelimiter', { fg = colors.operator })

hi('markdownBold', { fg = colors.fg_primary, style = 'bold' })
hi('markdownItalic', { fg = colors.fg_secondary, style = 'italic' })
hi('markdownBoldItalic', { fg = colors.fg_primary, style = 'bold,italic' })

hi('markdownBlockquote', { fg = colors.fg_secondary, style = 'italic' })

hi('markdownCode', { fg = colors.accent })
hi('markdownCodeBlock', { fg = colors.accent })
hi('markdownCodeDelimiter', { fg = colors.accent })

hi('markdownListMarker', { fg = colors.operator })
hi('markdownOrderedListMarker', { fg = colors.operator })

hi('markdownRule', { fg = colors.border })

hi('markdownLinkText', { fg = colors.accent })
hi('markdownUrl', { fg = colors.fg_muted, style = 'italic' })
hi('markdownLinkDelimiter', { fg = colors.operator })

-- =============================================================================
-- Terminal Colors
-- =============================================================================
vim.g.terminal_color_0 = colors.bg_primary
vim.g.terminal_color_1 = colors.error
vim.g.terminal_color_2 = colors.success
vim.g.terminal_color_3 = colors.warning
vim.g.terminal_color_4 = colors.info
vim.g.terminal_color_5 = colors.accent
vim.g.terminal_color_6 = colors.func
vim.g.terminal_color_7 = colors.fg_primary
vim.g.terminal_color_8 = colors.fg_muted
vim.g.terminal_color_9 = colors.error
vim.g.terminal_color_10 = colors.success
vim.g.terminal_color_11 = colors.warning
vim.g.terminal_color_12 = colors.info
vim.g.terminal_color_13 = colors.accent
vim.g.terminal_color_14 = colors.func
vim.g.terminal_color_15 = colors.fg_primary
