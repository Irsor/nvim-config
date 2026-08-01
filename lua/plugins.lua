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

-- 5
vim.pack.add({
    { src = "https://github.com/ibhagwan/fzf-lua" },
})

local actions = require('fzf-lua.actions')
require('fzf-lua').setup({
    winopts = { backdrop = 85 },
    keymap = {
        builtin = {
            ["<C-f>"] = "preview-page-down",
            ["<C-b>"] = "preview-page-up",
            ["<C-p>"] = "toggle-preview",
        },
        fzf = {
            ["ctrl-a"] = "toggle-all",
            ["ctrl-t"] = "first",
            ["ctrl-g"] = "last",
            ["ctrl-d"] = "half-page-down",
            ["ctrl-u"] = "half-page-up",
        }
    },
    actions = {
        files = {
            ["ctrl-q"] = actions.file_sel_to_qf,
            ["ctrl-n"] = actions.toggle_ignore,
            ["ctrl-h"] = actions.toggle_hidden,
            ["enter"]  = actions.file_edit_or_qf,
        }
    }
})
