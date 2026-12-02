-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
--
-- vim.opt.wrap = true -- Enable soft wrap
-- vim.opt.linebreak = true -- Wrap at word boundaries
-- vim.opt.breakindent = true -- Maintain indentation on wrapped lines
--
-- LSP Server to use for Python.
-- Set to "basedpyright" to use basedpyright instead of pyright.
vim.g.lazyvim_python_lsp = "pyright"
-- Set to "ruff_lsp" to use the old LSP implementation version.
vim.g.lazyvim_python_ruff = "ruff"

vim.opt.shell = "/bin/zsh"

vim.opt.wrap = false -- don't soft-wrap long lines

vim.g.lazyvim_eslint_auto_format = false

-- vim.g.dbs = {
--   db = os.getenv("SQL_SERVER"),
-- }
