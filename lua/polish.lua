-- Re-apply ghostty_cursor when :set background=light/dark
vim.api.nvim_create_autocmd("OptionSet", {
  pattern = "background",
  callback = function() vim.cmd.colorscheme "ghostty_cursor" end,
})

-- Re-detect macOS light/dark whenever Neovim regains focus (e.g. after switching
-- Ghostty theme while Neovim is running)
vim.api.nvim_create_autocmd("FocusGained", {
  callback = function()
    local style = vim.fn.system("defaults read -g AppleInterfaceStyle 2>/dev/null"):gsub("%s+", "")
    local bg = (style == "Dark") and "dark" or "light"
    if vim.o.background ~= bg then
      vim.o.background = bg
    end
  end,
})
