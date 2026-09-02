return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  cmd = "Neotree",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    "nvim-tree/nvim-web-devicons",
  },
  keys = {
    { "<D-b>", "<cmd>Neotree toggle reveal<cr>", desc = "Toggle Neo-tree" },
    { "<D-g>", "<cmd>Neotree toggle git_status<cr>", desc = "Toggle git changes" },
  },
  opts = {
    window = {
      mappings = {
        ["Y"] = function(state)
          local node = state.tree:get_node()
          local filepath = node:get_id()
          local relative = vim.fn.fnamemodify(filepath, ":.")
          vim.fn.setreg("+", relative)
          vim.notify("Copied: " .. relative)
        end,
      },
    },
  },
}
