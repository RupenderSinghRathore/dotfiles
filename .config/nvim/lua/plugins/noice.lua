return {
  -- {
  --   "folke/noice.nvim",
  --   event = "VeryLazy",
  --   opts = {
  --     -- {
  --     --   filter = {
  --     --     event = "msg_show",
  --     --     any = {
  --     --       { find = "%d+L, %d+B" }, -- Catches the standard Neovim save output
  --     --     },
  --     --   },
  --     --   view = "notify", -- Forces it to be a bubble instead of hiding in the corner
  --     -- },
  --     keys = {
  --       { "<Esc>", "<cmd>Noice dismiss<CR>", mode = "n", desc = "Dismiss noice" },
  --     },
  --     routes = {
  --       {
  --         filter = {
  --           event = "msg_show",
  --           any = {
  --             { find = "yanked" },
  --             { find = "written" }, -- sometimes appears on write
  --             { find = "%d+ lines yanked" },
  --             -- { find = "%d+L, %d+B" }, -- save message
  --             { find = "%d+ lines pasted" },
  --             { find = "%d+ more lines" }, -- THIS is the one you need
  --             { find = "%d+ fewer lines" }, -- THIS is the one you need
  --             { find = "%Mark not set%" }, -- THIS is the one you need
  --
  --             { find = "Query '.-' finished" },
  --             { find = "%[DBUI%]" },
  --             -- { find = "Compilation finished" },
  --           },
  --         },
  --         opts = { skip = true },
  --       },
  --       {
  --         filter = {
  --           event = "notify",
  --           any = {
  --             { find = "Compilation finished" },
  --             { find = "^Restored session:" },
  --             { find = "No information available" },
  --           },
  --         },
  --         opts = { skip = true },
  --       },
  --       {
  --         filter = {
  --           event = "lsp",
  --           kind = "progress",
  --           find = "pyright",
  --         },
  --         opts = { skip = true },
  --       },
  --
  --       -- Silence low-priority notify notifications
  --       -- {
  --       --   filter = {
  --       --     event = "msg_show",
  --       --     kind = { "", "echo", "echomsg" },
  --       --   },
  --       --   opts = { skip = true },
  --       -- },
  --       --   {
  --       --     view = "popup",
  --       --     filter = {
  --       --       event = "msg_show",
  --       --       any = {
  --       --         { find = "^:!" }, -- Catches standard external commands
  --       --         { find = "^!!" }, -- Catches line-filtered external commands
  --       --       },
  --       --     },
  --       --   },
  --     },
  --     lsp = {
  --       -- override markdown rendering so that **cmp** and other plugins use **Treesitter**
  --       override = {
  --         ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
  --         ["vim.lsp.util.stylize_markdown"] = true,
  --         ["cmp.entry.get_documentation"] = true, -- requires hrsh7th/nvim-cmp
  --       },
  --     },
  --     -- you can enable a preset for easier configuration
  --     presets = {
  --       bottom_search = false, -- use a classic bottom cmdline for search
  --       command_palette = false, -- position the cmdline and popupmenu together
  --       long_message_to_split = true, -- long messages will be sent to a split
  --       inc_rename = false, -- enables an input dialog for inc-rename.nvim
  --       lsp_doc_border = true, -- add a border to hover docs and signature help
  --     },
  --     views = {
  --       hover = {
  --         size = {
  --           max_height = 10,
  --           max_width = 80,
  --         },
  --       },
  --       signature = {
  --         size = {
  --           max_height = 10,
  --           max_width = 80,
  --         },
  --       },
  --     },
  --   },
  --   dependencies = {
  --     -- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
  --     "MunifTanjim/nui.nvim",
  --     -- OPTIONAL:
  --     --   `nvim-notify` is only needed, if you want to use the notification view.
  --     --   If not available, we use `mini` as the fallback
  --     {
  --       "rcarriga/nvim-notify",
  --       opts = {
  --         background_colour = "#000000",
  --       },
  --     },
  --   },
  -- },
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = { "MunifTanjim/nui.nvim" },
    opts = {
      cmdline = {
        view = "cmdline_popup",
      },
      -- keys = {
      --   { "<Esc>", "<cmd>Noice dismiss<CR>", mode = "n", desc = "Dismiss noice" },
      -- },
      lsp = {
        hover = { enabled = true },
        signature = { enabled = false },
        progress = { enabled = false },
        message = { enabled = false },
        -- prevents noice from overriding LSP handlers at all
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = false,
          ["vim.lsp.util.stylize_markdown"] = false,
          ["cmp.entry.get_documentation"] = false,
        },
      },
      messages = {
        enabled = false, -- let native :messages / echo behave normally
      },
      notify = {
        enabled = false, -- let vim.notify fall back to default (or your own notify plugin)
      },
      popupmenu = {
        enabled = false, -- if you don't want it touching the completion menu either
      },

      presets = {
        long_message_to_split = true, -- long messages will be sent to a split
        -- inc_rename = false, -- enables an input dialog for inc-rename.nvim
        lsp_doc_border = true, -- add a border to hover docs and signature help
      },
      -- views = {
      --   hover = {
      --     size = {
      --       max_height = 10,
      --       max_width = 80,
      --     },
      --   },
      --   signature = {
      --     size = {
      --       max_height = 10,
      --       max_width = 80,
      --     },
      --   },
      -- },
    },

    config = function(_, opts)
      vim.o.cmdheight = 0
      vim.o.laststatus = 3

      require("noice").setup(opts)
    end,
  },
}
