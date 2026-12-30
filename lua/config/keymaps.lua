vim.g.mapleader = " "

local map = vim.keymap
map.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "clear search highlighting" })

map.set("n", "<leader>sv", "<cmd>vsplit<CR>", { desc = "split window vertically" })
map.set("n", "<leader>sh", "<cmd>split<CR>", { desc = "split window horizontally" })

map.set("n", "<leader>td", function()
	vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { desc = "toggle diagnostics" })


