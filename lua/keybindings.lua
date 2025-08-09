-- Keybinding utility functions
function vnoremap(from, to)
  vim.keymap.set("v", from, to)
end

function nnoremap(from, to)
  vim.keymap.set("n", from, to)
end

function inoremap(from, to)
  vim.keymap.set("i", from, to)
end

function vn_noremap(from, to)
  vnoremap(from, to)
  nnoremap(from, to)
end

-- A-la Emacs mode
-- inoremap("<C-A>", "<Home>")
-- inoremap("<C-E>", "<End>")
-- inoremap("<C-F>", "<Right>")
-- inoremap("<C-B>", "<Left>")

-- Set leader key
vim.g.mapleader = " "

-- Clipboard keybindings
vn_noremap("<leader>y", "\"+y")
vn_noremap("<leader>p", "\"+p")
vn_noremap("<leader>P", "\"+P")

-- Go to next/previous tab
vim.keymap.set('n', '<leader>tn', ':tabnext<CR>', { silent = true })
vim.keymap.set('n', '<leader>tp', ':tabprevious<CR>', { silent = true })

-- Create a new tab
vim.keymap.set('n', '<leader>tc', ':tabnew<CR>', { silent = true })

-- Close current tab
vim.keymap.set('n', '<leader>tq', ':tabclose<CR>', { silent = true })


vim.keymap.set('n', '<leader>rh', ':noh<CR>', { silent = true })

