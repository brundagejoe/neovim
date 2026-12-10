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
      "b0o/SchemaStore.nvim",
    },
    config = function()
      vim.lsp.config("*", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      })

      vim.lsp.config("jsonls", {
        settings = {
          json = {
            schemas = require("schemastore").json.schemas(),
            validate = { enable = true },
          },
        },
      })
      vim.lsp.config("yamlls", {
        settings = {
          yaml = {
            -- Use SchemaStore.nvim's catalog instead of yamlls's built-in download.
            schemaStore = { enable = false, url = "" },
            schemas = require("schemastore").yaml.schemas(),
          },
        },
      })

      -- Enables every server it installs via vim.lsp.enable().
      require("mason-lspconfig").setup({
        ensure_installed = {
          "lua_ls",
          "ts_ls",
          "pyright",
          "eslint",
          "tailwindcss",
          "ruff",
          "jsonls",
          "yamlls",
          "bashls",
          "cssls",
          "html",
        },
      })

      -- Managed by mise rather than Mason.
      vim.lsp.config("ruby_lsp", { cmd = { "mise", "exec", "--", "ruby-lsp" } })
      vim.lsp.enable("ruby_lsp")

      -- rust-analyzer resolves through the mise shims on PATH.
      vim.lsp.enable("rust_analyzer")

      -- gopls resolves through the mise shims on PATH.
      vim.lsp.config("gopls", {
        settings = {
          gopls = {
            staticcheck = true,
            usePlaceholders = true,
            completeUnimported = true,
            analyses = { unusedparams = true, shadow = true },
            hints = {
              assignVariableTypes = true,
              compositeLiteralFields = true,
              constantValues = true,
              parameterNames = true,
              rangeVariableTypes = true,
            },
          },
        },
      })
      vim.lsp.enable("gopls")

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
