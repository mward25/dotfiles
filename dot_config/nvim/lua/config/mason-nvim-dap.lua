return {
	"jay-babu/mason-nvim-dap.nvim",
	dependencies = {
		require("config.mason"),
		require("config.dap"),
	},
	opts = {
		ensure_installed = require("config.dap.adapters"),
		automatic_installation = true,
		handlers = {},
	},
}
