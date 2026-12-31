-- Some packages (e.g. nvim-treesitter) need a C compiler. We force Neovim to use gcc, not cl.exe.
vim.env.CC = "gcc"

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.lazy")

vim.cmd.colorscheme("catppuccin-mocha")
