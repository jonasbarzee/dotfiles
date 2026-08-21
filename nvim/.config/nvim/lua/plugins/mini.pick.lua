-- mini.pick is a picking utility that can be used to
-- pick many different things like files, colorschemes,
-- lsps, etc.

return {
	"echasnovski/mini.pick",
	version = false,
	cmd = "Pick",
	keys = {
		{
			"<leader>p",
			"<cmd>Pick files<cr>",
			desc = "Select a file",
		},
		{
			"<leader>h",
			"<cmd>Pick help<cr>",
			desc = "Select a help entry",
		},
		{
			"<leader>g",
			"<cmd>Pick grep_live<cr>",
			desc = "Live grep",
		},
	},
	opts = {},
}
