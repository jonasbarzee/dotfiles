-- [ KEYMAPS (for built in commands)]
-- edit init.lua file
vim.keymap.set("n", "<leader>i", ":e $MYVIMRC<CR>", { desc = "Edit the Neovim config file" })

-- File Browsing
vim.keymap.set("n", "<leader>e", ":Neotree toggle<CR>", { desc = "NeoTree" })

-- Writing, Saving, Qutting
vim.keymap.set("n", "<leader>w", ":write<CR>", { desc = "Write the current buffer" })
vim.keymap.set("n", "<leader>q", ":quit<CR>", { desc = "Quit/Close the current buffer" })

-- Errors and Fixes
vim.keymap.set(
	"n",
	"<leader>d",
	":lua vim.diagnostic.open_float(nil, {focus=false})<CR>",
	{ desc = "Open the error diagnostic window" }
)
vim.keymap.set(
	"n",
	"<leader>a",
	":lua vim.lsp.buf.code_action()<CR>",
	{ desc = "Open the possible fixes window for an error" }
)

-- Movement
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- Misc.
vim.keymap.set("n", "<Esc>", ":nohlsearch<CR>", { desc = "Clear search highlighting" })
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
