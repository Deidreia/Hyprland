vim.g.base46_cache = vim.fn.stdpath "data" .. "/base46/"
vim.g.mapleader = " "

-- bootstrap lazy and all plugins
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system { "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath }
end

vim.opt.rtp:prepend(lazypath)

-- Put lazy into the runtime path of neovim for the "require" below
local lazy_config = require "configs.lazy"

-- load plugins
require("lazy").setup({
  {
    "NvChad/NvChad",
    lazy = false,
    branch = "v2.5",
    import = "nvchad.plugins",
  },

  { import = "plugins" },
}, lazy_config)

-- load theme
dofile(vim.g.base46_cache .. "defaults")
dofile(vim.g.base46_cache .. "statusline")

require "options"
require "autocmds"

vim.schedule(function()
  require "mappings"
end)


-- Custom stuff below this line
vim.opt.colorcolumn = "100"
-- set colorcolum=100
vim.api.nvim_set_hl(0, "ColorColumn", {bg = "#2c323c" })

-- Point to LSP server
vim.lsp.config('pyright', {
  cmd = { '~/.local/share/nvim/mason/bin/pyright-langserver', '--stdio' },
})

-- Enable LSP
vim.lsp.enable("pyright")

-- Point the LSP to the hyprland folder
vim.lsp.config("lua_ls", {
  root_markers = { "~/.config/hypr", ".luarc.json" },
})

-- Show LSP info on mouse hover

