return {
	"saghen/blink.cmp",
	lazy = false,
	priority = 100,
	version = "1.*",
	dependencies = {
		require("config.lspconfig"),
		require("config.nvim-treesitter"),
		require("config.nvim-autopairs"),
	},
	opts = {
		keymap = {
			preset = "default",
			["<C-space>"] = { "show" },
			["<Tab>"] = { "select_next", "fallback" },
			["<S-Tab>"] = { "select_prev", "fallback" },
			["<CR>"] = { "accept", "fallback" },
		},
		appearance = {
			nerd_font_variant = "mono",
		},
		completion = {
			documentation = { auto_show = true },
		},
		sources = {
			default = { "lsp", "path", "snippets", "buffer" },
		},
	},
	opts_extend = { "sources.default" },
	config = function(_, opts)
		require("blink.cmp").setup(opts)
		require("config.lsp.config").setup()
	end,
}
