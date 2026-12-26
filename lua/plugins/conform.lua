return {
	{
		"stevearc/conform.nvim",
		cmd = { "ConformInfo" },
		keys = {
			{
				"<Leader>cf",
				function()
					require("conform").format({ async = true, lsp_format = "fallback" })
				end,
				mode = { "n", "v" },
				desc = "Format buffer (conform)",
			},
		},
		opts = {
			log_level = vim.log.levels.DEBUG,
			formatters_by_ft = {
				bash = { "shfmt" },
				html = { "djlint" },
				htmldjango = { "djlint" },
				jinja = { "djlint" },
				json = { "jq" },
				lua = { "stylua" },
				markdown = { "markdownlint" },
				sh = { "shfmt" },
				tf = { "tofu", "terraform", stop_after_first = true },
				toml = { "tombi" },
			},
			-- format-on-save disabled per user preference
			format_on_save = false,
			formatters = {
				terraform = {
					command = "terraform",
					args = { "fmt", "-list=false", "$FILENAME" },
				},
				tofu = {
					command = "tofu",
					args = { "fmt", "-list=false", "$FILENAME" },
				},
			},
		},
	},
}
