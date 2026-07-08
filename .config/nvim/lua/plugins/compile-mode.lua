return {
  -- "ej-shafran/compile-mode.nvim",
  -- version = "^5.0.0",
  dir = "~/lunaar/projects/study/compile-mode.nvim",
  -- you can just use the latest version:
  -- branch = "latest",
  -- or the most up-to-date updates:
  -- branch = "nightly",
  dependencies = {
    "nvim-lua/plenary.nvim",
    -- if you want to enable coloring of ANSI escape codes in
    -- compilation output, add:
    -- { "m00qek/baleia.nvim", tag = "v1.3.0" },
  },
  config = function()
    -- -@type CompileModeOpts
    vim.g.compile_mode = {
      -- if you use something like `nvim-cmp` or `blink.cmp` for completion,
      -- set this to fix tab completion in command mode:
      input_word_completion = true,
      recompile_no_fail = true,
      max_lines = 1000,
      -- use_pseudo_terminal = true,

      -- to add ANSI escape code support, add:
      -- baleia_setup = true,

      -- to make `:Compile` replace special characters (e.g. `%`) in
      -- the command (and behave more like `:!`), add:
      bang_expansion = true,
      focus_compilation_buffer = true,

      default_command = {
        lua = "lua %",
        rust = "cargo run",
        go = "go run",
        python = "python %",
        javascript = "node %",
        -- c = "clang -fsanitize=address -g -Iinclude -Wall % -o run && ./run",
        c = "gcc -g -Wall -Wextra -Wpedantic -fsanitize=address,undefined -fno-omit-frame-pointer main.c -o run && ./run",
        cpp = "g++ -std=c++23 -g -Wall -Wextra -Wpedantic -fsanitize=address,undefined -fno-omit-frame-pointer src/*.cpp -o run && ./run",
        java = "javac % && java %:t:r",
      },
    }
  end,
}
