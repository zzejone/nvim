return {
	{
		"folke/which-key.nvim",
		lazy = false,
		config = function()

require("which-key").setup({
	delay = 10,

	icons = {
		mappings = vim.g.have_nerd_font,
	},

	preset = "helix",
})

local key = nvim.key
key.setup(function(spec)
	require("which-key").add(spec)
end)
		end,
	},
}
