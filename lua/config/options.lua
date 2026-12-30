local opt = vim.opt
opt.number = true                             -- absolute line numbers
opt.relativenumber = true                     -- relative line numbers

opt.expandtab = true                          -- expand tabs to spaces
opt.tabstop = 2                               -- one tab is equals to 2 space characters
opt.softtabstop = 2                           -- create soft tabstops, separated by 2 columns
opt.shiftwidth = 2                            -- each level of (auto)indentation is made up of 2 columns

opt.laststatus = 2                            -- always show a statusline per window (3 = single global statusline)
opt.winborder = "rounded"                     -- border style of floating windows is rounded
opt.signcolumn = "yes"                        -- always show the signcolumn
opt.cursorline = true                         -- highlight the current line
opt.showmatch = true                          -- highlights matching brackets

opt.completeopt = "menuone,noinsert,noselect" -- completion options

opt.foldlevel = 99                            -- start with all folds open


opt.splitbelow = true               -- splitting a window will put the new one below the current
opt.splitright = true               -- splitting a window will put the new one right the current

opt.termguicolors = true            -- enable 24-bit color support

opt.mouse = "a"                     -- enable mouse support
opt.clipboard:append("unnamedplus") -- use system clipboard
