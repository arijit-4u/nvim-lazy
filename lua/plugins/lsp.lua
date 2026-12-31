local servers = {
	-- LSPs
	-- required, can add others later on
	lua_ls = {
		settings = {
			Lua = {
				diagnostics = { globals = { "vim", "Snacks" } },
				runtime = { version = "LuaJIT" },
				workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
			},
		},
	},
	ts_ls = {},
	html = {},
	cssls = {},
	jsonls = {},
	emmet_ls = {},
}

-- We use a stack of three plugins:
-- 1. Mason: for insltalling LSPs, Formatters, Linters
-- 2. Mason-Lspconfig: manages the "gap" between mason and nvim-lspconfig
-- 3. nvim-lspconfig: supplies ready-made lsp configs
return {
	-- mason
	{
		"mason-org/mason.nvim",
		config = function()
			require("mason").setup({
				ui = {
					icons = {
						package_installed = "✓",
						package_pending = "➜",
						package_uninstalled = "✗",
					},
				},
			})
		end,
	},

	-- mason-lspconfig
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			"mason-org/mason.nvim",
			"neovim/nvim-lspconfig",
		},
		config = function()
			require("mason-lspconfig").setup({
				ensure_installed = vim.tbl_keys(servers),
				automatic_enable = false,
			})
		end,
	},

	-- nvim-lspconfig
	{
		"neovim/nvim-lspconfig",
		config = function()
			for server_name, server_opts in pairs(servers) do
				vim.lsp.config(server_name, server_opts)
				vim.lsp.enable(server_name)
			end

			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
				callback = function(args)
					vim.keymap.set(
						"n",
						"gd",
						vim.lsp.buf.definition,
						{ buffer = args.buf, desc = "LSP: Go to definition" }
					)
					vim.keymap.set(
						"n",
						"gD",
						vim.lsp.buf.declaration,
						{ buffer = args.buf, desc = "LSP: Go to declaration" }
					)
					vim.keymap.set(
						"n",
						"<leader>cd",
						vim.diagnostic.open_float,
						{ buffer = args.buf, desc = "LSP: Open diagnostics" }
					)
				end,
			})

			vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic location list" })

			vim.diagnostic.config({
				severity_sort = true,
				signs = {
					text = {
						[vim.diagnostic.severity.ERROR] = "\u{f057}",
						[vim.diagnostic.severity.WARN] = "\u{f071}",
						[vim.diagnostic.severity.HINT] = "\u{f032a}",
						[vim.diagnostic.severity.INFO] = "\u{f05a}",
					},
				},
			})
		end,
	},
}
