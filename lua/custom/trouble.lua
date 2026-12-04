return {
	{
		"folke/trouble.nvim",
		lazy = true,
		cmd = "Trouble",
		init = function()
			nvim.key.group("<leader>x", "诊断")
		end,
		keys = {
			{ "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "诊断" },
			{ "<leader>xQ", "<cmd>Trouble qflist toggle<cr>", desc = "诊断列表" },
			{
				"<leader>xe",
				"<cmd>Trouble diagnostics toggle filter.severity=vim.diagnostic.severity.ERROR filter.buf=0 win.position=right<cr>",
				desc = "当前文件诊断",
			},
			{
				"<leader>xa",
				"<cmd>Trouble diagnostics toggle filter.buf=0 win.position=right<cr>",
				desc = "项目诊断",
			},
		},
		config = function()

require("trouble").setup({})
		end,
	},
}
