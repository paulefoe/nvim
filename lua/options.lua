local o = vim.opt

-- General settings
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.opt.termguicolors = true
o.relativenumber = true


vim.api.nvim_create_autocmd("FileType", {
  pattern = "go",
  callback = function()
    vim.opt_local.expandtab = false   -- use actual tab characters, not spaces
    vim.opt_local.tabstop =  4          -- display tabs as 8 columns (default)
    vim.opt_local.shiftwidth = 4        -- indent by one tab (8 columns)
    vim.opt_local.softtabstop = 4       -- editing feels like an 8-column tab
  end,
})
