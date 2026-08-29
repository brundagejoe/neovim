local function system_is_dark()
  local result = vim.fn.system("defaults read -g AppleInterfaceStyle 2>/dev/null")
  return result:match("Dark") ~= nil
end

local function apply_theme(force_dark)
  local theme
  if force_dark ~= nil then
    theme = force_dark and vim.g.dark_theme or vim.g.light_theme
  elseif vim.g.auto_follow_system then
    theme = system_is_dark() and vim.g.dark_theme or vim.g.light_theme
  else
    theme = vim.g.default_theme
  end

  if theme and vim.g.colors_name ~= theme then
    vim.cmd.colorscheme(theme)
  end
end

-- Apply after all plugins are loaded
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    apply_theme()
  end,
})

-- Re-check when Neovim regains focus
vim.api.nvim_create_autocmd("FocusGained", {
  callback = function()
    if vim.g.auto_follow_system then
      apply_theme()
    end
  end,
})

return {}
