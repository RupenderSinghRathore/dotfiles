 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#141314',
    base01 = '#201f21',
    base02 = '#2b2a2b',
    base03 = '#938f96',
    base04 = '#c9c5cc',
    base05 = '#e6e1e3',
    base06 = '#e6e1e3',
    base07 = '#e6e1e3',
    base08 = '#ffb4ab',
    base09 = '#ddbfc9',
    base0A = '#c9c5ce',
    base0B = '#c9c3d9',
    base0C = '#ddbfc9',
    base0D = '#c9c3d9',
    base0E = '#c9c5ce',
    base0F = '#e6e1ea',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e6e1e3',          bg = '#141314' })
  hi('TelescopeBorder',         { fg = '#938f96',             bg = '#141314' })
  hi('TelescopePromptNormal',   { fg = '#e6e1e3',          bg = '#141314' })
  hi('TelescopePromptBorder',   { fg = '#938f96',             bg = '#141314' })
  hi('TelescopePromptPrefix',   { fg = '#c9c3d9',             bg = '#141314' })
  hi('TelescopePromptCounter',  { fg = '#c9c5cc',  bg = '#141314' })
  hi('TelescopePromptTitle',    { fg = '#141314',             bg = '#c9c3d9' })
  hi('TelescopePreviewTitle',   { fg = '#141314',             bg = '#c9c5ce' })
  hi('TelescopeResultsTitle',   { fg = '#141314',             bg = '#ddbfc9' })
  hi('TelescopeSelection',      { fg = '#e6e1e3',          bg = '#2b2a2b' })
  hi('TelescopeSelectionCaret', { fg = '#c9c3d9',             bg = '#2b2a2b' })
  hi('TelescopeMatching',       { fg = '#c9c3d9',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e6e1e3',          bg = '#141314' })
  hi('MiniPickBorder',         { fg = '#938f96',             bg = '#141314' })
  hi('MiniPickPrompt',   { fg = '#e6e1e3',          bg = '#141314' })
  hi('MiniPickPromptPrefix',   { fg = '#c9c3d9',             bg = '#141314' })
  hi('MiniPickBorderText',    { fg = '#141314',             bg = '#c9c3d9' })
  hi('MiniPickMatchCurrent',      { fg = '#e6e1e3',          bg = '#2b2a2b' })
  hi('MiniPickPromptCaret', { fg = '#c9c3d9',             bg = '#2b2a2b' })
  hi('MiniPickMatchRanges',       { fg = '#c9c3d9',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
