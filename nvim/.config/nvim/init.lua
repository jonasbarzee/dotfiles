-- Bootstrap for lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not (vim.uv or vim.loop).fs_stat(lazypath) then
    -- Try and clone the Lazy.nvim repository
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })

    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
            { out,                            "WarningMsg" },
            { "\nPress any key to exit..." },
        }, true, {})
        vim.fn.getchar()
        os.exit(1)
    end
end

vim.opt.rtp:prepend(lazypath)

-- [ GLOBAL SETTINGS ]
-- Setting leader and localleader before loading
-- lazy.nvim so that the mappings are correct
-- Also set vim.opt and vim.keymap settings here
vim.g.mapleader = " "
vim.g.maplocalleader = ","

-- Disable built-in netrw
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.opt.termguicolors = true -- Ensures colors and Nerd Font icons render correctly

vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = 'yes'

vim.o.wrap = true
vim.o.breakindent = true
vim.o.linebreak = true
vim.o.showbreak = '↳'

vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.inccommand = 'split'

vim.o.splitright = true
vim.o.splitbelow = true

vim.o.cursorline = true

vim.o.scrolloff = 5

vim.o.confirm = true

vim.o.swapfile = false
vim.o.winborder = 'rounded'
vim.o.clipboard = 'unnamedplus'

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


vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })

-- [ PLUGIN SPEC ]
require("lazy").setup({
    spec = {
        -- add plugins here
        -- Completion Engine
        {
            'saghen/blink.cmp',
            version = '*',
            build = 'cargo build --release',
            opts = {
                keymap = { preset = 'default' },
                fuzzy = { implementation = 'lua', },
                sources = {
                    -- Here we tell the engine where to get suggestions from
                    default = { 'lsp', 'path', 'snippets', 'buffer' },
                },
            },
        },
        -- LSP
        -- !COMPLEX! Uses three different plugins working together here
        -- If you want to add LSP support for another language,
        -- 1. add the language server (example, "gopls") in the local servers lua table in the lspconfig setup
        -- 2. add the langaguge name  (example, "go") to the ensure_installed lua table in the treesitter setup
        -- 3. (optional) if you want specific linting rules install nvim-lint or conform.nvim and configure that
        {
            'neovim/nvim-lspconfig',
            dependencies = { 'saghen/blink.cmp', 'williamboman/mason.nvim', 'williamboman/mason-lspconfig.nvim' },
            config = function()
                -- the lspconfig is a collection of "blueprints" for how Neovim should
                -- talk to the different languages
                local lspconfig = require('lspconfig')

                -- lsp servers we want installed
                local servers = {
                    'lua_ls',
                    'pyright',
                    'clangd',
                    'jsonls',
                    'herb_ls',
                    'ts_ls',
                    'tinymist',
                    'sqls',
                }

                -- gets the format for the blink completetion engine so we can use it
                -- to tell mason-lspconfig what format blink is expecting
                local capabilities = require('blink.cmp').get_lsp_capabilities()
                capabilities.offsetEncoding = { "utf-16" } -- Forces tools to agree on coordinate math

                -- this tells Mason to download the servers and then tells the lspconfig
                -- to hook them into Neovim
                -- 2. Mason & LSP Setup
                require('mason-lspconfig').setup({
                    ensure_installed = servers,
                    handlers = {
                        -- Default handler for most servers
                        function(server_name)
                            lspconfig[server_name].setup({ capabilities = capabilities })
                        end,
                    },
                })
            end
        },
        -- Formatting
        {
            "stevearc/conform.nvim",
            event = { "BufWritePre" }, -- Load this plugin right before saving a file
            cmd = { "ConformInfo" },   -- Gives you a handy command to check formatter status
            keys = {
                {
                    "<leader>f",
                    function()
                        require("conform").format({ async = true, lsp_fallback = true })
                    end,
                    mode = "n",
                    desc = "Format buffer",
                },
            },
            opts = {
                -- Define your formatters per language
                formatters_by_ft = {
                    typst = { "typstyle" },
                    python = { "ruff" },
                    -- You can easily add formatters for your other languages later!
                    -- c = { "clang-format" },
                    -- cpp = { "clang-format" },
                    -- lua = { "stylua" },
                },
            },
        },


        {
            -- Treesitter is poplular because instead of just using simple RegEx to pattern
            -- match for colors, it actually parses code into a syntax tree
            "nvim-treesitter/nvim-treesitter",
            build = ":TSUpdate",
            config = function()
                local status, configs = pcall(require, "nvim-treesitter.configs")
                if not status then
                    return
                end

                configs.setup({
                    ensure_installed = { "lua", "python", "markdown", "markdown_inline", "bash", "vim", "vimdoc", "c", "cpp", "json", "sql", "rust", "html", "yaml", "typst", },
                    highlight = { enabled = true },
                })
            end,
        },

        -- Markdown Rendering
        {
            "MeanderingProgrammer/render-markdown.nvim",
            dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
            -- passing opts = {} is shorthand for triggering the plugin's default settings
            opts = {},
        },


        -- External Binary Management with Mason
        -- Used for standalone setup for non-LSP tools if needed
        {
            "williamboman/mason.nvim",
            dependencies = {
                "WhoIsSethDaniel/mason-tool-installer.nvim",
            },
            config = function()
                -- 1. Initialize Mason first
                require("mason").setup()

                -- 2. Tell the tool installer what standalone binaries to fetch
                require("mason-tool-installer").setup({
                    ensure_installed = {
                        "typstyle", -- typst formatting
                        "ruff",     -- python formatting
                        -- You can easily add other formatters or linters here in the future!
                        -- "prettier",
                        -- "cppcheck",
                    },
                    -- Automatically trigger the install when Neovim starts
                    run_on_start = true,
                })
            end,
        },

        -- Utilities
        { "echasnovski/mini.pick", version = false,       config = true },
        { 'windwp/nvim-autopairs', event = "InsertEnter", config = true },

        -- Typst Preview
        {
            "chomosuke/typst-preview.nvim",
            ft = "typst",
            version = "1.*",
            build = function() require("typst-preview").update() end,
            config = function()
                require("typst-preview").setup()
            end,
        },

        {
            'mrcjkb/rustaceanvim',
            version = '^5', -- Recommended
            lazy = false,   -- This plugin is already lazy
        },

        -- File Explorer
        {
            "nvim-neo-tree/neo-tree.nvim",
            branch = "v3.x",
            dependencies = {
                "nvim-lua/plenary.nvim",
                "nvim-tree/nvim-web-devicons", -- This brings in your cute Nerd Font icons!
                "MunifTanjim/nui.nvim",
            },
            opts = {
                filesystem = {
                    follow_current_file = {
                        enabled = true, -- Automatically highlights the file you are currently editing
                    },
                    filtered_items = {
                        visible = true, -- Show hidden/dot files by default
                        hide_dotfiles = false,
                        hide_gitignored = false,
                    },
                },
            },
        },
        {
            "folke/tokyonight.nvim",
            lazy = false,
            priority = 1000,
            opts = {
                -- Options: "night", "storm", "day", "moon"
                style = "night",
                transparent = false, -- Set to true to remove background color
                terminal_colors = true,
                styles = {
                    comments = { italic = true },
                    keywords = { italic = true },
                },
            },
        },
    },
    -- automatically check for plugin updates
    checker = { enabled = true },
})

vim.cmd.colorscheme("tokyonight")

-- [ KEYMAPS (for plugin commands)]
vim.keymap.set('n', '<leader>p', ':Pick files<CR>')
vim.keymap.set('n', '<leader>h', ':Pick help<CR>')
vim.keymap.set('n', '<leader>g', ':Pick grep_live<CR>', { desc = 'Live grep codebase' })

-- go to file explorer
vim.keymap.set('n', '<leader>e', ':Neotree toggle<CR>', { desc = 'Toggle Neo-tree file explorer' })
