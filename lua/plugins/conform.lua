local web = { "biome-check", "prettierd", "prettier", stop_after_first = true }

require("conform").setup({
	formatters = {
		-- On stdin Biome doesn't load the Tailwind theme, so it sorts the theme's own classes
		-- as unknown and fights `biome check` run on the files.
		["biome-check"] = {
			require_cwd = true,
			stdin = false,
			args = { "check", "--write", "$FILENAME" },
		},
	},
	format_on_save = {
		-- These options will be passed to conform.format()
		timeout_ms = 2500,
		lsp_format = "fallback",
	},
	formatters_by_ft = {
		lua = { "stylua" },
		-- Conform will run multiple formatters sequentially
		-- python = { "isort", "black" },
		-- You can customize some of the format options for the filetype (:help conform.format)
		-- rust = { "rustfmt", lsp_format = "fallback" },
		-- Conform will run the first available formatter
		markdown = web,
		javascript = web,
		typescript = web,
		typescriptreact = web,
		json = web,
		scss = web,
		css = web,
	},
})
