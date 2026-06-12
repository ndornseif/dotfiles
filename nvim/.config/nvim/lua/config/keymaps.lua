-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set
for _, mode in ipairs({ "n", "v", "o", "i" }) do
  map(mode, "<Up>", "<Nop>")
  map(mode, "<Down>", "<Nop>")
  map(mode, "<Left>", "<Nop>")
  map(mode, "<Right>", "<Nop>")
end
