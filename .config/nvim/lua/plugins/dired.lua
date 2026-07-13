return {
  "X3eRo0/dired.nvim",
  dependencies = {
    { "MunifTanjim/nui.nvim" },
  },
  config = function()
    require("dired").setup({
      path_separator = "/",
      show_banner = false,
      show_icons = true,
      show_hidden = true,
      show_dot_dirs = true,
      show_colors = true,

      keybinds = {
        dired_up = "h",
        -- dired_enter = "l", -- enter file/directory
        dired_enter = "l",

        -- keep the defaults you still want
        dired_quit = "q",
        dired_toggle_hidden = ".",
        dired_rename = "r",
        dired_create = "a",
        dired_delete = "d",
        dired_copy = "c",
        dired_move = "x",
        dired_paste = "p",
        dired_mark = "m",
      },
    })

    vim.keymap.set("n", "<leader>ow", "<cmd>Dired<CR>", { desc = "dired cwd" })
    vim.keymap.set("n", "<leader>oo", "<cmd>Dired %:p:h<CR>", { desc = "Dired: current directory" })
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "dired",
      callback = function(args)
        local opts = { buffer = args.buf, remap = true }

        vim.keymap.set("n", "<CR>", "<Plug>(dired_enter)", opts)
      end,
    })
  end,
}
