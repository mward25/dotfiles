-- DAP adapters to auto-install via Mason.
-- System debuggers used where available in Arch repos:
--   gdb, lldb-dap (already installed)
--   delve (extra/delve) -> Go
--   python-debugpy (extra/python-debugpy) -> Python
--   ruby-debug (already installed, /usr/bin/rdbg) -> Ruby
-- Only these need Mason since no Arch package exists:
return {
	"js",      -- JS/TS (vscode-js-debug)
	"php",     -- PHP (vscode-php-debug)
	"bash",    -- Bash (bash-debug-adapter)
	"kotlin",  -- Kotlin (kotlin-debug-adapter)
	"coreclr", -- .NET (netcoredbg)
}
