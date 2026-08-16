-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- jj -> Esc in insert mode
vim.keymap.set("i", "jj", "<Esc>", { noremap = true, silent = true })

-- Close (kill) the current buffer. Note: separate from Hyprland's global
-- Super+Shift+X-style Ctrl+K binding for "delete to end of line" -- that
-- one re-sends the raw Ctrl+K chord unchanged inside terminal windows, so
-- it never reaches here; this is a normal-mode-only nvim mapping.
vim.keymap.set("n", "<C-k>", "<cmd>bd<CR>", { desc = "Close buffer" })

-- Move visual selection up/down a line, reselecting and reindenting
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Paste over a visual selection without yanking what was replaced
vim.keymap.set("v", "<leader>p", '"_dP', { desc = "Paste without yanking" })

-- Command-line mode: readline-ish Home / prev-history / kill-to-end
vim.keymap.set("c", "<C-a>", "<Home>")
vim.keymap.set("c", "<C-p>", "<Up>")
vim.keymap.set("c", "<C-k>", [[<C-\>e(strpart(getcmdline(), 0, getcmdpos() - 1))<CR>]])
