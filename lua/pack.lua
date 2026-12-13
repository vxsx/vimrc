-- Plugins, managed by nvim's built-in vim.pack (:h vim.pack).
--
--   :packupdate              fetch updates, review them, :w to apply (:q to cancel)
--   :packupdate ++lockfile   sync plugins to the committed lockfile
--   :packdel ++all           delete installed plugins no longer listed here
--   :checkhealth vim.pack
--
-- Plugins are installed in ~/.local/share/nvim/site/pack/core/opt. The lockfile
-- lives in this repo: commit it, and `git checkout` it to roll back an update.
-- The colorscheme is not a plugin: ~/.vim/colors/solarized8.vim comes from
-- github.com/vxsx/vim-solarized8, with local tweaks.

vim.o.packlockfile = vim.fn.expand("~/.vim/nvim-pack-lock.json")

local function gh(repo)
	return "https://github.com/" .. repo
end

vim.pack.add({
	-- UI
	gh("vim-airline/vim-airline"),
	gh("vim-airline/vim-airline-themes"),
	gh("edkolev/tmuxline.vim"),
	gh("regedarek/ZoomWin"),
	gh("lukas-reineke/indent-blankline.nvim"),
	gh("cormacrelf/dark-notify"),
	gh("christoomey/vim-tmux-navigator"),

	-- Syntax
	gh("cakebaker/scss-syntax.vim"),
	gh("hail2u/vim-css3-syntax"),
	gh("pangloss/vim-javascript"),
	gh("mxw/vim-jsx"),
	gh("leafgarland/typescript-vim"),
	gh("ianks/vim-tsx"),
	gh("jxnblk/vim-mdx-js"),
	gh("evanleck/vim-svelte"),
	gh("prisma/vim-prisma"),

	-- Git
	gh("tpope/vim-fugitive"),

	-- Navigation
	gh("ctrlpvim/ctrlp.vim"),
	gh("mileszs/ack.vim"),

	-- Snippets (snipmate format, loaded by LuaSnip)
	gh("vxsx/vim-snippets"),

	-- Editing
	gh("michaeljsmith/vim-indent-object"),
	gh("Valloric/MatchTagAlways"),
	gh("wellle/targets.vim"),

	-- LSP / completion / formatting
	gh("neovim/nvim-lspconfig"),
	gh("glepnir/lspsaga.nvim"),
	gh("williamboman/mason.nvim"),
	gh("williamboman/mason-lspconfig.nvim"),
	gh("hrsh7th/nvim-cmp"),
	gh("hrsh7th/cmp-nvim-lsp"),
	gh("hrsh7th/cmp-buffer"),
	gh("saadparwaiz1/cmp_luasnip"),
	gh("L3MON4D3/LuaSnip"),
	gh("catgoose/nvim-colorizer.lua"),
	gh("nvim-lua/plenary.nvim"), -- dependency of spectre
	gh("windwp/nvim-spectre"), -- find and replace
	gh("stevearc/conform.nvim"),
	gh("rachartier/tiny-inline-diagnostic.nvim"),
})
