require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls", "hyprls" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers 
