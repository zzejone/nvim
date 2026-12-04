return {
	-- 快速跳转到任意位置
	{
		"folke/flash.nvim",
		lazy = true,
		keys = {
			{
				"s",
				function()
					require("flash").jump()
				end,
				mode = { "n", "x", "o" },
				desc = "Flash",
			},
			{
				"S",
				function()
					require("flash").treesitter()
				end,
				mode = { "n", "x", "o" },
				desc = "Flash Treesitter",
			},
		},
		config = function()

require("flash").setup()

require("help").add(
	"跳转",
	[[
s buffer内快速跳转
S treesitter快速跳转
]]
)
		end,
	},
}
