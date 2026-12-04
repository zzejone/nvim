return {
	{
		"nvim-tree/nvim-tree.lua",
		lazy = true,
		cmd = {
			"NvimTreeToggle",
			"NvimTreeOpen",
			"NvimTreeFocus",
			"NvimTreeClose",
			"NvimTreeFindFile",
		},
		init = function()
			vim.g.loaded_netrwPlugin = 1
		end,
		config = function()
			require("nvim-tree").setup()
		end,
	},
	{
		"mikavilpas/yazi.nvim",
		lazy = true,
		cmd = { "Yazi", "Yazi cwd", "Yazi toggle" },
		keys = {
			{ "<leader>wn", "<cmd>Yazi toggle<cr>", desc = "文件树" },
		},
		config = function()
			require("yazi").setup({
				open_for_directories = true,
			})
		end,
	},
}
