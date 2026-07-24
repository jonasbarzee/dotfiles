return {
    {
        'saghen/blink.cmp', -- Completion Engine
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
                'qmlls',
            }

            -- gets the format for the blink completetion engine so we can use it
            -- to tell mason-lspconfig what format blink is expecting
            local capabilities = require('blink.cmp').get_lsp_capabilities()
            capabilities.offsetEncoding = { "utf-16" }     -- Forces tools to agree on coordinate math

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
}
