return {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
        "HiPhish/jinja.vim",
        "mason.nvim",
        "mason-org/mason-lspconfig.nvim",
        "saghen/blink.cmp",
    },
    config = function()
        vim.lsp.config('*', {
            capabilities = require('blink.cmp').get_lsp_capabilities(),
        })
        -- Custom config for yaml-language-server (yamlls)
        vim.lsp.config('yamlls', {
            settings = {
                yaml = {
                    customTags = {
                        "!reference sequence",
                    },
                    validate = true,
                },
            },
        })
        vim.lsp.config('tflint', {
            filetypes = {
                "tf",
                "terraform",
            },
        })
        vim.lsp.config('terraform-ls', {
            filetypes = {
                "tf",
                "terraform",
            }
        })
        -- Custom config for jinja-lsp (jinja_lsp)
        vim.lsp.config('jinja_lsp', {
            filetypes = {
                "yaml.jinja",
                "sh.jinja"
            },
        })
        -- Custom config for json-language-server (jsonls)
        vim.lsp.config('jsonls', {
            filetypes = {
                "json5",
            },
        })
    end,
}
