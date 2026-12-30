-- Some packages (e.g. nvim-treesitter) need a C compiler. We force Neovim to use gcc, not cl.exe.
vim.env.CC = "gcc"

require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.lazy")
