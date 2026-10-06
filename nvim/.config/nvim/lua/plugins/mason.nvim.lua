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

				-- shell script
				"shellcheck", -- linter

				-- python
				"basedpyright", --language server protocol
				"ruff", -- formatter
				"mypy", -- linter
				"pytest-language-server", -- lsp for pytest

				-- typst
				"tinymist", -- language server protocol
				"typstyle", -- formatter

				-- c++
				"clangd",
			},
		})
	end,
}
