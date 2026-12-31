-- Loaded on top of LazyVim's own autocmds.

-- Undo history is a copy of the file's text, so keep none for secrets.
vim.api.nvim_create_autocmd({ "BufReadPre", "BufNewFile" }, {
  pattern = { ".env*", "*.env", "*token*", "*secret*", "*credential*", "*.pem", "*.key", "*/secrets/*" },
  callback = function()
    vim.opt_local.undofile = false
  end,
})
