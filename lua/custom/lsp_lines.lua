return {
	{
		"https://git.sr.ht/~whynothugo/lsp_lines.nvim",
		lazy = true,
		keys = {
			{
				"<leader>Tl",
				function()
					require("lsp_lines").toggle()
				end,
				desc = "Toggle lsp_lines",
			},
		},
		config = function()

require("lsp_lines").setup()
-- vim.diagnostic.config({ virtual_lines = true })
		end,
	},
}
