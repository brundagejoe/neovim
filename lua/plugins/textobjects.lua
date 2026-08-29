local select_map = {
  ["af"] = "@function.outer",
  ["if"] = "@function.inner",
  ["ac"] = "@class.outer",
  ["ic"] = "@class.inner",
  ["aa"] = "@parameter.outer",
  ["ia"] = "@parameter.inner",
}

local move_map = {
  goto_next_start = { ["]f"] = "@function.outer", ["]a"] = "@parameter.inner" },
  goto_next_end = { ["]F"] = "@function.outer" },
  goto_previous_start = { ["[f"] = "@function.outer", ["[a"] = "@parameter.inner" },
  goto_previous_end = { ["[F"] = "@function.outer" },
}

return {
  "nvim-treesitter/nvim-treesitter-textobjects",
  branch = "main",
  event = { "BufReadPost", "BufNewFile" },
  dependencies = { "nvim-treesitter/nvim-treesitter" },
  config = function()
    require("nvim-treesitter-textobjects").setup({
      select = { lookahead = true },
    })

    for lhs, query in pairs(select_map) do
      vim.keymap.set({ "x", "o" }, lhs, function()
        require("nvim-treesitter-textobjects.select").select_textobject(query, "textobjects")
      end, { desc = "Select " .. query })
    end

    for fn, maps in pairs(move_map) do
      for lhs, query in pairs(maps) do
        vim.keymap.set({ "n", "x", "o" }, lhs, function()
          require("nvim-treesitter-textobjects.move")[fn](query, "textobjects")
        end, { desc = fn .. " " .. query })
      end
    end
  end,
}
