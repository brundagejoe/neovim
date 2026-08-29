return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    sections = {
      -- Relative path rather than the bare basename, so the statusline says
      -- which SearchBar.tsx you are actually in.
      lualine_c = { { "filename", path = 1 } },
    },
  },
}
