return {
    'nvim-telescope/telescope.nvim',
    dependencies = {
        'nvim-lua/plenary.nvim',
        'nvim-treesitter/nvim-treesitter',
        'nvim-tree/nvim-web-devicons',
        "nvim-telescope/telescope-live-grep-args.nvim",
        'kkharji/sqlite.lua',
        -- 'sharkdp/fd', -- External dep required for live-grep 
        -- 'BurntSushi/ripgrep', -- External dep required for live-grep
    },
    opts = {
       defaults = {
           mappings = {
               i = {
               }
           }
       },
       pickers = {
           find_files = {
               -- `hidden = true` will still show the inside of `.git/` as it's not `.gitignore`d.
               find_command = { "rg", "--files", "--follow", "--hidden", "--glob", "!**/.git/*" },
           },
       },
       extensions = {
           workspaces = {
               -- keep insert mode after selection in the picker, default is false
               keep_insert = true,   -- please take a look at the readme of the extension you want to configure
           },
           nerdy = {
           },
           live_grep_args = {},
       },
    },
    config = function(_, opts)
        local telescope = require("telescope")
        local telescope_config = require("telescope.config")

        -- Clone the default list of vimgrep arguments
        local vimgrep_arguments = { unpack(telescope_config.values.vimgrep_arguments) }

        -- Search in hidden/dot files and follow symlinks, but ignore .git
        table.insert(vimgrep_arguments, "--follow")
        table.insert(vimgrep_arguments, "--hidden")
        table.insert(vimgrep_arguments, "--glob")
        table.insert(vimgrep_arguments, "!**/.git/*")

        opts.defaults = opts.defaults or {}
        opts.defaults.vimgrep_arguments = vimgrep_arguments

        telescope.setup(opts)
    end,
}
