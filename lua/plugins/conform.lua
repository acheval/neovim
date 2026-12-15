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
            formatters_by_ft = {
                lua = { "stylua" },
                sh = { "shfmt" },
                bash = { "shfmt" },
                markdown = { "markdownlint" },
                html = { "djlint" },
                htmldjango = { "djlint" },
                jinja = { "djlint" },
                json = { "jq" },
                toml = { "tombi" },
            },
            -- format-on-save disabled per user preference
            format_on_save = false,
        },
    },
}
