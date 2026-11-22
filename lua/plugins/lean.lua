return {
  {
    "Julian/lean.nvim",
    event = { "BufReadPre *.lean", "BufNewFile *.lean" },
    -- lean.nvim has no setup(); it reads vim.g.lean_config, which must be set
    -- before the plugin loads (hence `init`, not `opts`).
    init = function()
      ---@type lean.Config
      vim.g.lean_config = {
        -- <LocalLeader> keymaps, e.g. \i toggles the infoview.
        -- Unicode input (\forall -> ∀) is on by default in insert mode.
        mappings = true,
      }
    end,
  },
}
