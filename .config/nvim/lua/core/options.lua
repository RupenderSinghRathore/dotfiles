vim.wo.number = true -- Make line numbers default (default: false)
vim.o.relativenumber = true -- Set relative numbered lines (default: false)
vim.o.clipboard = "unnamedplus" -- Sync clipboard between OS and Neovim. (default: '')
vim.o.wrap = false -- Display lines as one long line (default: true)
vim.o.linebreak = false -- Companion to wrap, don't split words (default: false)
vim.o.mouse = "" -- Enable mouse mode (default: '')
vim.o.autoindent = true -- Copy indent from current line when starting new one (default: true)
vim.o.ignorecase = true -- Case-insensitive searching UNLESS \C or capital in search (default: false)
vim.o.smartcase = true -- Smart case (default: false)
vim.o.shiftwidth = 4 -- The number of spaces inserted for each indentation (default: 8)
vim.o.tabstop = 4 -- Insert n spaces for a tab (default: 8)
vim.o.softtabstop = 4 -- Number of spaces that a tab counts for while performing editing operations (default: 0)
vim.o.expandtab = true -- Convert tabs to spaces (default: false)
vim.o.scrolloff = 4 -- Minimal number of screen lines to keep above and below the cursor (default: 0)
vim.o.sidescrolloff = 8 -- Minimal number of screen columns either side of cursor if wrap is `false` (default: 0)
vim.o.cursorline = false -- Highlight the current line (default: false)
vim.o.splitbelow = true -- Force all horizontal splits to go below current window (default: false)
vim.o.splitright = true -- Force all vertical splits to go to the right of current window (default: false)
vim.o.hlsearch = false -- Set highlight on search (default: true)
vim.o.showmode = false -- We don't need to see things like -- INSERT -- anymore (default: true)
vim.opt.termguicolors = true -- Set termguicolors to enable highlight groups (default: false)
vim.o.whichwrap = "bs<>[]hl" -- Which "horizontal" keys are allowed to travel to prev/next line (default: 'b,s')
vim.o.numberwidth = 4 -- Set number column width to 2 {default 4} (default: 4)
vim.o.swapfile = false -- Creates a swapfile (default: true)
vim.o.smartindent = true -- Make indenting smarter again (default: false)
-- vim.o.showtabline = 2 -- Always show tabs (default: 1)
vim.o.backspace = "indent,eol,start" -- Allow backspace on (default: 'indent,eol,start')
vim.o.pumheight = 10 -- Pop up menu height (default: 0)
vim.o.conceallevel = 0 -- So that `` is visible in markdown files (default: 1)
vim.wo.signcolumn = "yes" -- Keep signcolumn on by default (default: 'auto')
vim.o.fileencoding = "utf-8" -- The encoding written to a file (default: 'utf-8')
vim.o.cmdheight = 1 -- More space in the Neovim command line for displaying messages (default: 1)
vim.o.breakindent = true -- Enable break indent (default: false)
vim.o.updatetime = 1000 -- Decrease update time (default: 4000)
vim.o.timeoutlen = 1000 -- Time to wait for a mapped sequence to complete (in milliseconds) (default: 1000)
vim.o.backup = false -- Creates a backup file (default: false)
vim.o.writebackup = false -- If a file is being edited by another program (or was written to file while editing with another program), it is not allowed to be edited (default: true)
vim.o.undofile = true -- Save undo history (default: false)
vim.o.completeopt = "menuone,noselect" -- Set completeopt to have a better completion experience (default: 'menu,preview')
vim.opt.shortmess:append("c") -- Don't give |ins-completion-menu| messages (default: does not include 'c')
vim.opt.iskeyword:append("-") -- Hyphenated words recognized by searches (default: does not include '-')
vim.opt.formatoptions:remove({ "c", "r", "o" }) -- Don't insert the current comment leader automatically for auto-wrapping comments using 'textwidth', hitting <Enter> in insert mode, or hitting 'o' or 'O' in normal mode. (default: 'croql')
vim.opt.textwidth = 0
vim.opt.runtimepath:remove("/usr/share/vim/vimfiles") -- Separate Vim plugins from Neovim in case Vim still in use (default: includes this path if Vim is installed)
vim.g.netrw_bufsettings = "noma nomod nu rnu nobl nowrap ro"

-- Tabline setup
--vim.o.showtabline = 0 -- Always hides tabs
-- vim.o.showtabline = 1

vim.o.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"

-- vim.opt.laststatus = 0 -- Hide the statusline by default
vim.o.scroll = 10
vim.o.winborder = "rounded"
-- vim.o.rulerformat = "%-18(%l,%c%)%=%f"
-- vim.o.rulerformat = "%-16(%l%)%=%t"
vim.g.netrw_liststyle = 1
vim.opt.guicursor = "n-v-c-i-r-cr-o-sm:block"
vim.g.db_ui_expand_tables_by_default = 1

-- cursor line highlight
vim.opt.cursorline = true

-- remove yank messages
vim.o.report = 99999

vim.env.MANPAGER = "bat"

-- vim.api.nvim_create_autocmd("BufWritePost", {
--   pattern = "*",
--   callback = function()
--     vim.defer_fn(function()
--       vim.cmd("echo ''")
--     end, 1000)
--   end,
-- })
-- vim.api.nvim_create_autocmd("TextYankPost", {
--   pattern = "*",
--   callback = function()
--     vim.defer_fn(function()
--       vim.cmd("echo ''")
--     end, 1500)
--   end,
-- })
vim.api.nvim_create_autocmd("FileType", {
  pattern = "*",
  callback = function()
    vim.opt_local.formatoptions:remove({ "r", "o" })
  end,
})
-- Create an autocmd for specific filetypes
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "lua", "html", "htmldjango", "css", "javascript", "typescript", "json" }, -- filetypes
  callback = function()
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
    vim.opt_local.softtabstop = 2
    vim.opt_local.textwidth = 0
    vim.opt_local.formatoptions:remove({ "t", "c", "r", "o", "a" })
    vim.opt_local.linebreak = false
  end,
})
-- Add this autocommand to your init.lua
vim.api.nvim_create_autocmd("BufReadPost", {
  pattern = { "*.mp4", "*.mkv", "*.mpv", "*.png", "*.jpg", "*.pdf" }, -- Add other extensions here
  callback = function(ev)
    local cmd = { "xdg-open", ev.file }
    vim.fn.jobstart(cmd, { detach = true })
    vim.api.nvim_buf_delete(ev.buf, { force = true })
  end,
})

if vim.fn.executable("nvr") == 1 then
  vim.env.VISUAL = "nvr -cc split --remote-wait"
  vim.env.EDITOR = "nvr -cc split --remote-wait"
  vim.env.GIT_EDITOR = "nvr -cc split --remote-wait"
end

vim.api.nvim_create_user_command("Pydoc", function(opts)
  vim.cmd("new")

  vim.bo.buftype = "nofile"
  vim.bo.bufhidden = "wipe"
  vim.bo.swapfile = false
  vim.bo.modifiable = true

  vim.cmd("read !python -m pydoc " .. vim.fn.shellescape(opts.args))
  vim.cmd("1delete")

  vim.bo.filetype = "man"
  vim.bo.modified = false
  vim.bo.modifiable = false
end, { nargs = 1 })

vim.api.nvim_create_user_command("Cppman", function(opts)
  -- Create a new scratch buffer
  vim.cmd("new")
  vim.bo.buftype = "nofile"
  vim.bo.bufhidden = "wipe"
  vim.bo.swapfile = false
  vim.bo.modifiable = true

  -- Run cppman and read output into the buffer
  vim.cmd("read !cppman " .. vim.fn.shellescape(opts.args))

  -- Remove the first (empty) line that :read adds
  vim.cmd("1delete")

  -- Set it as a manpage buffer for nice formatting
  vim.bo.filetype = "man"
  vim.bo.modified = false
  vim.bo.modifiable = false
end, { nargs = 1 })

vim.api.nvim_create_user_command("Go", function(opts)
  vim.cmd("new")
  local buf = vim.api.nvim_get_current_buf()

  vim.bo[buf].buftype = "nofile"
  vim.bo[buf].bufhidden = "wipe"
  vim.bo[buf].swapfile = false
  vim.bo[buf].buflisted = false

  local lines = vim.fn.systemlist("go doc " .. opts.args)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)

  vim.bo[buf].filetype = "go"
  vim.bo[buf].modified = false
  vim.bo[buf].modifiable = false

  vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = buf, silent = true, nowait = true })
end, { nargs = 1 })

vim.opt.conceallevel = 2
vim.opt.concealcursor = "nc"

-- cmdline completions
vim.opt.wildmenu = true
vim.opt.wildoptions = "pum,fuzzy" -- popup menu, fuzzy matching
vim.opt.wildmode = "noselect:lastused,full"
vim.opt.pumborder = "rounded" -- single, double, rounded, solid, shadow, none
-- vim.opt.pumblend = 10 -- optional transparency
vim.opt.pumheight = 12 -- optional max height

vim.api.nvim_create_autocmd("CmdlineChanged", {
  pattern = { ":" },
  callback = function()
    vim.fn.wildtrigger()
  end,
})
