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

-- Colorschemes tend to give floats a background within a few points of Normal,
-- which leaves hover and diagnostic popups with no visible edge. Push the float
-- background away from the editor background and mute the border.
local function shift(color, delta)
  local r = math.floor(color / 65536) % 256
  local g = math.floor(color / 256) % 256
  local b = color % 256
  local function clamp(v)
    return math.min(255, math.max(0, v + delta))
  end
  return clamp(r) * 65536 + clamp(g) * 256 + clamp(b)
end

local function style_floats()
  local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
  if not normal.bg then
    return
  end

  local r = math.floor(normal.bg / 65536) % 256
  local g = math.floor(normal.bg / 256) % 256
  local b = normal.bg % 256
  local is_dark = (0.299 * r + 0.587 * g + 0.114 * b) < 128
  local bg = shift(normal.bg, is_dark and 16 or -12)

  local comment = vim.api.nvim_get_hl(0, { name = "Comment", link = false })
  local border = comment.fg or shift(normal.bg, is_dark and 80 or -80)

  vim.api.nvim_set_hl(0, "NormalFloat", { bg = bg })
  vim.api.nvim_set_hl(0, "FloatBorder", { fg = border, bg = bg })
  vim.api.nvim_set_hl(0, "FloatTitle", { fg = border, bg = bg, bold = true })
end

vim.api.nvim_create_autocmd("ColorScheme", {
  callback = style_floats,
})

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
