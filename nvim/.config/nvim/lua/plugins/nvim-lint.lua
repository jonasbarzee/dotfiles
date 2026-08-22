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

		-- Custom linter definition for qmllint
		linter.linters.qmllint = {
			name = "qmllint",
			cmd = "qmllint",
			stdin = false,
			append_fname = true,
			args = {},
			stream = "both",
			ignore_exitcode = true,
			parser = require("lint.parser").from_errorformat("%f:%l:%c: %t%*[^:]: %m", {
				source = "qmllint",
				severities = {
					e = vim.diagnostic.severity.ERROR,
					w = vim.diagnostic.severity.WARN,
					i = vim.diagnostic.severity.INFO,
				},
			}),
		}

		linter.linters_by_ft = {
			sh = { "shellcheck" },
			bash = { "shellcheck" },
			qmljs = { "qmllint" },
			qml = { "qmllint" },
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
