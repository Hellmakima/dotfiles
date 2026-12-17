-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- vim.api.nvim_create_user_command("V", "normal! V", {})
-- vim.api.nvim_create_user_command("v", "normal! v", {})

-- vim.keymap.set("n", ";", ":", { desc = "Command line" })
vim.keymap.set("n", "<leader><leader>", "<cmd>w<cr>", { desc = "write" })
vim.keymap.set("n", "E", "<leader>ff", { remap = true, desc = "Find Files" })
vim.keymap.set({"n", "v"}, "q", "<cmd>q<cr>", { desc = "quit" })
vim.keymap.set("i", "jk", "<ESC>", { desc = "write"})
vim.keymap.set("n", "<PageUp>", "<PageUp>zz", { desc = "page up + center" })
vim.keymap.set("n", "<PageDown>", "<PageDown>zz", { desc = "page down + center" })

local function toggle_number()
  local nr = vim.wo.number
  vim.wo.number = not nr
  vim.wo.relativenumber = not nr
end

vim.keymap.set("n", "<leader>o", "o<Esc>k", { desc = "Add line below" })
vim.keymap.set("n", "<leader>O", "O<Esc>j", { desc = "Add line above" })

vim.keymap.set("n", "<C-d>", function()
  local word = vim.fn.expand("<cword>")
  if word == "" then
    return
  end
  vim.cmd("normal! yiw")
  local pat = vim.fn.escape(word, [[/\]])
  local keys = ":%s/\\<" .. pat .. "\\>//gc"
  keys = keys .. string.rep(vim.api.nvim_replace_termcodes("<Left>", true, false, true), 3)
  vim.fn.feedkeys(keys, "n")
end, { desc = "Substitute word" })

vim.keymap.set("n", "<C-f>", function()
  local word = vim.fn.expand("<cword>")
  if word == "" then
    return
  end
  local pat = vim.fn.escape(word, [[/\]])
  vim.fn.feedkeys("/" .. pat, "n")
end, { desc = "Search word" })

vim.keymap.set("n", "<C-n>", toggle_number, { desc = "Toggle line numbers" })
vim.api.nvim_create_user_command("Ln", toggle_number, { desc = "Toggle line numbers" })
