-- [ GLOBAL SETTINGS ]

-- Disabling old compatibility providers for plugins written in python, perl, and ruby
-- Silences warnings in the vim.provider section of :checkhealth
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_node_provider = 0

-- Disable built-in netrw file explorer
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Make the :checkhealth command render in a floating box instead of the entire window
vim.g.health = { style = "float" }

-- Setting leader for future keymaps
vim.g.mapleader = " "

-- [ OPTIONS ]
-- Numbering and Left-side Columns
vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = "yes"

-- Line wrap/break options
vim.o.wrap = true
vim.o.breakindent = true
vim.o.linebreak = true
vim.o.showbreak = "↳"

-- Tab & Indentation
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true

-- Search Options
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.inccommand = "split"

-- Window & Cursor
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.cursorline = true
vim.o.scrolloff = 5

-- System Integration
vim.o.clipboard = "unnamedplus"
vim.o.confirm = true
vim.o.swapfile = false
vim.o.winborder = "rounded"
