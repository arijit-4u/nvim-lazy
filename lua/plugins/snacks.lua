return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		-- 1. Statuscolumn
		statuscolumn = {
			enabled = true,
			left = { "mark", "sign" }, -- Bookmarks & diagnostics on the left
			right = { "fold", "git" }, -- Folds & GitSigns on the right
			folds = { open = false, git_hl = false },
			git = { patterns = { "GitSign", "MiniDiffSign" } },
		},

		-- 2. Picker (Replaces Telescope & overrides vim.ui.select)
		picker = {
			enabled = true,
			ui_select = true, -- Use Snacks UI for native LSP code actions & selections
			sources = {
				files = { hidden = true }, -- Show hidden files (dotfiles)
				grep = { hidden = true },
			},
			win = {
				input = {
					keys = {
						-- Close picker with single Esc in normal/insert mode
						["<Esc>"] = { "close", mode = { "n", "i" } },
					},
				},
			},
		},

		-- 3. Explorer (Replaces Neo-tree / Nvim-tree)
		explorer = {
			enabled = true,
			replace_netrw = true, -- Open snacks explorer instead of default netrw
		},

		-- 4. Dashboard (Replaces Alpha / Dashboard-nvim)
		dashboard = {
			enabled = true,
			sections = {
				{ section = "header" },
				{ section = "keys", gap = 1, padding = 1 },
				{ section = "recent_files", title = "Recent Files", indent = 2, padding = 1 },
				{ section = "projects", title = "Projects", indent = 2, padding = 1 },
				{ section = "startup" },
			},
		},

		-- 5. Notifier (Replaces nvim-notify)
		notifier = {
			enabled = true,
			timeout = 3000, -- Notification duration in ms
			style = "compact", -- Options: "compact", "fancy", "minimal"
		},
	},

	-- Essential Keybindings (Preserves native Neovim LSP defaults)
	keys = {
		-- Picker & Explorer
		{
			"<leader><space>",
			function()
				Snacks.picker.smart()
			end,
			desc = "Smart Find Files",
		},
		{
			"<leader>ff",
			function()
				Snacks.picker.files()
			end,
			desc = "Find Files",
		},
		{
			"<leader>fg",
			function()
				Snacks.picker.grep()
			end,
			desc = "Live Grep",
		},
		{
			"<leader>fb",
			function()
				Snacks.picker.buffers()
			end,
			desc = "Buffers",
		},
		{
			"<leader>fh",
			function()
				Snacks.picker.help()
			end,
			desc = "Help Pages",
		},
		{
			"<leader>e",
			function()
				Snacks.explorer()
			end,
			desc = "Toggle File Explorer",
		},

		-- Git via Picker
		{
			"<leader>gs",
			function()
				Snacks.picker.git_status()
			end,
			desc = "Git Status",
		},

		-- Notifier
		{
			"<leader>un",
			function()
				Snacks.notifier.hide()
			end,
			desc = "Dismiss All Notifications",
		},
		{
			"<leader>nh",
			function()
				Snacks.notifier.show_history()
			end,
			desc = "Notification History",
		},
	},
}
