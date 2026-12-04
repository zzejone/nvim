return {
	{
		"zzejone/nvim-help",
		lazy = false,
		init = function()
			nvim.key.group("<leader>h", "帮助")
		end,
		keys = {
			{ "<leader>hh", "<cmd>Help<cr>", desc = "帮助" },
		},
		config = function()

require("help").setup()
		end,
	},
	{ "MeanderingProgrammer/render-markdown.nvim", lazy = false },
}
