-- 1
vim.pack.add({
	"https://github.com/navarasu/onedark.nvim",
})

require('onedark').setup {
    style = 'warmer'
}

require('onedark').load()

-- 2
vim.pack.add({
    { src = "https://github.com/mason-org/mason.nvim" },
})

require("mason").setup({})

-- 3
vim.pack.add({
	{ src = "https://github.com/mason-org/mason-lspconfig.nvim" },
})

require("mason-lspconfig").setup({
	-- Список серверов, которые Mason будет устанавливать автоматически
	ensure_installed = {
		"lua_ls"
	},

	-- Автоматически включать установленные серверы
	automatic_installation = true,

	-- Обработчик: при установке сервера сразу вызывать lspconfig.setup
	handlers = {
		function(server_name)
			require("lspconfig")[server_name].setup({})
		end
	},
})

-- 4
vim.pack.add({
    { src = "https://github.com/nvim-lualine/lualine.nvim" },
})

require('lualine').setup()
