-- Make sure nvim-web-devicons is installed
require('nvim-web-devicons').setup {}

require('nvim-tree').setup({
  sort_by = "case_sensitive",
  view = {
    width = 35,
    side = "left",
  },
  renderer = {
    group_empty = true,
    highlight_git = true,
    indent_markers = { enable = true },
    icons = {
      show = {
        file = true,
        folder = true,
        folder_arrow = true,
        git = true,
      },
    },
  },
  filters = {
    dotfiles = false,
  },

  actions = {
    open_file = {
      quit_on_open = true, 
      resize_window = true,
    },
  },
})

vim.api.nvim_create_user_command('Ex', 'NvimTreeToggle', {})
