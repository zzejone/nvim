return {
	{
		"shushtain/incselect.nvim",
		lazy = true,
		keys = {
			{
				"<CR>",
				function()
					require("incselect").init()
				end,
			},
			{
				"<CR>",
				function()
					require("incselect").parent()
				end,
				mode = "x",
			},
			{
				"<S-CR>",
				function()
					require("incselect").child()
				end,
				mode = "x",
			},
			{
				"<Tab>",
				function()
					require("incselect").next()
				end,
				mode = "x",
			},
			{
				"<S-Tab>",
				function()
					require("incselect").prev()
				end,
				mode = "x",
			},
			{
				"<M-CR>",
				function()
					require("incselect").undo()
				end,
				mode = "x",
			},
		},
	},
}
