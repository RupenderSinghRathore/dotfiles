local M = {}

M.open_project = function()
  local dirs = {
    vim.fn.expand("~/dotfiles"),
    vim.fn.expand("~/lunaar"),
  }
  local find_cmd = {
    "fd",
    ".", -- match everything
    table.concat(dirs, " "),
    "--type d",
    "--max-depth 2",
    "--hidden",
    "--no-ignore",
    "--absolute-path",
    "--exclude .git",
    "--exclude themes",
    "--exclude .venv",
    "--exclude node_modules",
    "--exclude env",
    "--exclude venv",
    "--exclude .gradle",
    "--exclude META-INF",
    "--exclude target",
    "--exclude .cache",
    "--exclude utils",
  }

  local cmd = table.concat(find_cmd, " ")

  local results = vim.fn.systemlist(cmd)
  if vim.v.shell_error ~= 0 then
    print("Error running find")
    return
  end

  vim.list_extend(results, dirs)

  -- remove $HOME prefix
  for i, path in ipairs(results) do
    results[i] = path:gsub("^" .. vim.fn.expand("~") .. "/", "")
  end
  vim.ui.select(results, { prompt = "Select Project:" }, function(choice)
    if not choice or choice == "" then
      return
    end

    local full_path = vim.fn.expand(choice)

    vim.cmd("tabnew")
    vim.cmd("tcd " .. vim.fn.fnameescape(full_path))

    -- vim.cmd("Telescope find_files")
    -- vim.cmd("Explore")
    -- vim.cmd("Yazi cwd")
  end)
end

M.open_file = function()
  local dir = {
    vim.fn.expand("~/dotfiles"),
    -- vim.fn.expand("~/lunaar"), -- add if needed
  }
  local find_cmd = {
    "fd",
    ".",
    table.concat(dir, " "),
    "--type f",
    "--hidden",
    "--no-ignore",
    "--absolute-path",
    "--exclude .git",
    "--exclude tmux-resurrect",
    "--exclude .repos",
    "--exclude '*.png'",
    "--exclude '*.pdf'",
    "--exclude '*.epub'",
    "--exclude '*.zip'",
    "--exclude '*.svg'",
  }

  local cmd = table.concat(find_cmd, " ")
  -- local results = vim.fn.systemlist(cmd)
  --
  -- if vim.v.shell_error ~= 0 then
  --   print("Error running find")
  --   return
  -- end
  local results = vim.fn.systemlist(cmd .. " 2>&1")

  if vim.v.shell_error ~= 0 then
    print("fd failed:")
    print(table.concat(results, "\n"))
    return
  end

  vim.ui.select(results, { prompt = "Select file:" }, function(choice)
    if not choice then
      return
    end

    local full_path = vim.fn.expand(choice)

    print(full_path)
    vim.cmd("e " .. full_path)
  end)
end

M.change_dir = function()
  local dirs = {
    vim.fn.expand("~/dotfiles"),
    vim.fn.expand("~/lunaar"),
    vim.fn.expand("~/Documents"),
    vim.fn.expand("~/Downloads"),
    vim.fn.expand("~/lunaar/languages/go"),
    vim.fn.expand("~/lunaar/languages/python"),
  }

  local find_cmd = {
    "fd",
    ".",
    table.concat(dirs, " "),
    "--type d",
    "--max-depth 2",
    "--hidden",
    "--no-ignore",
    "--absolute-path",
    "--exclude .git",
    "--exclude .cache",
    "--exclude .obsidian",
  }
  local cmd = table.concat(find_cmd, " ")
  local results = vim.fn.systemlist(cmd)

  vim.list_extend(results, dirs)

  if vim.v.shell_error ~= 0 then
    print("Error running find")
    return
  end

  -- remove duplicates (like awk '!seen[$0]++')
  local seen = {}
  local unique = {}
  for _, path in ipairs(results) do
    if not seen[path] then
      table.insert(unique, path)
      seen[path] = true
    end
  end

  vim.ui.select(unique, { prompt = "Select directory:" }, function(choice)
    if not choice then
      return
    end

    vim.cmd("tcd " .. vim.fn.fnameescape(choice))
    --
    -- local listed_buffers = vim.fn.getbufinfo({ buflisted = 1 })
    -- if #listed_buffers == 1 then
    --   vim.cmd("Ex")
    -- end
    -- vim.cmd("Yazi cwd")
  end)
end

M.change_dir_pwd = function()
  local pickers = require("telescope.pickers")
  local finders = require("telescope.finders")
  local conf = require("telescope.config").values
  local actions = require("telescope.actions")
  local action_state = require("telescope.actions.state")

  local find_cmd = {
    "fd",
    ".",
    "--type d",
    "--max-depth 1",
    "--hidden",
    "--no-ignore",
    "--exclude .git",
    "--exclude .cache",
    "--exclude .obsidian",
  }
  local cmd = table.concat(find_cmd, " ")
  local results = vim.fn.systemlist(cmd)

  if vim.v.shell_error ~= 0 then
    print("Error running find")
    return
  end

  pickers
    .new({}, {
      prompt_title = "Directories",
      finder = finders.new_table({
        results = results,
      }),
      sorter = conf.generic_sorter({}),

      attach_mappings = function(prompt_bufnr)
        actions.select_default:replace(function()
          local picker = action_state.get_current_picker(prompt_bufnr)
          local entry = action_state.get_selected_entry()
          local input = picker:_get_prompt()

          actions.close(prompt_bufnr)

          local dir

          if entry then
            dir = entry[1]
          elseif input ~= "" then
            dir = input
          else
            return
          end

          if vim.fn.isdirectory(dir) == 0 then
            vim.fn.mkdir(dir, "p")
          end

          vim.cmd.tcd(vim.fn.fnameescape(dir))
          -- vim.cmd("Yazi cwd")
        end)
        return true
      end,
    })
    :find()
end

return M
