return {
    'NvChad/nvim-colorizer.lua',
    event = { 'BufReadPost', 'BufNewFile' },
    cmd = {
        'ColorizerToggle',
        'ColorizerAttachToBuffer',
        'ColorizerDetachFromBuffer',
        'ColorizerReloadAllBuffers',
    },
    opts = {
        filetypes = { '*' },
        user_default_options = {
            RGB = true, -- #RGB hex codes
            RRGGBB = true, -- #RRGGBB hex codes
            names = false, -- Avoid false-positive colorizing of words like "blue" or "red"
            RRGGBBAA = true, -- #RRGGBBAA hex codes
            AARRGGBB = false, -- 0xAARRGGBB hex codes
            rgb_fn = true, -- CSS rgb() and rgba() functions
            hsl_fn = true, -- CSS hsl() and hsla() functions
            css = false, -- Enable all CSS features globally
            css_fn = true, -- Enable CSS functions (rgb_fn, hsl_fn)
            mode = 'background', -- 'background' | 'foreground' | 'virtualtext'
            virtualtext = '■',
            always_update = false,
        },
    },
}
