-- nvim-lint is a plugin for using dedicated linting in files that may not have linting builtin to the language server

return {
	"mfussenegger/nvim-lint",
	event = {
		"BufReadPre",
		"BufNewFile",
		"BufWritePost",
	},
	config = function()
		local linter = require("lint")

		linter.linters_by_ft = {
			sh = { "shellcheck" },
			bash = { "shellcheck" },
			txt = { "misspell" },
			python = { "mypy" },
		}

		local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })
		vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
			group = lint_augroup,
			callback = function()
				if vim.bo.buftype == "" then
					linter.try_lint()
				end
			end,
		})

		vim.keymap.set("n", "<leader>l", function()
			linter.try_lint()
		end, { desc = "Lint Current File" })
	end,
}
