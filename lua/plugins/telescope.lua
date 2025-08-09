local telescope = require("telescope")
local telescopeConfig = require("telescope.config")

-- Clone the default Telescope configuration
local vimgrep_arguments = { unpack(telescopeConfig.values.vimgrep_arguments) }

-- I want to search in hidden/dot files.
table.insert(vimgrep_arguments, "--hidden")
-- I don't want to search in the `.git` directory.
table.insert(vimgrep_arguments, "--glob")
table.insert(vimgrep_arguments, "!**/.git/*")


telescope.setup({
    defaults = {
	hidden = true,
        file_ignore_patterns = {
	    "poetry.lock",
	    "%.lock",
	    "node_modules"
        },
	vimgrep_arguments = vimgrep_arguments,
    },
    pickers = {
	find_files = {
	      -- `hidden = true` will still show the inside of `.git/` as it's not `.gitignore`d.
	     find_command = { "rg", "--files", "--hidden", "--glob", "!**/.git/*" },
          },
     },
})


vim.cmd([[
  augroup TelescopePreviewWrap
    autocmd!
    autocmd User TelescopePreviewerLoaded setlocal wrap
  augroup END
]])

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
-- vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })


-- 1) Regex search (live_grep) - same as before:
vim.keymap.set('n', '<leader>fG', builtin.live_grep, { desc = 'Telescope live grep (regex)' })

-- 2) Literal search (live_grep) - uses ripgrep’s --fixed-strings (-F)
vim.keymap.set('n', '<leader>fg', function()
  builtin.live_grep({
    additional_args = function(_)
      return { "--fixed-strings" }  -- or "-F"
    end,
  })
end, { desc = 'Telescope live grep (literal)' })


vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })

vim.keymap.set("n", "<leader><leader>", builtin.lsp_references)  -- show all references of a symbol under cursor
vim.keymap.set("n", "<leader>si", builtin.lsp_incoming_calls) -- find [i]ncoming calls for a symbor under cursor
vim.keymap.set("n", "<leader>so", builtin.lsp_outgoing_calls) -- find [o]utgoing calls for a symbol under cursor
vim.keymap.set("n", "<leader>sa", builtin.lsp_dynamic_workspace_symbols) -- find among [a]ll [s]ymbols in the workspace
vim.keymap.set("n", "<leader>s/", builtin.lsp_document_symbols) -- find among [s]ymbols in current buffer

vim.keymap.set("n", "<leader>gf", require("telescope.builtin").git_bcommits, { desc = "Browse Git File Commits" })
