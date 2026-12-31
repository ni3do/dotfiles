-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Keep deletes out of the system clipboard; autocmds.lua copies yanks to it
vim.opt.clipboard = ""

-- Python LSP and tooling preferences
vim.g.lazyvim_python_lsp = "ty" -- Astral type checker and language server
vim.g.lazyvim_python_ruff = "ruff" -- Astral linter, formatter, and language server
