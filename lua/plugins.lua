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
    { src = "https://github.com/nvim-lualine/lualine.nvim" },
})

require('lualine').setup()
