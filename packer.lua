-- This file can be loaded by calling `lua require('plugins')` from your init.vim

-- Only required if you have packer configured as `opt`
vim.cmd [[packadd packer.nvim]]

return require('packer').startup(function(use)
    -- Packer can manage itself
    use 'wbthomason/packer.nvim'
    --file tree 
    use {
        'nvim-tree/nvim-tree.lua',
        requires = { 'nvim-tree/nvim-web-devicons' },
    }
    --bottom bar
    use({
        'glepnir/galaxyline.nvim',
        branch = 'main',
        config = function()
            require('packages.bar')
        end,
        requires = { 'nvim-tree/nvim-web-devicons', opt = true },
    })
    --git stuff 
    use 'lewis6991/gitsigns.nvim'
    --fuzzy finder
    use {
        'nvim-telescope/telescope.nvim', tag = '0.1.8',
        requires = { {'nvim-lua/plenary.nvim'} }
    }
    use 'preservim/tagbar'
    --purty
    use {
        'nvim-treesitter/nvim-treesitter',
        run = ':TSUpdate',
    }
    --file markers
    use {'theprimeagen/harpoon'}
    --lsp
    use {
          'VonHeikemen/lsp-zero.nvim',
          branch = 'v1.x',
          requires = {
              -- LSP Support
              {'neovim/nvim-lspconfig'},
              {'williamboman/mason.nvim'},
              {'williamboman/mason-lspconfig.nvim'},

              -- Autocompletion
              {'hrsh7th/nvim-cmp'},
              {'hrsh7th/cmp-buffer'},
              {'hrsh7th/cmp-path'},
              {'saadparwaiz1/cmp_luasnip'},
              {'hrsh7th/cmp-nvim-lsp'},
              {'hrsh7th/cmp-nvim-lua'},

              -- Snippets
              {'L3MON4D3/LuaSnip'},
              {'rafamadriz/friendly-snippets'},
          }
      }
      --colors
      use { "ellisonleao/gruvbox.nvim" }
      use 'marko-cerovac/material.nvim'

end)
