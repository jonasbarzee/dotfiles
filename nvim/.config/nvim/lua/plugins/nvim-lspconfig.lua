-- nvim-lspconfig takes care of boilerplate code and enables the language servers using the vim.lsp API under the hood
-- it can be replaced by just using the built in vim.lsp API and writing it yourself

return {
	"neovim/nvim-lspconfig",
	dependencies = {
		"mason-org/mason.nvim",
		"mason-org/mason-lspconfig.nvim",
		"saghen/blink.cmp",
	},
	release = "2.*",
	config = function()
		local nvim_lspconfig = require("lspconfig")
		local autocomplete_capabilities = require("blink.cmp").get_lsp_capabilities()

		-- manually enable servers that are installed on your system here
		vim.lsp.config("qml-language-server", {
			cmd = { "qml-language-server" },
			filetypes = { "qml" },
			root_markers = { { "qmldir", "shell.qml" }, ".git" },
		})
		vim.lsp.enable("qml-language-server")

		-- enables servers installed by Mason
		require("mason-lspconfig").setup({
			handlers = {
				function(language_server)
					nvim_lspconfig[language_server].setup({ capabilities = autocomplete_capabilities })
				end,
			},
		})
	end,
}
