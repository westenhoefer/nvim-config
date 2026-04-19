-- This file can be loaded by calling `lua require('plugins')` from your init.vim

-- Only required if you have packer configured as `opt`
vim.cmd [[packadd packer.nvim]]

return require('packer').startup(function(use)
    -- Packer can manage itself
    use 'wbthomason/packer.nvim'

    -- Customization
    use 'shaunsingh/nord.nvim'

    -- Fuzzy-finder for fast navigation
    use 'nvim-lua/plenary.nvim'
    use {
        'nvim-telescope/telescope.nvim', version = '*',
        dependencies = {
            'nvim-lua/plenary.nvim',
            -- optional but recommended
            { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
        }
    }

    -- Syntax Highlighting
    use {
        'nvim-treesitter/nvim-treesitteR',
        build = ':TSUpdate'
    }

    -- Language Server
    use({
        'williamboman/mason.nvim',
        'williamboman/mason-lspconfig.nvim',
        'neovim/nvim-lspconfig',
    })

    -- Autocompletion Support
    use('hrsh7th/nvim-cmp')
    use('hrsh7th/cmp-nvim-lsp')
    use('hrsh7th/cmp-buffer')
    use('hrsh7th/cmp-path')
    use('hrsh7th/cmp-cmdline')
    
    -- Snippets
    use('L3MON4D3/LuaSnip')

    -- Integration with tmux
    use('christoomey/vim-tmux-navigator')

    -- File-management (Tree)
    use {
        'nvim-tree/nvim-tree.lua',
        requires = {
            'nvim-tree/nvim-web-devicons',
        }
    }
end)
