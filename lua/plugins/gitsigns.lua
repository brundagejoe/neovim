return {
  "lewis6991/gitsigns.nvim",
  event = "BufReadPre",
  opts = {
    current_line_blame = true,
    current_line_blame_opts = {
      delay = 300,
    },
  },
  keys = {
    {
      "<leader>gp",
      function()
        local file = vim.fn.expand("%:p")
        local dir = vim.fn.fnamemodify(file, ":h")
        local line = vim.fn.line(".")
        local blame = vim.fn.systemlist({ "git", "-C", dir, "blame", "-L", line .. "," .. line, "--porcelain", "--", file })
        local sha = blame[1] and blame[1]:match("^(%x+)")
        if vim.v.shell_error ~= 0 or not sha or sha:match("^0+$") then
          vim.notify("No commit for this line", vim.log.levels.WARN)
          return
        end
        local result = vim.system(
          { "gh", "api", "repos/{owner}/{repo}/commits/" .. sha .. "/pulls", "--jq", ".[0].html_url" },
          { cwd = dir, text = true }
        ):wait()
        local url = vim.trim(result.stdout or "")
        if result.code ~= 0 or url == "" then
          vim.notify("No PR found for " .. sha:sub(1, 8), vim.log.levels.WARN)
          return
        end
        vim.ui.open(url)
      end,
      desc = "Open PR for blamed line",
    },
  },
}
