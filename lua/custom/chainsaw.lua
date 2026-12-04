return {
	{
		"chrisgrieser/nvim-chainsaw",
		lazy = true,
		init = function()
			nvim.key.group("<leader>ll", "变量打印")
		end,
		keys = {
			{ "<leader>llv", "<cmd>Chainsaw variableLog<cr>", desc = "log variable" },
			{ "<leader>llo", "<cmd>Chainsaw objectLog<cr>", desc = "log objectLog" },
			{ "<leader>llt", "<cmd>Chainsaw typeLog<cr>", desc = "log type" },
			{ "<leader>lla", "<cmd>Chainsaw assertLog<cr>", desc = "log assert" },
			{ "<leader>lle", "<cmd>Chainsaw emojiLog<cr>", desc = "log emoji" },
			{ "<leader>lls", "<cmd>Chainsaw soundLog<cr>", desc = "log sound" },
			{ "<leader>llm", "<cmd>Chainsaw messageLog<cr>", desc = "log message" },
			{ "<leader>llc", "<cmd>Chainsaw clearLog<cr>", desc = "log clear" },
			{ "<leader>llr", "<cmd>Chainsaw removeLogs<cr>", mode = { "n", "v" }, desc = "log remove" },
		},
		config = function()

require("chainsaw").setup({
	logStatements = {
		variableLog = {
			javascript = 'console.info("{{marker}} {{lnum}} {{var}}:", {{var}});',
		},
		-- the same for the other log statement operations
	},
})
		end,
	},
}
