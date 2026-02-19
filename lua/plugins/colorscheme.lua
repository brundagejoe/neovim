return {
  -- stop AstroNvim from configuring astrotheme at startup (optional but avoids that error)
  { "AstroNvim/astrotheme", enabled = false },

  -- tell AstroNvim which colorscheme to use, auto-detect macOS light/dark
  {
    "AstroNvim/astroui",
    init = function()
      local style = vim.fn.system("defaults read -g AppleInterfaceStyle 2>/dev/null"):gsub("%s+", "")
      vim.o.background = (style == "Dark") and "dark" or "light"
    end,
    opts = function(_, opts)
      opts.colorscheme = "ghostty_cursor"
      return opts
    end,
  },
}
