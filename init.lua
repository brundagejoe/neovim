vim.env.PATH = vim.fn.expand("~/.local/share/mise/shims") .. ":" .. vim.env.PATH

vim.g.light_theme = "cursor-light"
vim.g.dark_theme = "cursor-dark"
vim.g.default_theme = "cursor-dark"
vim.g.auto_follow_system = false

require("config.lazy")
vim.opt.guicursor = "n-v-c-sm:block-Cursor,i-ci-ve:ver25-Cursor,r-cr-o:hor20-Cursor"
vim.api.nvim_set_hl(0, "Cursor", { fg = "#1e1e1e", bg = "#f0f0f0" })

vim.opt.number = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.clipboard = "unnamedplus"
vim.opt.wrap = false

vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.updatetime = 250
vim.opt.confirm = true
vim.opt.cursorline = true
vim.opt.winborder = "rounded"

vim.diagnostic.config({
  virtual_text = { spacing = 2 },
  severity_sort = true,
  float = { border = "rounded", source = true },
})

vim.keymap.set({ "n", "v" }, "<D-/>", "gcc", { remap = true, desc = "Toggle comment" })
vim.keymap.set("i", "<D-/>", "<Esc>gcca", { remap = true, desc = "Toggle comment" })

vim.keymap.set("n", "<Esc><Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlights" })

vim.keymap.set("n", "<leader>w", "<cmd>w<cr>", { desc = "Save" })
vim.keymap.set("n", "<leader>q", "<cmd>q<cr>", { desc = "Quit" })
vim.keymap.set("n", "<leader>wq", "<cmd>wq<cr>", { desc = "Save and quit" })
vim.keymap.set("n", "<leader>Q", "<cmd>q!<cr>", { desc = "Force quit" })

-- Search for visually selected text across the project with Telescope
vim.keymap.set("v", "F", function()
  local saved = vim.fn.getreg('"')
  vim.cmd([[noautocmd normal! y]])
  local text = vim.fn.getreg('"')
  vim.fn.setreg('"', saved)
  require("telescope.builtin").live_grep({ default_text = text })
end, { desc = "Grep visual selection" })
