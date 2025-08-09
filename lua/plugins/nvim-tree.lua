require("nvim-tree").setup({
  sort = {
    sorter = "case_sensitive",
  },
  view = {
    width = 40,
    relativenumber = true,
  },
  renderer = {
    group_empty = true,
  },
  filters = {
    dotfiles = true,
  },
  git = {
    enable = true,         -- show git icons
    ignore = false,
  },
})

vim.keymap.set('n', '<leader>n', ':NvimTreeToggle<CR>', { silent = true, noremap = true, desc = "Toggle NvimTree" })
vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeFindFile<CR>")
