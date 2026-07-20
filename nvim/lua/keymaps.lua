-- Keymaps
vim.g.mapleader = " "                                   -- Set leader key to space
vim.g.maplocalleader = " "                              -- Set local leader key to space

-- Oil
-- vim.api.nvim_set_keymap( "n", "-", ":Oil<CR>", { 
--   noremap = true, 
--   silent = true, 
--   desc = "Open oil buffer" } 
-- ) -- Open oil buffer
vim.keymap.set("n", "-", "<cmd>lua require('oil').open_float()<CR>", {
  noremap = true,
  silent = true,
  desc = "Toggle Oil float"
}) -- Toggle oil floating buffer

-- Neotree
vim.keymap.set("n", "<leader>e", "<cmd>Neotree filesystem focus right toggle<CR>", { desc = "Toggle neotree" })

-- Clear search highlights
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { noremap = true, silent = true, desc = "Clear search highlights" })

-- Center on jumps
vim.keymap.set("n", "n", "nzzzv", { noremap = true, silent = true, desc = "Next search result (centered)" })
vim.keymap.set("n", "N", "Nzzzv", { noremap = true, silent = true, desc = "Previous search result (centered)" })
vim.keymap.set("n", "<C-d>", "<C-d>zz", { noremap = true, silent = true, desc = "Half page down (centered)" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { noremap = true, silent = true, desc = "Half page up (centered)" })

-- Format on paste
vim.keymap.set("n", "p", "p==", { desc = "Paste and format" })
vim.keymap.set("n", "P", "P==", { desc = "Paste before and format" })
-- Buffer keymaps
vim.keymap.set("n", "<leader>bl", "<CMD>bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<leader>bh", "<CMD>bprevious<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "<leader>bd", "<CMD>BufDel<CR>", { desc = "Close buffer" })
vim.keymap.set("n", "<leader>bp", "<CMD>BufferLinePick<CR>", { desc = "Pick buffer" })

-- Pane navigation
-- vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
-- vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to bottom window" })
-- vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to top window" })
-- vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- Pane creation & resizing
vim.keymap.set("n", "<leader>sv", ":vsplit<CR>", { desc = "Split window vertically" })
vim.keymap.set("n", "<leader>sh", ":split<CR>", { desc = "Split window horizontally" })
vim.keymap.set("n", "<leader>q", ":close<CR>", { desc = "Close pane split" })
vim.keymap.set("n", "<C-Up>", ":resize +2<CR>", { desc = "Increase window height" })
vim.keymap.set("n", "<C-Down>", ":resize -2<CR>", { desc = "Decrease window height" })
vim.keymap.set("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "Decrease window width" })
vim.keymap.set("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "Increase window width" })

-- Better J behaviour
vim.keymap.set("n", "J", "mzJ`z", { desc = "Join lines and keep cursor position" })


-- Copy file path
vim.keymap.set("n", "<leader>pa", function()
  local path = vim.fn.expand("%:p")
  vim.fn.setreg("+", path)
  print("file:", path)
end, { desc = "Copy full file path" })

