--telescope
require('telescope').setup{
  pickers = {
    find_files = {
      theme = "cursor", --can do ivy, cursor, or dropdown
    },

    live_grep = {
      theme = "ivy", --can do ivy, cursor, or dropdown
    }
  }
}
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>fs', builtin.find_files, {})
vim.keymap.set('n', '<leader>ff', builtin.git_files, {})
vim.keymap.set('n', '<C-f>', builtin.find_files, {})
vim.keymap.set('n', '<C-g>', builtin.live_grep, {})

