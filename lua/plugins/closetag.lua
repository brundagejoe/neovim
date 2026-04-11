return {
  "alvan/vim-closetag",
  ft = { "html", "xhtml", "javascript", "javascriptreact", "typescript", "typescriptreact" },
  init = function()
    vim.g.closetag_filetypes = "html,xhtml,javascript,javascriptreact,typescript,typescriptreact"
  end,
}
