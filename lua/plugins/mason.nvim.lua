return {
    {
        "mason-org/mason.nvim",
        cmd = "Mason",
        keys = { { "<leader>cm", "<cmd>Mason<cr>", desc = "Mason" } },
        build = ":MasonUpdate",
        opts_extend = { "ensure_installed" },
        opts = {
            ensure_installed = {
                "ansible-language-server",
                "djlint",
                "gitlab-ci-ls",
                "jinja_lsp",
                "jq",
                "json-lsp",
                "jsonlint",
                "lua-language-server",
                "markdownlint",
                "shellcheck",
                "shellharden",
                "shfmt",
                "stylua",
                "terraform-ls",
                "tflint",
                "tombi",
                "yaml-language-server",
            },
        },
        ---@param opts MasonSettings | {ensure_installed: string[]}
        config = function(_, opts)
            require("mason").setup(opts)
            local mr = require("mason-registry")
            mr:on("package:install:success", function()
                vim.defer_fn(function()
                    -- trigger FileType event to possibly load this newly installed LSP server
                    require("lazy.core.handler.event").trigger({
                        event = "FileType",
                        buf = vim.api.nvim_get_current_buf(),
                    })
                end, 100)
            end)

            local has_uninstalled = false
            for _, tool in ipairs(opts.ensure_installed) do
                if mr.has_package(tool) then
                    local p = mr.get_package(tool)
                    if not p:is_installed() then
                        has_uninstalled = true
                        break
                    end
                else
                    has_uninstalled = true
                    break
                end
            end

            if has_uninstalled then
                mr.refresh(function()
                    for _, tool in ipairs(opts.ensure_installed) do
                        if mr.has_package(tool) then
                            local p = mr.get_package(tool)
                            if not p:is_installed() then
                                p:install()
                            end
                        end
                    end
                end)
            end
        end,
    }
}
