local function pick(name, opts)
  return function()
    require("telescope.builtin")[name](opts or {})
  end
end

return {
  "nvim-telescope/telescope.nvim",
  version = "*",
  cmd = "Telescope",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    "nvim-telescope/telescope-ui-select.nvim",
  },
  init = function()
    vim.ui.select = function(...)
      require("lazy").load({ plugins = { "telescope.nvim" } })
      return vim.ui.select(...)
    end
  end,
  keys = {
    { "<leader>ff", pick("find_files"), desc = "Telescope find files" },
    { "<leader>fg", pick("live_grep"), desc = "Telescope live grep" },
    { "<leader>fb", pick("buffers"), desc = "Telescope buffers" },
    { "<leader>fh", pick("help_tags"), desc = "Telescope help tags" },
    { "<leader>fo", pick("oldfiles"), desc = "Telescope recent files" },
    { "<leader>fr", pick("resume"), desc = "Telescope resume last picker" },
    { "<leader>fw", pick("grep_string"), desc = "Telescope grep word under cursor" },
    { "<leader>fd", pick("diagnostics"), desc = "Telescope diagnostics" },
    { "<leader>fs", pick("lsp_document_symbols"), desc = "Telescope document symbols" },
    { "<leader>fS", pick("lsp_dynamic_workspace_symbols"), desc = "Telescope workspace symbols" },
    { "grr", pick("lsp_references", { include_declaration = false }), desc = "References" },
    { "gd", pick("lsp_definitions"), desc = "Go to definition" },
  },
  config = function()
    local telescope = require("telescope")
    telescope.setup({
      defaults = {
        path_display = { "truncate" },
      },
      extensions = {
        fzf = {},
        ["ui-select"] = { require("telescope.themes").get_cursor() },
      },
    })
    telescope.load_extension("fzf")
    telescope.load_extension("ui-select")

    local function style_preview_line()
      vim.api.nvim_set_hl(0, "TelescopePreviewLine", { link = "Visual" })
    end
    style_preview_line()
    vim.api.nvim_create_autocmd("ColorScheme", { callback = style_preview_line })
  end,
}
