local gl = require('galaxyline')
local condition = require('galaxyline.condition')
local gls = gl.section
local colors = require('galaxyline.theme').default

-- Custom colors
colors.bg = '#1e1e2e'
colors.fg = '#cdd6f4'
colors.green = '#a6e3a1'
colors.blue = '#89b4fa'
colors.magenta = '#cba6f7'
colors.orange = '#fab387'
colors.red = '#f38ba8'
colors.grey = '#6c7086'

gl.short_line_list = {'NvimTree', 'packer', 'toggleterm', 'help'}

------------------------------------------------------------
-- LEFT SECTION
------------------------------------------------------------
-- Mode
gls.left[1] = {
  ViMode = {
    provider = function()
      local mode_color = {
        n = colors.blue, i = colors.green, v = colors.magenta, [''] = colors.magenta,
        V = colors.magenta, c = colors.orange, R = colors.red, t = colors.red,
      }
      vim.api.nvim_command('hi GalaxyViMode guifg=' .. (mode_color[vim.fn.mode()] or colors.blue))
      local mode_alias = { n='NORMAL', i='INSERT', v='VISUAL', V='V-LINE', ['']='V-BLOCK', c='COMMAND', R='REPLACE', t='TERMINAL' }
      return '  ' .. (mode_alias[vim.fn.mode()] or vim.fn.mode()) .. ' '
    end,
    highlight = { colors.bg, colors.bg, 'bold' },
  },
}

-- File icon
gls.left[2] = {
  FileIcon = {
    provider = 'FileIcon',
    condition = condition.buffer_not_empty,
    highlight = function()
      local icon_color = require('nvim-web-devicons').get_icon_color(vim.fn.expand('%:t'), vim.fn.expand('%:e'))
      return { icon_color, colors.bg }
    end,
  },
}

-- File name
gls.left[3] = {
  FileName = {
    provider = 'FileName',
    condition = condition.buffer_not_empty,
    highlight = { colors.fg, colors.bg, 'bold' },
  },
}

-- Git branch
gls.left[4] = {
  GitBranch = {
    provider = 'GitBranch',
    condition = condition.check_git_workspace,
    icon = ' ',
    highlight = { colors.orange, colors.bg, 'bold' },
  },
}

------------------------------------------------------------
-- RIGHT SECTION
------------------------------------------------------------
-- Diagnostics
gls.right[1] = { DiagnosticError = { provider = 'DiagnosticError', icon = ' ', highlight = { colors.red, colors.bg } } }
gls.right[2] = { DiagnosticWarn  = { provider = 'DiagnosticWarn',  icon = ' ', highlight = { colors.orange, colors.bg } } }
gls.right[3] = { DiagnosticHint  = { provider = 'DiagnosticHint',  icon = ' ', highlight = { colors.blue, colors.bg } } }
gls.right[4] = { DiagnosticInfo  = { provider = 'DiagnosticInfo',  icon = ' ', highlight = { colors.green, colors.bg } } }

-- File format (unix, dos)
gls.right[5] = {
  FileFormat = {
    provider = function() return vim.bo.fileformat:upper() .. ' ' end,
    highlight = { colors.grey, colors.bg },
  },
}

-- Line/column info
gls.right[6] = {
  LineInfo = {
    provider = 'LineColumn',
    separator = ' | ',
    separator_highlight = { colors.grey, colors.bg },
    highlight = { colors.fg, colors.bg },
  },
}

-- Percent through file
gls.right[7] = {
  PerCent = {
    provider = 'LinePercent',
    highlight = { colors.blue, colors.bg, 'bold' },
  },
}

------------------------------------------------------------
-- SHORT LINE (for NvimTree, Telescope, etc.)
------------------------------------------------------------
gls.short_line_left[1] = {
  BufferType = {
    provider = 'FileTypeName',
    separator = ' ',
    separator_highlight = { colors.fg, colors.bg },
    highlight = { colors.grey, colors.bg, 'bold' },
  },
}

gls.short_line_right[1] = {
  BufferIcon = { provider = 'BufferIcon', highlight = { colors.grey, colors.bg } },
}

