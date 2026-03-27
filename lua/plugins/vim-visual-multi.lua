return {
  "mg979/vim-visual-multi",
  branch = "master",
  init = function()
    vim.g.VM_start_at_top = 0
    vim.g.VM_maps = {
      ["Find Under"] = "gb",
      ["Find Subword Under"] = "gb",
    }
  end,
}
