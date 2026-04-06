return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons", -- optional, but recommended
    },
    lazy = false, -- neo-tree will lazily load itself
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
    keys = {
      {
        "<D-b>",
        "<cmd>Neotree toggle reveal<cr>",
        desc = "Toggle Neo-tree",
      },
    },
  }
}
