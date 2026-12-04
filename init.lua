-- 快捷键注册
local key = require("core.key")
_G.nvim = {
	key = key,
}

-- 插件管理：lazy.nvim bootstrap
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--branch=stable",
		"https://github.com/folke/lazy.nvim.git",
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

require("core")

require("lazy").setup({
	{ import = "base.plugins" },
	{ import = "custom" },
	{ import = "base.post" },
})

require("base.lsp")
