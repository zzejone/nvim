return {
	{
		"LudoPinelli/comment-box.nvim",
		lazy = true,
		init = function()
			nvim.key.group("<leader>cb", "注释块")
		end,
		keys = {
			{ "<leader>cbb", "<cmd>CBllbox10<cr>", mode = { "n", "v" }, desc = "comment box block" },
			{ "<leader>cbt", "<cmd>CBllline6<cr>", desc = "comment box title" },
			{ "<leader>cbj", "<cmd>CBllline6<cr>dd0i//<esc>jdd", desc = "注释后删除上下两行" },
			{ "<leader>cbc", "<cmd>CBcatalog<cr>", desc = "comment box category" },
		},
		config = function()

require("comment-box").setup({
	comment_style = "auto",
	outer_blank_lines_above = true,
})
		end,
	},
}
