return {
    'petertriho/nvim-scrollbar',
    dependencies = {
        "lewis6991/gitsigns.nvim",
    },
    opts = {
        set_highlights = true,
        providers = {
            cursor = true,
            diagnostic = true,
            gitsigns = true,
            search = false,
        },
        exclude = {
            buftypes = {
                terminal = true,
            },
            filetypes = {
                prompt = true,
                TelescopePrompt = true,
                noice = true,
            },
        },
        scrollbar = {
            show = true,
            visibility = "all",
            throttle_ms = 100,
            max_lines = false,
            hide_if_all_visible = false,
            thumb = {
                text = " ",
                highlight = "CursorColumn",
                hide_if_all_visible = true,
            },
        },
        marks = {
            Cursor = {
                text = "•",
                priority = 0,
                highlight = "Normal",
            },
            Search = {
                text = {
                    "-",
                    "=",
                },
                priority = 1,
                highlight = "Search",
            },
            Error = {
                text = {
                    "-",
                    "=",
                },
                priority = 2,
                highlight = "DiagnosticVirtualTextError",
            },
            Warn = {
                text = {
                    "-",
                    "=",
                },
                priority = 3,
                highlight = "DiagnosticVirtualTextWarn",
            },
            Info = {
                text = {
                    "-",
                    "=",
                },
                priority = 4,
                highlight = "DiagnosticVirtualTextInfo",
            },
            Hint = {
                text = {
                    "-",
                    "=",
                },
                priority = 5,
                highlight = "DiagnosticVirtualTextHint",
            },
            Misc = {
                text = {
                    "-",
                    "=",
                },
                priority = 6,
                highlight = "Normal",
            },
            GitAdd = {
                text = "┆",
                priority = 7,
                highlight = "GitSignsAdd",
            },
            GitChange = {
                text = "┆",
                priority = 7,
                highlight = "GitSignsChange",
            },
            GitDelete = {
                text = "▁",
                priority = 7,
                highlight = "GitSignsDelete",
            },
        },
    },
}
