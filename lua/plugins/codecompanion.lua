require("codecompanion").setup({
  display = {
    action_palette = {
      provider = "telescope",
    },
    chat = {
      window = {
        position = "right",
        width = 0.4,
      },
    },
  },
  strategies = {
    chat = {
      adapter = "anthropic",
    },
    inline = {
      adapter = "anthropic",
    },
    cmd = {
      adapter = "anthropic",
    },
  },
  adapters = {
    anthropic = function()
      return require("codecompanion.adapters").extend("anthropic", {
        env = {
          api_key = os.getenv("ANTHROPIC_API_KEY"),
        },
	schema = {
	  model = {
	    default = "claude-3-7-sonnet-latest"
          }
	}
      })
    end,
  },
})


vim.keymap.set("n", "<leader>ca", "<cmd>CodeCompanionActions<cr>", { noremap = true, silent = true })
vim.keymap.set("v", "<leader>ca", "<cmd>CodeCompanionActions<cr>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>cc", "<cmd>CodeCompanionChat Toggle<cr>", { noremap = true, silent = true })
vim.keymap.set("v", "<leader>cc", "<cmd>CodeCompanionChat Toggle<cr>", { noremap = true, silent = true })
vim.keymap.set("v", "<leader>cp", "<cmd>CodeCompanionChat Add<cr>", { noremap = true, silent = true })

-- Command-line abbreviation: typing :cc expands to :CodeCompanion
vim.cmd([[cab cc CodeCompanion]])


