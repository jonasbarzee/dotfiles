return {
-- Formatting
    {
        "stevearc/conform.nvim",
        event = { "BufWritePre" },     -- Load this plugin right before saving a file
        cmd = { "ConformInfo" },       -- Gives you a handy command to check formatter status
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
                ensure_installed = { "lua", "python", "markdown", "markdown_inline", "bash", "vim", "vimdoc", "c", "cpp", "json", "sql", "rust", "html", "yaml", "typst", "qmljs" },
                highlight = { enabled = true },
            })
        end,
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
                    "typstyle",     -- typst formatting
                    "ruff",         -- python formatting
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
    { "echasnovski/mini.pick", version = false, config = true },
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
        version = '^5',     -- Recommended
        lazy = false,       -- This plugin is already lazy
    }
}
