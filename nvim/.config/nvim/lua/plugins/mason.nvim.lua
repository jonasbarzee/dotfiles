-- mason is a portable package manager for installing
-- LSP/DAP servers, linters, and formatters

return {
	"mason-org/mason.nvim",
	dependencies = {
		"WhoIsSethDaniel/mason-tool-installer.nvim",
	},
	config = function()
		require("mason").setup()
		require("mason-tool-installer").setup({
			ensure_installed = {
				-- lua
				"lua-language-server", -- language server protocol
				"stylua", -- formatter
				"luacheck", -- linter

				-- json
				"jsonls", -- language server protocol
				"prettierd", -- formatter
				"jsonlint", -- linter

				-- markdown
				"rumdl", -- lsp, formatter, linter

				-- qml
				"qmlls", -- language server protocol

				-- spell checking
				"misspell",

				-- shell script
				"shellcheck", -- linter
			},
		})
	end,
}
