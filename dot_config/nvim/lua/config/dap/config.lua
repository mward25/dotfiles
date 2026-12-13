return {
	setup = function()
		local dap = require("dap")
		local dapui = require("dapui")

		dapui.setup()
		require("nvim-dap-virtual-text").setup()

		dap.listeners.after.event_initialized["dapui_config"] = function()
			dapui.open()
		end
		dap.listeners.before.event_terminated["dapui_config"] = function()
			dapui.close()
		end
		dap.listeners.before.event_exited["dapui_config"] = function()
			dapui.close()
		end

		-- Native adapters (installed system debuggers)
		dap.adapters.gdb = {
			type = "executable",
			command = "gdb",
			args = { "--interpreter=dap", "--eval-command", "set print pretty on" },
		}

		dap.adapters.lldb = {
			type = "executable",
			command = "lldb-dap",
			args = {},
		}

		-- Go — delve (extra/delve)
		dap.adapters.delve = {
			type = "server",
			port = "${port}",
			executable = {
				command = "dlv",
				args = { "dap", "-l", "127.0.0.1:${port}" },
			},
		}

		-- Python — debugpy (extra/python-debugpy)
		dap.adapters.python = {
			type = "executable",
			command = "python3",
			args = { "-m", "debugpy.adapter" },
		}

		-- Ruby — ruby-debug (already installed, /usr/bin/rdbg)
		dap.adapters.ruby = {
			type = "executable",
			command = "rdbg",
			args = { "--command", "--open", "--stop-at-entry", "-" },
		}

		-- Keymaps
		vim.keymap.set("n", "<leader>dc", dap.continue, { desc = "DAP: Continue / Init" })
		vim.keymap.set("n", "<leader>dN", "<cmd>DapNew<CR>", { desc = "DAP: New session" })
		vim.keymap.set("n", "<leader>da", function()
			local program = vim.fn.input("Program: ", vim.fn.getcwd() .. "/", "file")
			local args_str = vim.fn.input("Args: ")
			local filetype = vim.bo.filetype
			local configs = dap.configurations[filetype] or {}
			local adapter_type

			-- Find the first adapter type from existing configs
			for _, cfg in ipairs(configs) do
				if cfg.type then
					adapter_type = cfg.type
					break
				end
			end

			-- Fallback: try to infer from filetype
			if not adapter_type then
				local fallback = {
					rust = "lldb",
					c = "gdb",
					cpp = "gdb",
					go = "delve",
					python = "python",
					ruby = "ruby",
					javascript = "pwa-node",
					typescript = "pwa-node",
					php = "php",
					sh = "bashdb",
					kotlin = "kotlin",
					cs = "coreclr",
				}
				adapter_type = fallback[filetype]
			end

			-- Last resort: ask the user
			if not adapter_type then
				adapter_type = vim.fn.input("Adapter type: ")
			end

			dap.run({
				type = adapter_type,
				request = "launch",
				name = "Quick args run",
				program = program,
				args = vim.split(args_str, " "),
				cwd = vim.fn.getcwd(),
			})
		end, { desc = "DAP: Run with args (quick)" })
		vim.keymap.set("n", "<leader>dn", dap.step_over, { desc = "DAP: Step Over" })
		vim.keymap.set("n", "<leader>ds", dap.step_into, { desc = "DAP: Step Into" })
		vim.keymap.set("n", "<leader>do", dap.step_out, { desc = "DAP: Step Out" })
		vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "DAP: Toggle Breakpoint" })
		vim.keymap.set("n", "<leader>dB", function()
			dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
		end, { desc = "DAP: Conditional Breakpoint" })
		vim.keymap.set("n", "<leader>dr", dap.repl.open, { desc = "DAP: Open REPL" })
		vim.keymap.set("n", "<leader>dl", dap.run_last, { desc = "DAP: Run Last" })
		vim.keymap.set("n", "<leader>du", dapui.toggle, { desc = "DAP: Toggle UI" })
	end,
}
