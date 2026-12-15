return {
    'nvim-treesitter/nvim-treesitter',
    build = ":TSUpdate",
    lazy = false,
    init = function()
        -- Register custom predicate for mise TOML files
        vim.treesitter.query.add_predicate("is-mise?", function(_, _, bufnr, _)
            local filepath = vim.api.nvim_buf_get_name(tonumber(bufnr) or 0)
            local filename = vim.fn.fnamemodify(filepath, ":t")
            return string.match(filename, ".*mise.*%.toml$") ~= nil
        end, { force = true, all = false })

        -- Ensure required parsers are installed
        local ensureInstalled = {
            "bash",
            "fish",
            "groovy",
            "html",
            "htmldjango",
            "json",
            "lua",
            "markdown",
            "markdown_inline",
            "query",
            "sql",
            "terraform",
            "toml",
            "vim",
            "vimdoc",
            "yaml",
        }
        local alreadyInstalled = require('nvim-treesitter.config').get_installed()
        local parsersToInstall = vim.iter(ensureInstalled)
            :filter(function(parser)
                return not vim.tbl_contains(alreadyInstalled, parser)
            end)
            :totable()
        if #parsersToInstall > 0 then
            require('nvim-treesitter').install(parsersToInstall)
        end
    end,
    cmd = {
        "TSUpdateSync",
        "TSUpdate",
        "TSInstall",
    },
    config = function()
        local opt = vim.opt

        opt.foldmethod = "expr"
        opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"

        -- Auto-start treesitter highlighting on supported filetypes
        vim.api.nvim_create_autocmd("FileType", {
            callback = function(args)
                pcall(vim.treesitter.start, args.buf)
            end,
            desc = "Start native treesitter highlighting",
        })
    end,
}
