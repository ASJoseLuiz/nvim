return {
    {
        'nvim-neo-tree/neo-tree.nvim',
        branch = 'v3.x',
        dependencies = {
            'nvim-lua/plenary.nvim',
            'MunifTanjim/nui.nvim',
            'nvim-mini/mini.icons',
        },
        opts = {
            popup_border_style = 'rounded',
            window = {
                position = 'right',
                width = 35,
            },
            filesystem = {
                filtered_items = {
                    show_hidden_count = false,
                    visible = false,
                    hide_dotfiles = false,
                    hide_gitignored = false,
                    hide_by_name = {
                        '.git',
                        'node_modules',
                    },
                },
            },
            default_component_configs = {
                indent = {
                    with_markers = true,
                    with_expanders = true,
                },
                git_status = {
                    symbols = {
                        added = 'A',
                        modified = 'M',
                        deleted = 'D',
                        renamed = 'R',
                        untracked = 'U',
                        ignored = 'I',
                        unstaged = '',
                        staged = '',
                        conflict = 'C',
                    },
                },
            },
        },
        lazy = false,
    },
}
