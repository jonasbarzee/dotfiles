-- nvim-treesitter is a plugin to help you quickly install/compile and update parsers for building CSTs (Concrete Syntax Trees)

return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter").install({
			"lua",
			"json",
			"qmljs",
			"qmldir",
			"markdown",
			"markdown_inline",
			"html",
			"html_tags",
			"latex",
			"yaml",
		})
	end,
}
