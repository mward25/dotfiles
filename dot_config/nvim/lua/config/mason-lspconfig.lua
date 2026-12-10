return {
	"mason-org/mason-lspconfig.nvim",
	dependencies = {
		require("config.mason"),
		require("config.lspconfig"),
	},
	opts = {
		automatic_enable = true
	}
}
