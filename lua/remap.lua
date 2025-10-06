vim.opt.nu = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true 
vim.opt.hlsearch = false
vim.opt.incsearch = true
vim.cmd("silent! :ctags")
vim.opt.scrolloff = 8 

--leader
vim.g.mapleader = " "

--return to file tree
vim.keymap.set("n", "<C-p>", vim.cmd.Ex)

--sets all of the markers to presist across files
for c = string.byte('a'), string.byte('z') do
  local lower = string.char(c)
  local upper = string.char(c):upper()
  vim.keymap.set('n', 'm' .. lower, 'm' .. upper, { noremap = true })
  vim.keymap.set('n', "'" .. lower, "'" .. upper, { noremap = true })
  vim.keymap.set('n', "`" .. lower, "`" .. upper, { noremap = true })
end

--scroll up and down easier
vim.keymap.set('n', '<C-m>', '<C-u>', { noremap = true })
vim.keymap.set('n', '<C-n>', '<C-d>', { noremap = true })

--opens terminal at same file point -> dont use too much 
vim.keymap.set('n', '<leader>tw', function()
  local dir = vim.fn.expand("%:p:h")
  local cmd = string.format(
    "alacritty --working-directory='%s' -e sh -c 'vim .'", dir
  )
  vim.fn.jobstart(cmd, { detach = true })
end, { desc = "Open terminal and run vim in file's directory" })
