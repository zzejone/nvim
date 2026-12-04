-- 代码大纲

return {
	{ "nvim-treesitter/nvim-treesitter" },
	{ "nvim-tree/nvim-web-devicons" },
	{
		"stevearc/aerial.nvim",
		lazy = true,
		cmd = "AerialNavToggle",
		init = function()
			nvim.key.group("<leader>w", "大纲")
		end,
		keys = {
			{ "<leader>wo", "<cmd>AerialNavToggle<CR>", desc = "代码大纲" },
		},
		config = function()

require("aerial").setup({})
		end,
	},
}
