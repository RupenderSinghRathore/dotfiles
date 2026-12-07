local M = {}

local out_buf = nil
local out_win = nil

local function ensure_split()
  if not (out_buf and vim.api.nvim_buf_is_valid(out_buf)) then
    out_buf = vim.api.nvim_create_buf(false, true)
    vim.bo[out_buf].buftype = "nofile"
    vim.bo[out_buf].bufhidden = "wipe"
    vim.bo[out_buf].swapfile = false
    vim.bo[out_buf].filetype = "compilation"
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = out_buf, silent = true })
  end

  if not (out_win and vim.api.nvim_win_is_valid(out_win)) then
    vim.cmd("botright 15split")
    out_win = vim.api.nvim_get_current_win()
    vim.api.nvim_win_set_buf(out_win, out_buf)
  else
    vim.api.nvim_set_current_win(out_win)
  end
end

local function append_lines(lines)
  if not lines or #lines == 0 or not (out_buf and vim.api.nvim_buf_is_valid(out_buf)) then
    return
  end

  vim.bo[out_buf].modifiable = true
  local count = vim.api.nvim_buf_line_count(out_buf)
  vim.api.nvim_buf_set_lines(out_buf, count, count, false, lines)
  vim.bo[out_buf].modifiable = false

  if out_win and vim.api.nvim_win_is_valid(out_win) then
    vim.api.nvim_win_set_cursor(out_win, { vim.api.nvim_buf_line_count(out_buf), 0 })
  end
end

local function on_stream(_, data)
  if not data then
    return
  end
  if data[#data] == "" then
    table.remove(data, #data)
  end
  append_lines(data)
end

local function expand_multiline(raw_cmd)
  local raw_lines = vim.split(raw_cmd, "\n", { plain = true })
  local expanded = {}
  for _, line in ipairs(raw_lines) do
    local ok, res = pcall(vim.fn.expandcmd, line)
    table.insert(expanded, ok and res or line)
  end
  return expanded
end

function M.run_in_split(raw_cmd)
  local cmd_lines = expand_multiline(raw_cmd)
  local cmd = table.concat(cmd_lines, "\n")

  ensure_split()

  local header = { "$ " .. cmd_lines[1] }
  for i = 2, #cmd_lines do
    table.insert(header, "  " .. cmd_lines[i])
  end
  table.insert(header, "")

  vim.bo[out_buf].modifiable = true
  vim.api.nvim_buf_set_lines(out_buf, 0, -1, false, header)
  vim.bo[out_buf].modifiable = false

  vim.fn.jobstart({ vim.o.shell, "-c", cmd }, {
    stdout_buffered = false,
    stderr_buffered = false,
    on_stdout = on_stream,
    on_stderr = on_stream,
    on_exit = function(_, code)
      if code ~= 0 then
        append_lines({ "", string.format("[Process exited with code %d]", code) })
      end
    end,
  })
end

function M.prompt_input()
  vim.ui.input({ prompt = "Command: " }, function(input)
    if input and input ~= "" then
      M.run_in_split(input)
    end
  end)
end

function M.open_editor()
  local buf = vim.api.nvim_create_buf(false, true)
  vim.bo[buf].buftype = "nofile"
  vim.bo[buf].bufhidden = "wipe"
  vim.bo[buf].filetype = "sh"

  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = math.floor(vim.o.columns * 0.6),
    height = 8,
    row = math.floor(vim.o.lines * 0.2),
    col = math.floor(vim.o.columns * 0.2),
    style = "minimal",
    border = "rounded",
    title = " Command (<C-s> to run, <C-c> to cancel) ",
    title_pos = "center",
  })

  local function close_win()
    if vim.api.nvim_win_is_valid(win) then
      vim.api.nvim_win_close(win, true)
    end
  end

  local function submit()
    local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
    close_win()
    vim.cmd("stopinsert")
    local cmd = table.concat(lines, "\n")
    if vim.trim(cmd) ~= "" then
      M.run_in_split(cmd)
    end
  end

  vim.keymap.set({ "n", "i" }, "<C-s>", submit, { buffer = buf, desc = "Submit command" })
  vim.keymap.set({ "n", "i" }, "<C-c>", close_win, { buffer = buf, desc = "Cancel command" })
  vim.cmd("startinsert")
end

return M
