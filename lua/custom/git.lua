return {
	{ "nvim-lua/plenary.nvim" },
	{
		"kdheepak/lazygit.nvim",
		lazy = true,
		cmd = "LazyGit",
		init = function()
			nvim.key.group("<leader>g", "git")
		end,
		keys = {
			{ "<leader>gg", "<cmd>LazyGit<cr>", desc = "LazyGit" },
		},
	},
}
