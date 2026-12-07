return {
  "stevearc/conform.nvim",
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    local conform = require("conform")
    conform.setup({
      formatters = {
        -- ktlint = {
        --     command = "ktlint",
        --     args = { "--format", "$FILENAME" },
        --     stdin = false, -- ktlint typically works with files, not stdin
        -- },
        clang_format = {
          prepend_args = {
            -- "--style={BasedOnStyle: LLVM, IndentWidth: 4, TabWidth: 4, UseTab: Never, ColumnLimit: 100, AlignAfterOpenBracket: BlockIndent, BinPackParameters: false, BinPackArguments: false, Cpp11BracedListStyle: true, AlwaysBreakAfterReturnType: None, PenaltyReturnTypeOnItsOwnLine: 1000, AllowShortIfStatementsOnASingleLine: WithoutElse}",
            "--style={BasedOnStyle: LLVM, IndentWidth: 4, TabWidth: 4, UseTab: Never, ColumnLimit: 100, AlignAfterOpenBracket: Align, BinPackArguments: true, BinPackParameters: true, Cpp11BracedListStyle: true, BreakBeforeBraces: Attach, AlwaysBreakTemplateDeclarations: Yes, AlwaysBreakAfterReturnType: None, PenaltyReturnTypeOnItsOwnLine: 1000, AllowShortIfStatementsOnASingleLine: WithoutElse, AllowShortBlocksOnASingleLine: Empty}",
          },
        },
        shfmt = {
          prepend_args = { "-i", "4" },
        },
        ["markdown-toc"] = {
          condition = function(_, ctx)
            for _, line in ipairs(vim.api.nvim_buf_get_lines(ctx.buf, 0, -1, false)) do
              if line:find("<!%-%- toc %-%->") then
                return true
              end
            end
          end,
        },
        ["markdownlint-cli2"] = {
          condition = function(_, ctx)
            local diag = vim.tbl_filter(function(d)
              return d.source == "markdownlint"
            end, vim.diagnostic.get(ctx.buf))
            return #diag > 0
          end,
        },
      },
      formatters_by_ft = {
        -- go = { "gofmt", "golines", "goimports" },
        go = { "gofumpt", "goimports", "golines" },
        -- go = { "gofumpt", "goimports" },
        rust = { "rustfmt" },
        sql = { "pg_format" },
        c = { "clang_format" },
        sh = { "shfmt" },
        cpp = { "clang_format" },
        zsh = { "shfmt" },
        -- conf = { "shfmt" },
        java = { "astyle" },
        templ = { "templ" },
        kt = { "ktlint" },
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        css = { "prettier" },
        html = { "prettier" },
        htmldjango = { "djlint" },
        -- htmldjango = { "prettier" },
        tmpl = { "prettier" },

        svelte = { "prettier" },
        json = { "prettier" },
        yaml = { "prettier" },
        graphql = { "prettier" },
        liquid = { "prettier" },
        lua = { "stylua" },
        -- kdl = { "kdlfmt" },
        python = { "ruff_format", "ruff_organize_imports" },
        -- markdown = { "prettier", "markdown-toc" },
        markdown = { "prettier" },
        -- ["markdown.mdx"] = { "prettier", "markdownlint", "markdown-toc" },
      },
      -- format_on_save = {
      --   lsp_fallback = true,
      --   async = false,
      --   timeout_ms = 1000,
      -- },
    })
    -- Configure individual formatters
    -- conform.formatters.prettier = {
    --     args = {
    --         "--stdin-filepath",
    --         "$FILENAME",
    --         "--tab-width",
    --         "2",
    --         "--use-tabs",
    --         "false",
    --         "--print-width",
    --         "1000",
    --         "--prose-wrap",
    --         "never",
    --     },
    -- }

    -- conform.formatters.shfmt = {
    --   prepend_args = { "-i", "4" },
    -- }
    vim.keymap.set({ "n", "v" }, "<C-f>", function()
      conform.format({
        lsp_fallback = true,
        async = false,
        timeout_ms = 1000,
      })
      vim.cmd("silent w")
    end, { desc = "Format whole file or range (in visual mode)" })
  end,
}
