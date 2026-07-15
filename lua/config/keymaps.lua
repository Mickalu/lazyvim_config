-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.api.nvim_set_keymap("i", "jj", "<Esc>", { noremap = false })

-- buffers
local map = LazyVim.safe_keymap_set
map("n", "bv", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
map("n", "bn", "<cmd>bnext<cr>", { desc = "Next Buffer" })

local builtin = require('telescope.builtin')

map("n", "<leader>bb", builtin.buffers, { desc = 'Telescope buffers' })

-- save file
vim.keymap.set("n", "<leader>ww", vim.cmd.w)


