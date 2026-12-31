return {
	"luukvbaal/statuscol.nvim",

	config = function()
		local builtin = require("statuscol.builtin")

		require("statuscol").setup({
			segments = {
				-- 1. Git hunk signs
				{
					sign = {
						namespace = { "gitsigns" },
						maxwidth = 1,
						colwidth = 1,
						auto = false,
						wrap = true,
					},
					click = "v:lua.ScSa",
				},

				-- Gap
				{ text = { " " } },

				-- 2. Diagnostic signs
				{
					sign = {
						namespace = { ".*diagnostic[/%.]signs$" },
						maxwidth = 1,
						colwidth = 2,
						auto = false,
					},
					click = "v:lua.ScSa",
				},

				-- Gap
				{ text = { " " } },

				-- 3. Line numbers
				{
					text = { builtin.lnumfunc, " " },
					click = "v:lua.ScLa",
				},
			},
		})
	end,
}
