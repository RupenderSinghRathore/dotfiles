return {
  --   {
  --   "iamcco/markdown-preview.nvim",
  --   cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
  --   build = "cd app && yarn install",
  --   init = function()
  --     vim.g.mkdp_filetypes = { "markdown" }
  --     vim.g.mkdp_browser = "/usr/bin/zen --new-window"
  --   end,
  --   ft = { "markdown" },
  -- },
  -- {
  --   "iamcco/markdown-preview.nvim",
  --   cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
  --   ft = { "markdown" },
  --   build = function()
  --     vim.fn["mkdp#util#install"]()
  --   end,
  -- },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    -- ft = "markdown",
    Cmd = "RenderMarkdown",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.nvim" }, -- if you use the mini.nvim suite
    -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.icons' }, -- if you use standalone mini plugins
    -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {
      enabled = false,
      file_types = { "markdown", "python" },
      render_modes = { "n", "i", "v", "V", "c" }, -- Enable in all common modes
      completions = {
        lsp = { enabled = true },
      },
      anti_conceal = {
        enabled = false,
      },
      latex = {
        enabled = true,
        converter = { "latex2text", "utftex" }, -- Try 'latex2text' first (Python-based, often better for fractions/complex expr)
        -- Other options: position = 'center', top_pad = 0, etc.
      },
      code = {
        enabled = true,
        sign = false,
        width = "block",
        right_pad = 1,
      },
    },
    keys = {
      { "<leader>mt", "<cmd>RenderMarkdown toggle<CR>" },
    },
  },
  -- {
  --   "toppair/peek.nvim",
  --   event = { "VeryLazy" },
  --   build = "deno task build:fast",
  --   config = function()
  --     require("peek").setup()
  --     vim.api.nvim_create_user_command("PeekOpen", require("peek").open, {})
  --     vim.api.nvim_create_user_command("PeekClose", require("peek").close, {})
  --   end,
  -- },
  {
    "brianhuster/live-preview.nvim",
    ft = "markdown",
    dependencies = {
      -- You can choose one of the following pickers
      "nvim-telescope/telescope.nvim",
      -- "ibhagwan/fzf-lua",
      -- "echasnovski/mini.pick",
      -- "folke/snacks.nvim",
    },
  },
  {
    "jbyuki/nabla.nvim",
    -- NOTE: Install tree-sitter-cli from Mason
    dependencies = {
      "nvim-neo-tree/neo-tree.nvim",
      "williamboman/mason.nvim",
    },
    lazy = true,

    config = function()
      -- require("nvim-treesitter.configs").setup({
      --   ensure_installed = { "latex" },
      --   auto_install = true,
      --   sync_install = false,
      -- })
      local parsers = { "latex", "markdown", "markdown_inline" }
      local ok, configs = pcall(require, "nvim-treesitter.configs")
      if ok then
        -- old `master` branch
        configs.setup({ ensure_installed = parsers, auto_install = true })
      else
        -- new `main` branch
        require("nvim-treesitter").install(parsers)
      end
    end,

    keys = function()
      return {
        {
          "<leader>p",
          ':lua require("nabla").popup()<cr>',
          desc = "NablaPopUp",
        },
        -- {
        --   "<leader>mm",
        --   function()
        --     require("nabla").toggle_virt({ autogen = true })
        --   end,
        --   desc = "Nabla inline toggle",
        -- },
      }
    end,
  },
}
