-- conform.nvim is a code formatter that can be configured by filetype

return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	keys = {
		{
			"<leader>f",
			function()
				require("conform").format({ async = true })
			end,
			mode = "",
			desc = "Format buffer",
		},
	},
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			qmljs = { "qmlformat" },
			qml = { "qmlformat" },
			json = { "prettierd" },
			markdown = { "rumdl" },
		},
		format_on_save = { timeout_ms = 500 },
	},
}
