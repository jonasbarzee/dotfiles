-- nvim-autopairs is a plugin for inserting pairs of
-- symbols like () or {}, and mapping the enter key
-- to open a pair of symbols

return {
	"windwp/nvim-autopairs",
	event = "InsertEnter",
	config = true,
}
