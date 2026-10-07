return {
  {
    "mason-org/mason.nvim",
    cmd = { "Mason", "MasonUpdate", "MasonInstall", "MasonUninstall", "MasonLog" },
    opts = {},
  },
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "saghen/blink.cmp",
      "mason-org/mason.nvim",
      "mason-org/mason-lspconfig.nvim",
    },
    config = function()
      vim.lsp.config("*", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      })

      -- Enables every server it installs via vim.lsp.enable().
      require("mason-lspconfig").setup({
        ensure_installed = { "lua_ls", "ts_ls", "pyright", "eslint", "tailwindcss", "ruff" },
      })

      -- Managed by mise rather than Mason.
      vim.lsp.config("ruby_lsp", { cmd = { "mise", "exec", "--", "ruby-lsp" } })
      vim.lsp.enable("ruby_lsp")

      -- rust-analyzer resolves through the mise shims on PATH.
      vim.lsp.enable("rust_analyzer")

      vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
      vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic" })
      vim.keymap.set({ "n", "v" }, "gra", function()
        vim.lsp.buf.code_action({
          filter = function(action)
            return not action.disabled
          end,
        })
      end, { desc = "Code action" })
    end,
  },
}
