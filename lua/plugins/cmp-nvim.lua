local cmp = require("cmp")
cmp.setup({

snippet = {
  expand = function(args)
    require('luasnip').lsp_expand(args.body) 
  end,
},

-- Bordered floating window
window = {
  completion = cmp.config.window.bordered(),
  documentation = cmp.config.window.bordered(),
},
mapping = cmp.mapping.preset.insert({
  ['<C-u>'] = cmp.mapping.scroll_docs(-4),
  ['<C-d>'] = cmp.mapping.scroll_docs(4),
  ['<C-n>'] = cmp.mapping.select_next_item(),
  ['<C-p>'] = cmp.mapping.select_prev_item(),
  ['<C-Space>'] = cmp.mapping.complete(),
  ['<C-e>'] = cmp.mapping.abort(),
  ['<C-y>'] = cmp.mapping.confirm({ select = true }), 
}),
sources = cmp.config.sources({
  { name = 'nvim_lsp' },
  { name = 'luasnip' }, 
}, {
    { name = 'buffer' },
  })
})

-- To use git you need to install the plugin petertriho/cmp-git and uncomment lines below
-- Set configuration for specific filetype.
--[[ cmp.setup.filetype('gitcommit', {
sources = cmp.config.sources({
{ name = 'git' },
}, {
{ name = 'buffer' },
})
})
require("cmp_git").setup() ]]-- 

-- Use buffer source for `/` and `?` (if you enabled `native_menu`, this won't work anymore).
cmp.setup.cmdline({ '/', '?' }, {
mapping = cmp.mapping.preset.cmdline(),
sources = {
  { name = 'buffer' }
}
})

cmp.setup.filetype({ "sql" }, {
sources = {
  { name = "vim-dadbod-completion" },
  { name = "buffer" },
}
})
-- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
-- -- ME: Comment command line autocomplete
cmp.setup.cmdline(':', {
mapping = cmp.mapping.preset.cmdline(),
sources = cmp.config.sources({
  { name = 'path' }
}, {
    { name = 'cmdline' }
  }),
matching = { disallow_symbol_nonprefix_matching = false }
})

-- Set up lspconfig.
local capabilities = require('cmp_nvim_lsp').default_capabilities()
-- vim.lsp.enable('ty')
-- vim.lsp.config('ty', {
--   capabilities=capabilities
--   -- cmd = { … },
-- })
-- require('lspconfig')['ty'].setup({
--   capabilities = capabilities,
--   init_options = {
--     settings = {
-- 	python = {
-- 		analysis = {
-- 			autoSearchPaths = true,
-- 			autoImportCompletions = true,
-- 		},
-- 	},
--     }
--   }
-- })
require('lspconfig')['pyright'].setup {
capabilities = capabilities,
settings = {
	python = {
		analysis = {
			autoSearchPaths = true,
			autoImportCompletions = true,
		},
	},
},
}


require'lspconfig'.terraformls.setup{
	capabilities = capabilities
}
vim.api.nvim_create_autocmd({"BufWritePre"}, {
  pattern = {"*.tf", "*.tfvars"},
  callback = function()
    vim.lsp.buf.format()
  end,
})


require'lspconfig'.gopls.setup({
	capabilities = capabilities
})

require'lspconfig'.yamlls.setup{
	capabilities = capabilities
}


require('lspconfig')['ts_ls'].setup {
  capabilities = capabilities,
  settings = {
    typescript = {
      inlayHints = { includeInlayParameterNameHints = "all" },
      suggest = { completeFunctionCalls = true },
    },
    javascript = {
      inlayHints = { includeInlayParameterNameHints = "all" },
      suggest = { completeFunctionCalls = true },
    },
  },
}

-- -- Optional: organize imports + format on save for TS/JS
-- vim.api.nvim_create_autocmd({"BufWritePre"}, {
--   pattern = { "*.ts", "*.tsx", "*.js", "*.jsx" },
--   callback = function()
--     pcall(vim.lsp.buf.code_action, {
--       context = { only = { "source.organizeImports" } },
--       apply = true,
--     })
--     vim.lsp.buf.format()
--   end,
-- })
