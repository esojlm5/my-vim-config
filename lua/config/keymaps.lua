-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- vim.keymap.set("n", "gd", function()
--   vim.lsp.buf.definition()
-- end, { desc = "Go to Definition" })
-- local on_attach = function(client, bufnr)
--   vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = bufnr, desc = "Go to Definition" })
-- end
--
---- Remove LazyVim terminal mapping
-- vim.keymap.del("n", "<C-/>")
-- vim.keymap.del("t", "<C-/>")
-- vim.keymap.del("n", "<C-_>")
-- vim.keymap.del("t", "<C-_>")

-- Remove LazyVim's <A-j>/<A-k> move-line mappings.
-- herdr can't always tell "Esc then j/k" apart from "Alt+j/k" when typed
-- fast (both send the same bytes: 1B 6A / 1B 6B), so these kept firing
-- "Move Line" by accident right after leaving insert mode.
for _, mode in ipairs({ "n", "i", "v" }) do
  pcall(vim.keymap.del, mode, "<A-j>")
  pcall(vim.keymap.del, mode, "<A-k>")
end
