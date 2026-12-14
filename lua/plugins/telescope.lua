return {
    'nvim-telescope/telescope.nvim',
    dependencies = {
        'nvim-lua/plenary.nvim',
        'nvim-treesitter/nvim-treesitter',
        'nvim-tree/nvim-web-devicons',
        "nvim-telescope/telescope-live-grep-args.nvim",
        -- 'fannheyward/telescope-coc.nvim',
        'kkharji/sqlite.lua',
        -- 'sharkdp/fd', -- External dep required for live-grep 
        -- 'BurntSushi/ripgrep', -- External dep required for live-grep
    },
    opts = {
       defaults = {
           -- vimgrep_arguments = {
           --      "--follow",
           --      "--hidden",
           --      "--glob",
           --      "!**/.git/*"
           -- },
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
           -- coc = {
           --     -- theme = 'ivy',
           --     prefer_locations = true, -- always use Telescope locations to preview definitions/declarations/implementations etc
           --     push_cursor_on_edit = true, -- save the cursor position to jump back in the future
           --     timeout = 3000, -- timeout for coc commands
           -- },
           workspaces = {
               -- keep insert mode after selection in the picker, default is false
               keep_insert = true,   -- please take a look at the readme of the extension you want to configure
           },
           nerdy = {
           },
           live_grep_args = {},
       },
    },
}
