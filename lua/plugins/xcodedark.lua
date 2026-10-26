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

  local direction = vim.o.background == "light" and -1 or 1
  local bg = shift(normal.bg, 16 * direction)
  local comment = vim.api.nvim_get_hl(0, { name = "Comment", link = false })
  local border = comment.fg or shift(normal.bg, 80 * direction)

  vim.api.nvim_set_hl(0, "NormalFloat", { bg = bg })
  vim.api.nvim_set_hl(0, "FloatBorder", { fg = border, bg = bg })
  vim.api.nvim_set_hl(0, "FloatTitle", { fg = border, bg = bg, bold = true })
end

-- Neovim updates 'background' when the terminal reports a light/dark switch,
-- but stops once a non-Lua script sets it, and xcodelight.vim does. Loading the
-- schemes under noautocmd keeps that detection alive. xcodedark is loaded
-- through its module because vim-colors-xcode ships a colors/xcodedark.vim that
-- :colorscheme would pick first.
local loaded_background

local function apply_colorscheme()
  local background = vim.o.background
  if background == loaded_background then
    return
  end
  loaded_background = background

  if background == "light" then
    vim.cmd("noautocmd colorscheme xcodelight")
  else
    require("xcodedark").load()
  end
  style_floats()
end

return {
  "fraeso/xcodedark.nvim",
  lazy = false,
  priority = 1000,
  dependencies = { "lunacookies/vim-colors-xcode" },
  opts = {
    transparent = false,
    terminal_colors = true,
  },
  config = function(_, opts)
    require("xcodedark").setup(opts)
    vim.api.nvim_create_autocmd("ColorScheme", { callback = style_floats })
    vim.api.nvim_create_autocmd("OptionSet", {
      pattern = "background",
      callback = apply_colorscheme,
    })
    apply_colorscheme()
  end,
}
