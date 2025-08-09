require('options')

-- Plugin manager setup
local Plug = vim.fn['plug#']
vim.call('plug#begin')

-- Add plugins
Plug('neovim/nvim-lspconfig')
Plug('nvim-lua/plenary.nvim')
Plug('nvim-tree/nvim-tree.lua')
Plug('nvim-telescope/telescope-fzf-native.nvim', { ['do'] = 'cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release' })
Plug('nvim-tree/nvim-web-devicons')
Plug('nvim-telescope/telescope.nvim', { ['tag'] = '0.1.8' })
Plug('ellisonleao/gruvbox.nvim')
Plug('catppuccin/nvim', { ['as'] = 'catpucin' })
Plug('lewis6991/gitsigns.nvim')
Plug('hrsh7th/cmp-nvim-lsp')
Plug('hrsh7th/cmp-buffer')
Plug('hrsh7th/cmp-path')
Plug('hrsh7th/cmp-cmdline')
Plug('hrsh7th/nvim-cmp')

Plug('L3MON4D3/LuaSnip')
Plug('saadparwaiz1/cmp_luasnip')

Plug('olimorris/codecompanion.nvim')
Plug('tpope/vim-fugitive')

Plug('stevearc/dressing.nvim')
Plug('MunifTanjim/nui.nvim')
Plug('MeanderingProgrammer/render-markdown.nvim')
Plug('yetone/avante.nvim', { ['branch'] = 'main', [ 'do' ] = 'make' })

vim.call('plug#end')



-- Load plugin configurations
require('keybindings')
require('plugins.lspconfig')
require('plugins.telescope')
require('plugins.colorscheme')
require('plugins.nvim-tree')
require('plugins.gitsigns')
require('plugins.cmp-nvim')
require('plugins.codecompanion')
require('plugins.vim-fugitive')
-- require('plugins.avante')
