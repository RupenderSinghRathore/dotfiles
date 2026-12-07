-- Set leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opts = { noremap = true, silent = false }

local function desc(d)
  return { noremap = true, silent = false, desc = d }
end

local function silent_desc(d)
  return { noremap = true, silent = true, desc = d }
end
-- local opts2 = { noremap = true, silent = true }

--------------------------------------------------------------------------------
-- Compile
--------------------------------------------------------------------------------

vim.keymap.set("n", "<leader>cc", "<cmd>Recompile<CR>", silent_desc("re-compile"))
vim.keymap.set("n", "<leader>cC", "<cmd>Compile<CR>", silent_desc("compile"))

--------------------------------------------------------------------------------
-- General / Misc
--------------------------------------------------------------------------------

-- vim.keymap.set({"n", "v"}, "j", "gj", silent_desc("help"))
-- vim.keymap.set({"n", "v"}, "k", "gk", silent_desc("help"))
vim.keymap.set({ "n", "v" }, "j", function()
  return vim.v.count > 0 and "j" or "gj"
end, { expr = true, silent = true, desc = "Smart down (visual on j, logical on <count>j)" })

vim.keymap.set({ "n", "v" }, "k", function()
  return vim.v.count > 0 and "k" or "gk"
end, { expr = true, silent = true, desc = "Smart up (visual on k, logical on <count>k)" })

-- vim.keymap.set("n", "<leader><leader>", function()
--   vim.ui.input({ prompt = "Command: " }, function(input)
--     if input and input ~= "" then
--       vim.cmd("!" .. input)
--     end
--   end)
-- end, { desc = "Prompt and run command" })

local commands = require("core.commands")

vim.keymap.set("n", "<leader><leader>", commands.prompt_input, { desc = "Prompt and run command" })
vim.keymap.set("n", "<leader>ce", commands.open_editor, { desc = "Prompt and run multi-line command" })

vim.keymap.set("n", "<leader>H", ":help ", silent_desc("help"))

-- vim.keymap.set("n", "<leader>R", "<cmd>restart<CR>", silent_desc("restart"))

vim.keymap.set("n", "<leader>S", "<cmd>w !sudo tee %<CR>", silent_desc("save with sudo"))

vim.keymap.set("n", "<leader>cp", "<cmd>pwd<CR>", silent_desc("pwd"))

-- vim.keymap.set({ "n", "i" }, "<C-g>", "<cmd>pwd<CR>", { silent = true, desc = "pwd" })

vim.keymap.set("n", "<Esc>", "<cmd>echo ''<CR>", opts)

--------------------------------------------------------------------------------
-- Sessionizer
--------------------------------------------------------------------------------

vim.keymap.set({ "n", "i", "v", "t" }, "<C-Space>f", function()
  require("core.sessionizer").open_project()
end, { desc = "Open project" })

vim.keymap.set({ "n", "i", "v", "t" }, "<C-Space>v", function()
  require("core.sessionizer").change_dir()
end, { desc = "Open project" })

vim.keymap.set({ "n", "i", "v", "t" }, "<C-Space>N", function()
  require("core.sessionizer").open_file()
end, { desc = "Open project" })

vim.keymap.set("n", "<leader>fp", function()
  require("core.sessionizer").open_project()
end, { desc = "Open project" })

vim.keymap.set("n", "<leader>fn", function()
  require("core.sessionizer").open_file()
end, { desc = "Open file" })

vim.keymap.set("n", "<leader>fc", function()
  require("core.sessionizer").change_dir()
end, { desc = "Change dir" })

-- vim.keymap.set("n", "<leader>fC", ":tcd ", opts)
vim.keymap.set("n", "<leader>.", function()
  require("core.sessionizer").change_dir_pwd()
end, { desc = "Change dir" })

-- vim.keymap.set("n", "<leader>oo", "<cmd>Ex<CR>", opts)

--------------------------------------------------------------------------------
-- Insert mode
--------------------------------------------------------------------------------

vim.keymap.set("i", "<C-BS>", "<C-w>", opts)
-- vim.keymap.set("i", "<C-m>", "<CR>", opts)

--------------------------------------------------------------------------------
-- Git (lazygit)
--------------------------------------------------------------------------------

-- vim.keymap.set("n", "<C-Space>g", "<cmd>tabnew | terminal lazygit<CR>a", desc("lazygit"))
vim.keymap.set("n", "<C-Space>g", function()
  vim.cmd("tabnew | terminal lazygit")
  vim.cmd("startinsert")
  vim.api.nvim_create_autocmd("TermClose", {
    buffer = vim.api.nvim_get_current_buf(),
    once = true,
    callback = function()
      vim.cmd("tabclose")
    end,
  })
end, { desc = "lazygit" })

--------------------------------------------------------------------------------
-- File / Save / Quit
--------------------------------------------------------------------------------

-- save file
-- vim.keymap.set("n", "<leader>sa", "<cmd>w<CR>", silent_desc("save"))
vim.keymap.set("n", "<C-s>", "<cmd>silent w<CR>", silent_desc("save"))
vim.keymap.set("n", "u", "<cmd>undo<CR>", silent_desc("undo"))
vim.keymap.set("n", "<C-r>", "<cmd>redo<CR>", silent_desc("redo"))
vim.keymap.set("n", "<leader>sq", "<cmd>wq<CR>", opts)
vim.keymap.set("n", "<leader>qq", "<cmd>qall<CR>", opts)
vim.keymap.set("n", "<leader>nq", "<C-w>c", opts)

vim.keymap.set("n", "<leader>Y", "<cmd>%y+<CR>", desc("buffer copy"))

-- vim.keymap.set("n", "<leader>te", ":e %:h/", opts)

-- save file without auto-formatting
-- vim.keymap.set("n", "<leader>ns", "<cmd>noautocmd w <CR>", opts)
vim.keymap.set("n", "<leader>ns", ":mksession!Session.vim<CR>:wqa<CR>", opts)
vim.keymap.set("n", "<leader>nS", ":source Session.vim<CR>", opts)

--------------------------------------------------------------------------------
-- Terminal
--------------------------------------------------------------------------------

vim.keymap.set("n", "<leader>tt", function()
  require("core.terminal").toggle_terminal()
end, { desc = "Toggle terminal" })

vim.keymap.set("t", "<C-o>", function()
  if require("core.terminal").is_toggle_term_buf() then
    require("core.terminal").toggle_terminal()
  end
end, { desc = "Toggle terminal" })

-- vim.keymap.set("n", "<leader>ng", "<cmd>term<CR>ilazygit && exit<CR>", opts)
-- vim.keymap.set("n", "<leader>Y", "<cmd>silent !kitty -e yazi &<CR>", opts)
-- vim.keymap.set("n", "<leader>L", "<cmd>silent !alacritty -e lazygit &<CR>", opts)

vim.keymap.set("t", "<C-m>", "<CR>", silent_desc("enter for all tui"))
vim.keymap.set("t", "<C-[>", "<Esc>", silent_desc("esc for all tui"))

vim.api.nvim_set_keymap("t", "<C-k>", [[<C-\><C-n><C-w>k]], desc("goto top split"))
-- vim.api.nvim_set_keymap("t", "<C-q>", [[<C-\><C-n><cmd>bdelete!<CR>]], opts)

vim.keymap.set({ "n", "i", "v", "t" }, "<C-Space>t", function()
  local count = 0
  local file_bufs = {}

  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.bo[buf].buflisted and vim.bo[buf].buftype == "" then
      table.insert(file_bufs, buf)
    end
  end

  local reuse_current = false

  if #file_bufs == 1 then
    local buf = file_bufs[1]

    reuse_current = vim.api.nvim_buf_get_name(buf) == "" and not vim.bo[buf].modified
  end

  if reuse_current then
    vim.cmd("terminal")
  else
    vim.cmd("tabnew | terminal")
  end

  vim.cmd("startinsert")
end, { desc = "smart terminal" })

vim.keymap.set("n", "<C-Space>T", function()
  local cwd = vim.fn.getcwd()
  -- vim.fn.jobstart({ "env", "-u", "VIM", "-u", "VIMRUNTIME", "-u", "NVIM", "kitty" }, {
  vim.fn.jobstart({ "env", "-u", "VIM", "-u", "VIMRUNTIME", "kitty" }, {
    cwd = cwd,
    detach = true,
  })
end, { desc = "external terminal" })

-- vim.api.nvim_set_keymap("t", "<C-[>", [[<C-\><C-n>]], opts)
vim.api.nvim_set_keymap("t", "<C-Space>[", [[<C-\><C-n>]], desc("goto normal mode"))

--------------------------------------------------------------------------------
-- LSP
--------------------------------------------------------------------------------

vim.keymap.set("n", "<leader>hr", ":lsp restart", opts)
vim.keymap.set("n", "<leader>hi", "<cmd>checkhealth lsp<CR>", opts)
vim.keymap.set("n", "<leader>hD", ":lsp disable", opts)
vim.keymap.set("n", "<leader>hE", ":lsp enable", opts)
vim.keymap.set("n", "<leader>hs", ":lsp stop", opts)

local function stop_lsp_by_ids()
  local input = vim.fn.input("LSP IDs (space-separated): ")
  if input == "" then
    return
  end

  for id in input:gmatch("%d+") do
    vim.lsp.stop_client(tonumber(id))
  end
end
vim.keymap.set("n", "<leader>hS", stop_lsp_by_ids, { desc = "Stop LSP by IDs" })

--------------------------------------------------------------------------------
-- Editing (delete/change without yank, etc.)
--------------------------------------------------------------------------------

vim.keymap.set({ "n", "v" }, "x", '"_x', opts)
vim.keymap.set({ "n", "v" }, "c", '"_c', opts)
vim.keymap.set({ "n", "v" }, "s", '"_s', opts)

-- Keep last yanked when pasting
vim.keymap.set("v", "p", '"_dP', opts)

--------------------------------------------------------------------------------
-- Buffers
--------------------------------------------------------------------------------

vim.keymap.set("n", "<leader>x", function()
  local current = vim.api.nvim_get_current_buf()
  local buffers = vim.fn.getbufinfo({ buflisted = 1 })
  if #buffers > 1 then
    local ok = pcall(vim.cmd, "e #")
    if not ok then
      vim.cmd("bp")
    end
  else
    vim.cmd("enew")
    print("no more buffers")
  end

  vim.cmd("bdelete " .. current)
end, { desc = "delete buffer" })
vim.keymap.set("n", "<leader>X", "<cmd>bdelete!<CR>", desc("delete buffer without saving"))
vim.keymap.set("n", "<leader>b", "<cmd> enew <CR>", desc("new buffer"))

vim.keymap.set("n", "<leader>jk", "<cmd>e #<CR>", { noremap = true, desc = "switch buffer" })

--------------------------------------------------------------------------------
-- Window resizing
--------------------------------------------------------------------------------

-- Resize windows with arrow keys
vim.keymap.set({ "n", "t" }, "<C-Up>", "<C-w>+", desc("Increase window height"))
vim.keymap.set({ "n", "t" }, "<C-Down>", "<C-w>-", desc("Decrease window height"))
vim.keymap.set({ "n", "t" }, "<C-Left>", "<C-w><", desc("Decrease window width"))
vim.keymap.set({ "n", "t" }, "<C-Right>", "<C-w>>", desc("Increase window width"))

--------------------------------------------------------------------------------
-- Tabs
--------------------------------------------------------------------------------

for i = 1, 9 do
  vim.keymap.set({ "n", "i", "v" }, "<C-Space>" .. i, i .. "gt", { desc = "goto tab " .. i })
  vim.keymap.set("t", "<C-Space>" .. i, [[<C-\><C-n>]] .. i .. "gt", { desc = "goto tab " .. i })
  -- vim.keymap.set({ "n", "v" }, "<leader>" .. i, i .. "gt", { desc = "goto tab " .. i })
end
vim.keymap.set({ "n", "i", "v", "t" }, "<C-Space>c", "<cmd>tabnew<CR>", opts)
vim.keymap.set({ "n", "i", "v", "t" }, "<C-Space>x", "<cmd>tabclose<CR>", opts)
vim.keymap.set({ "n", "i", "v", "t" }, "<C-Space>n", "<cmd>tabn<CR>", opts)
vim.keymap.set({ "n", "i", "v", "t" }, "<C-Space>p", "<cmd>tabp<CR>", opts)

vim.keymap.set({ "n", "i", "v", "t" }, "<C-Space>H", "<cmd>tabmove -1<CR>", { desc = "Move tab left" })
vim.keymap.set({ "n", "i", "v", "t" }, "<C-Space>L", "<cmd>tabmove +1<CR>", { desc = "Move tab right" })

vim.keymap.set("t", "<C-Space>c", [[<C-\><C-n>]] .. "<cmd>tabnew<CR>", opts)
vim.keymap.set("t", "<C-Space>x", [[<C-\><C-n>]] .. "<cmd>tabclose<CR>", opts)
vim.keymap.set("t", "<C-Space>n", [[<C-\><C-n>]] .. "<cmd>tabn<CR>", opts)
vim.keymap.set("t", "<C-Space>p", [[<C-\><C-n>]] .. "<cmd>tabp<CR>", opts)

-- vim.keymap.set("t", "<C-Space>b", [[<C-\><C-n>]] .. "<C-w>oa", opts)
-- vim.keymap.set({ "n", "i", "v", "t" }, "<C-Space>t", function()
--   vim.cmd("tabnew | terminal")
--   vim.cmd("startinsert")
-- end, { desc = "tabed terminal" })
--
-- vim.keymap.set("n", "<C-Space>b", function()
--   -- require("core.terminal").toggle_terminal()
--   -- vim.cmd("stopinsert")
--   -- vim.cmd("wincmd o")
--   vim.cmd("terminal")
--   vim.cmd("startinsert")
-- end, { desc = "terminal buffer" })
--
-- vim.keymap.set("n", "<C-Space>b", [[<leader>tt]] .. [[<C-\><C-n>]] .. "<C-w>oa", opts)

--------------------------------------------------------------------------------
-- Line wrapping
--------------------------------------------------------------------------------

-- Toggle line wrapping
vim.keymap.set("n", "<leader>lw", "<cmd>set wrap! linebreak! <CR>", opts)
-- vim.keymap.set("n", "<leader>lw", "<cmd>set wrap!<CR>", opts)

--------------------------------------------------------------------------------
-- Diagnostics
--------------------------------------------------------------------------------

-- Diagnostic keymaps
-- vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostics list" })

--------------------------------------------------------------------------------
-- Misc line/text shortcuts
--------------------------------------------------------------------------------

-- vim.keymap.set("n", "<CR>", "o<ESC>", { noremap = true })
-- vim.keymap.set("n", "<C-h>", "O<ESC>", { noremap = true })

--------------------------------------------------------------------------------
-- Snippets
--------------------------------------------------------------------------------

-- vim.keymap.set("i", "{K", "{<CR>}<Esc>O", { noremap = true })
-- vim.keymap.set("i", "(E", "()<Esc>i", { noremap = true })

--------------------------------------------------------------------------------
-- Comments
--------------------------------------------------------------------------------
vim.keymap.set({ "n" }, "<C-/>", "gcc", { remap = true })
vim.keymap.set("v", "<C-/>", "gc", { remap = true })

--------------------------------------------------------------------------------
-- Rebinds
--------------------------------------------------------------------------------
-- vim.keymap.set("t", "<Home>", "<Home>", { noremap = true })
-- vim.keymap.set("t", "<End>", "<End>", { noremap = true })
-- vim.keymap.set("t", "<PageUp>", "<PageUp>", { noremap = true })
-- vim.keymap.set("t", "<PageDown>", "<PageDown>", { noremap = true })
