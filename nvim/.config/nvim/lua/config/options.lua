-- [ GLOBAL SETTINGS ]
-- Setting leader and localleader before loading
-- lazy.nvim so that the mappings are correct
-- Also set vim.opt and vim.keymap settings here
vim.g.mapleader = " "
vim.g.maplocalleader = ","

-- Disable built-in netrw file explorer
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
-- vim.opt.termguicolors = true -- Ensures colors and Nerd Font icons render correctly

-- [ OPTIONS ]
-- Numbering and Left-side Columns
vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = 'yes'

-- Line wrap/break options
vim.o.wrap = true
vim.o.breakindent = true
vim.o.linebreak = true
vim.o.showbreak = '↳'

-- Tab Options
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true

-- Case Options
vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.inccommand = 'split'

-- Window Splitting Options
vim.o.splitright = true
vim.o.splitbelow = true

-- Cursor Options
vim.o.cursorline = true

-- Scrolling Options
vim.o.scrolloff = 5

-- Copy/Paste Options
vim.o.clipboard = 'unnamedplus'

-- Misc. Options
vim.o.confirm = true
vim.o.swapfile = false
vim.o.winborder = 'rounded'

-- [ API ]
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })


