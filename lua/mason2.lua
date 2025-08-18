-- Ensure mason is loaded before mason-lspconfig
vim.g.mason_python_path = "C:\\Users\\E08802\\AppData\\Local\\Microsoft\\WindowsApps\\"
local status_mason, mason = pcall(require, "mason")
if not status_mason then
	vim.notify("Mason is not installed!", vim.log.levels.ERROR)
	return
end

local status_mason_lspconfig, mason_lspconfig = pcall(require, "mason-lspconfig")
if not status_mason_lspconfig then
	vim.notify("mason-lspconfig is not installed!", vim.log.levels.ERROR)
	return
end

-- Now you can safely require lspconfig
local status_lspconfig, lspconfig = pcall(require, "lspconfig")
if not status_lspconfig then
	vim.notify("nvim-lspconfig is not installed!", vim.log.levels.ERROR)
	return
end
python_path = "C:\\Users\\E08802\\AppData\\Local\\Programs\\Python\\Python312\\python.exe"

-- Set up mason
mason.setup({
	PATH = "C:\\Users\\E08802\\AppData\\Local\\Programs\\Python\\Python312\\python.exe",
})
lspconfig.pyright.setup({
	cmd = { "pyright", "--stdio" },
	settings = {
		python = {
			analysis = {
				typeCheckingMode = "basic",
			},
		},
	},
})
-- Set up mason-lspconfig
mason_lspconfig.setup({
	ensure_installed = { "lua_ls", "ruff", "pyright", "ts_ls" },
	automatic_installation = true,
})

-- Set up LSP servers
local servers = { "lua_ls", "ruff", "pyright", "ts_ls" }
for _, server in ipairs(servers) do
	lspconfig[server].setup({})
end
