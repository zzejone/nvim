return {
	{
		"chrisgrieser/nvim-scissors",
		lazy = true,
		init = function()
			nvim.key.group("<leader>sp", "snippet handle")
		end,
		keys = {
			{
				"<leader>spe",
				function()
					require("scissors").editSnippet()
				end,
				desc = "Snippet: Edit",
			},
			{
				"<leader>spa",
				function()
					require("scissors").addNewSnippet()
				end,
				mode = { "n", "x" }, -- when used in visual mode, prefills the selection as snippet body
				desc = "Snippet: Add",
			},
		},
		config = function()

require("scissors").setup({
	snippetDir = vim.fn.stdpath("config") .. "/snippets",
})
		end,
	},
}
