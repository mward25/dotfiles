return {
	setup = function()
		local dap = require("dap")

		-- C / C++ — installed gdb
		local cpp_config = {
			{
				name = "Launch (gdb)",
				type = "gdb",
				request = "launch",
				program = function()
					return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
				end,
				cwd = "${workspaceFolder}",
				stopOnEntry = false,
			},
		}
		dap.configurations.c = cpp_config
		dap.configurations.cpp = cpp_config

		-- Rust — installed lldb-dap
		dap.configurations.rust = {
			{
				name = "Launch (lldb)",
				type = "lldb",
				request = "launch",
				program = function()
					return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/target/debug/", "file")
				end,
				cwd = "${workspaceFolder}",
				stopOnEntry = false,
			},
		}

		-- Go — delve (extra/delve)
		dap.configurations.go = {
			{
				name = "Debug",
				type = "delve",
				request = "launch",
				program = "${file}",
			},
		}

		-- Python — debugpy (extra/python-debugpy)
		dap.configurations.python = {
			{
				name = "Launch file",
				type = "python",
				request = "launch",
				program = "${file}",
				pythonPath = function()
					return "python3"
				end,
			},
		}

		-- JavaScript / TypeScript — js-debug-adapter (Mason)
		local js_config = {
			{
				name = "Launch file",
				type = "pwa-node",
				request = "launch",
				program = "${file}",
				cwd = vim.fn.getcwd(),
				sourceMaps = true,
				protocol = "inspector",
				console = "integratedTerminal",
			},
		}
		dap.configurations.javascript = js_config
		dap.configurations.typescript = js_config

		-- PHP — php-debug-adapter (Mason)
		dap.configurations.php = {
			{
				name = "Listen for Xdebug",
				type = "php",
				request = "launch",
				port = 9003,
			},
		}

		-- Bash — bash-debug-adapter (Mason)
		dap.configurations.sh = {
			{
				name = "Launch Bash script",
				type = "bashdb",
				request = "launch",
				program = "${file}",
				args = {},
				env = {},
				terminalKind = "integrated",
			},
		}

		-- Kotlin — kotlin-debug-adapter (Mason)
		dap.configurations.kotlin = {
			{
				name = "Kotlin Launch",
				type = "kotlin",
				request = "launch",
				projectRoot = "${workspaceFolder}",
				mainClass = function()
					return vim.fn.input("Path to main: ")
				end,
			},
		}

		-- C# / .NET — coreclr (Mason)
		dap.configurations.cs = {
			{
				name = "Launch .NET",
				type = "coreclr",
				request = "launch",
				program = function()
					return vim.fn.input("Path to DLL: ", vim.fn.getcwd() .. "/bin/Debug/", "file")
				end,
			},
		}

		-- Ruby — ruby-debug (already installed, /usr/bin/rdbg)
		dap.configurations.ruby = {
			{
				name = "Debug",
				type = "ruby",
				request = "launch",
				program = "${file}",
			},
		}
	end,
}
