return {
	"https://codeberg.org/mfussenegger/nvim-dap.git",
	dependencies = {
		"rcarriga/nvim-dap-ui",
		"nvim-neotest/nvim-nio",
		"theHamsta/nvim-dap-virtual-text",
	},
	config = function()
		require("config.dap.config").setup()
		require("config.dap.setups").setup()
	end,
}
