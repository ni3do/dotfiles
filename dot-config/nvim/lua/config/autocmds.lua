-- Loaded on top of LazyVim's own autocmds.

-- Undo history is a copy of the file's text, so keep none for secrets.
vim.api.nvim_create_autocmd({ "BufReadPre", "BufNewFile" }, {
  pattern = { ".env*", "*.env", "*token*", "*secret*", "*credential*", "*.pem", "*.key", "*/secrets/*" },
  callback = function()
    vim.opt_local.undofile = false
  end,
})

-- Copy yanks, but not deletes or changes, to the system clipboard.
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    local event = vim.v.event
    if event.operator == "y" and event.regname == "" then
      vim.fn.setreg("+", event.regcontents, event.regtype)
    end
  end,
})
