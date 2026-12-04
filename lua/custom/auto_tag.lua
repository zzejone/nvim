return {
	{ "nvim-treesitter/nvim-treesitter" },
	{
		"windwp/nvim-ts-autotag",
		lazy = true,
		event = "InsertEnter",
		config = function()

require("nvim-ts-autotag").setup({
	filetypes = {
		"html",
		"vue",
		"javascript",
		"javascriptreact",
		"typescript",
		"typescriptreact",
	},
})
		end,
	},
}
