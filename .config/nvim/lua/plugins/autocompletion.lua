return {
  {
    "saghen/blink.cmp",
    event = { "InsertEnter" },
    dependencies = {
      "rafamadriz/friendly-snippets",
      "saghen/blink.compat",
      "L3MON4D3/LuaSnip",
      "saghen/blink.lib",
    },

    -- use a release tag to download pre-built binaries
    version = "2.*",

    build = function()
      -- build the fuzzy matcher, optionally add a timeout to `pwait(timeout_ms)`
      -- you can use `gb` in `:Lazy` to rebuild the plugin as needed
      require("blink.cmp").build():pwait()
    end,

    ---@module 'blink.cmp'
    ---@type blink.cmp.Config
    opts = {
      snippets = {
        preset = "luasnip",
      },
      -- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
      -- 'super-tab' for mappings similar to vscode (tab to accept)
      -- 'enter' for enter to accept
      -- 'none' for no mappings
      --
      -- All presets have the following mappings:
      -- C-space: Open menu or open docs if already open
      -- C-n/C-p or Up/Down: Select next/previous item
      -- C-e: Hide menu
      -- C-k: Toggle signature help (if signature.enabled = true)
      --
      -- See :h blink-cmp-config-keymap for defining your own keymap
      keymap = {
        preset = "default",
        -- Snippet navigation
        ["<C-l>"] = { "snippet_forward", "fallback" },
        ["<C-i>"] = { "snippet_backward", "fallback" },
        -- Documentation
        ["<C-e>"] = { "show_documentation", "hide_documentation", "fallback" }, -- Toggle docs
        ["<CR>"] = { "accept", "fallback" },
        ["<C-f>"] = { "scroll_documentation_down", "fallback" },
        ["<C-b>"] = { "scroll_documentation_up", "fallback" },
      },

      appearance = {
        -- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
        -- Adjusts spacing to ensure icons are aligned
        nerd_font_variant = "mono",
      },

      cmdline = {
        enabled = false,
        completion = {
          menu = { auto_show = true },
          list = {
            selection = {
              preselect = false,
              auto_insert = false,
            },
          },
        },
        -- sources should be a table with 'default' only
        -- sources = {
        --   default = { "cmdline", "path" },
        -- },
        keymap = {
          preset = "default",
          ["<CR>"] = { "accept", "fallback" },
        },
      },

      completion = {
        -- preselect = "none",
        documentation = { auto_show = false },
        menu = {
          auto_show = true,
          draw = {
            columns = {
              -- Show label and kind text (not icons)
              { "label", width = { max = 60 } },
              { "kind", width = { max = 15 } },
              -- Remove "kind_icon" to hide icons
            },
          },
        },
        list = {
          selection = {
            auto_insert = false,
          },
        },
      },

      -- Default list of enabled providers defined so that you can extend it
      -- elsewhere in your config, without redefining it, due to `opts_extend`
      sources = {
        default = { "lsp", "snippets", "path", "buffer" },
      },

      -- (Default) Rust fuzzy matcher for typo resistance and significantly better performance
      -- You may use a lua implementation instead by using `implementation = "lua"` or fallback to the lua implementation,
      -- when the Rust fuzzy matcher is not available, by using `implementation = "prefer_rust"`
      --
      -- See the fuzzy documentation for more information
      -- fuzzy = { implementation = "prefer_rust_with_warning" },
      fuzzy = { implementation = "rust" },
    },

    opts_extend = { "sources.default" },
  },

  -- {
  --   "rafamadriz/friendly-snippets",
  --   lazy = false,
  -- },
}
