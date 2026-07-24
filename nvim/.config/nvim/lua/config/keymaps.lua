-- [ KEYMAPS (for built in commands)]
-- Lazy doesn't allow config resourcing because it would load Lazy.nivm again
-- vim.keymap.set('n', '<leader>o', ':update<CR> :source<CR>')
vim.keymap.set('n', '<leader>w', ':write<CR>')
vim.keymap.set('n', '<leader>q', ':quit<CR>')
-- new formatting keybind is inside nvim.conform plugin
-- vim.keymap.set('n', '<leader>f', vim.lsp.buf.format)
vim.keymap.set('n', '<leader>i', ':e $MYVIMRC<CR>')
-- open error diagnostic
vim.keymap.set('n', '<leader>d', ':lua vim.diagnostic.open_float(nil, {focus=false})<CR>')
-- apply fix if available
vim.keymap.set('n', '<leader>a', ':lua vim.lsp.buf.code_action()<CR>')

-- keymap to save vim session as default Session.vim and write quit all
vim.keymap.set('n', '<leader>sv', ':mksession! Session.vim | wqa! <CR>',
    { desc = 'save vim session then write and quit all force' })

vim.keymap.set('n', '<Esc>', ':nohlsearch<CR>', { desc = 'Clear search highlighting' })

vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })


