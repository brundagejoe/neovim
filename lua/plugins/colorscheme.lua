return {
  "brundagejoe/nvim-rex-themes",
  lazy = false,
  priority = 1000,
  config = function()
    require("rex-themes").setup()
  end,
}
