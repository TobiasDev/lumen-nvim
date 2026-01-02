-- lua/lualine/themes/lumen.lua
local colors = {
  bg      = '#252E25',
  bg_alt  = '#37483A',
  fg      = '#EAE6D5',
  accent  = '#E7B77A',
  green   = '#A3C9A9',
  red     = '#F1735D',
  yellow  = '#ECD2A5',
  cyan    = '#A2D1CC',
  muted   = '#8A9A88',
}

return {
  normal = {
    a = { fg = colors.bg, bg = colors.accent, gui = 'bold' },
    b = { fg = colors.fg, bg = colors.bg_alt },
    c = { fg = colors.fg, bg = colors.bg },
  },
  insert = {
    a = { fg = colors.bg, bg = colors.green, gui = 'bold' },
  },
  visual = {
    a = { fg = colors.bg, bg = colors.cyan, gui = 'bold' },
  },
  replace = {
    a = { fg = colors.bg, bg = colors.red, gui = 'bold' },
  },
  inactive = {
    a = { fg = colors.muted, bg = colors.bg, gui = 'bold' },
    b = { fg = colors.muted, bg = colors.bg },
    c = { fg = colors.muted, bg = colors.bg },
  },
}
