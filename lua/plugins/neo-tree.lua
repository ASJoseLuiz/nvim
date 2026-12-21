return {
    {
        'nvim-mini/mini.icons',
        opts = {},
        lazy = true,
        init = function()
            package.preload['nvim-web-devicons'] = function()
                require('mini.icons').mock_nvim_web_devicons()
                return package.loaded['nvim-web-devicons']
            end
        end,
    },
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
                    visible = true,
                    hide_gitignore = false,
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
