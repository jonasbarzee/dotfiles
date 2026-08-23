-- mini.pick is a picking utility that can be used to
-- pick many different things like files, colorschemes,
-- lsps, etc.

return {
	"echasnovski/mini.pick",
	version = false,
	cmd = "Pick",
	keys = {
		{ -- This picker is relying on ~/.ripgreprc to show all the files including hidden ones
			"<leader>p",
			"<cmd>Pick files<cr>",
			desc = "Select file (including hidden)",
		},
		{
			"<leader>b",
			"<cmd>Pick buffers<cr>",
			desc = "Select buffer",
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
