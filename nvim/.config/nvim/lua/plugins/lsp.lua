return {
    {
        'saghen/blink.cmp', -- Completion Engine
        version = '*',
        build = 'cargo build --release',
        opts = {
            keymap = { preset = 'default' },
            fuzzy = { implementation = 'lua', },
            sources = {
                default = { 'lsp', 'path', 'snippets', 'buffer' },
            },
        },
    },
    {
        'neovim/nvim-lspconfig', -- LSP
        dependencies = { 'saghen/blink.cmp', 'williamboman/mason.nvim', 'williamboman/mason-lspconfig.nvim' },
        config = function()
            local lspconfig = require('lspconfig')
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

            local capabilities = require('blink.cmp').get_lsp_capabilities()
            capabilities.offsetEncoding = { "utf-16" } -- Forces tools to agree on coordinate math

            require('mason-lspconfig').setup({
                ensure_installed = servers,
                handlers = {
                    -- Default handler for most servers
                    function(server_name)
                        if server_name == "qmlls" then
                            lspconfig.qmlls.setup({
                                capabilities = capabilities,
                                root_dir = lspconfig.util.root_pattern(".qmlls.ini", ".git"),
                                on_init = function(client)
                                    client.server_capabilities.semanticTokensProvider = nil
                                end,
                            })
                        else
                            lspconfig[server_name].setup({ capabilities = capabilities })
                        end
                    end,
                },
            })
        end
    },
}
