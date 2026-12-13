-- No LSP semantic highlighting: the colorscheme is tuned for regex syntax.
vim.lsp.semantic_tokens.enable(false)

require("dark_notify").run()
require("mason").setup({ PATH = "prepend" })
require("mason-lspconfig").setup()

require("colorizer").setup({
	filetypes = {
		"css",
		"scss",
		"typescript",
		"typescript.tsx",
		"lua",
		"vim",
	},
})

require("plugins.lspsaga")
require("plugins.nvim-cmp")
require("plugins.lspconfig")
require("plugins.indent_blankline")
require("plugins.spectre")
require("plugins.conform")

require("tiny-inline-diagnostic").setup({
	preset = "powerline",
})
