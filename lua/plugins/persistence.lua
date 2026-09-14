return {
  "folke/persistence.nvim",
  event = "BufReadPre",
  -- Save even with no files open, so closing every buffer sticks as a clean slate.
  opts = { need = 0 },
  init = function()
    vim.opt.sessionoptions = "buffers,curdir,folds,globals,help,skiprtp,tabpages,terminal,winsize"

    local group = vim.api.nvim_create_augroup("persistence_auto", { clear = true })

    local from_stdin = false
    vim.api.nvim_create_autocmd("StdinReadPre", {
      group = group,
      callback = function()
        from_stdin = true
      end,
    })

    -- Load outside the VimEnter autocmd chain. Inside it, vim.lsp.enable()'s
    -- doautoall FileType marks the restored buffer as already detected, so
    -- filetype detection (and therefore LSP attach) is skipped.
    vim.api.nvim_create_autocmd("VimEnter", {
      group = group,
      callback = function()
        if vim.fn.argc() == 0 and not from_stdin then
          vim.schedule(function()
            require("persistence").load()
          end)
        end
      end,
    })

    -- A neo-tree window restores as an empty buffer with a bogus name, so drop it first.
    vim.api.nvim_create_autocmd("User", {
      group = group,
      pattern = "PersistenceSavePre",
      callback = function()
        for _, win in ipairs(vim.api.nvim_list_wins()) do
          local buf = vim.api.nvim_win_get_buf(win)
          if vim.bo[buf].filetype == "neo-tree" then
            pcall(vim.api.nvim_win_close, win, true)
          end
        end
      end,
    })
  end,
  keys = {
    {
      "<leader>Ss",
      function()
        require("persistence").load()
      end,
      desc = "Restore session for cwd",
    },
    {
      "<leader>Sl",
      function()
        require("persistence").load({ last = true })
      end,
      desc = "Restore last session",
    },
    {
      "<leader>SS",
      function()
        require("persistence").select()
      end,
      desc = "Pick a session",
    },
    {
      "<leader>Sd",
      function()
        require("persistence").stop()
      end,
      desc = "Don't save current session",
    },
  },
}
