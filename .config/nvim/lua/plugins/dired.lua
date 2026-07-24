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
      -- override_cwd = true, -- 👈 stop dired from changing your tab's cwd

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

    vim.keymap.set("n", "<leader>oo", function()
      local saved_cwd = vim.fn.getcwd()
      local dir = vim.fn.expand("%:p:h")
      vim.cmd("Dired " .. vim.fn.fnameescape(dir))
      -- restore right away (dired's cwd override usually happens synchronously)
      vim.cmd("tcd " .. vim.fn.fnameescape(saved_cwd))
      -- fallback in case dired sets cwd on a deferred/async callback
      vim.schedule(function()
        vim.cmd("tcd " .. vim.fn.fnameescape(saved_cwd))
      end)
    end, { desc = "Dired: current file's directory (keep cwd)" })

    vim.api.nvim_create_autocmd("FileType", {
      pattern = "dired",
      callback = function(args)
        local opts = { buffer = args.buf, remap = true }
        vim.keymap.set("n", "<CR>", "<Plug>(dired_enter)", opts)
      end,
    })
  end,
}
