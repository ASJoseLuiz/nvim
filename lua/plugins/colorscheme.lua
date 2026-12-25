return {
    {
        'rebelot/kanagawa.nvim',
        lazy = false,
        priority = 1000,
        config = function()
            require('kanagawa').setup({
                transparent = true,
                overrides = function()
                    return {
                        NormalFloat = { bg = 'none' },
                        FloatBorder = { bg = 'none' },
                        FloatTitle = { bg = 'none' },
                        LineNr = { fg = '#727169', bg = 'none' },
                        CursorLineNr = { fg = '#C8C093', bold = true, bg = 'none' },
                        CursorLine = { bg = 'none' },
                        WinBar = { bg = 'none' },
                        WinBarNC = { bg = 'none' },
                    }
                end,
            })
        end,
    },

    {
        'masisz/wisteria.nvim',
        name = 'wisteria',
        lazy = true,
        opts = {
            style = 'dark',
            transparent = true,
            overrides = function()
                return {
                    LineNr = { bg = 'none' },
                    SignColumn = { bg = 'none' },
                    CursorLine = { bg = 'none' },
                    WinBar = { bg = 'none' },
                    WinBarNC = { bg = 'none' },
                }
            end,
        },

        config = function(_, opts)
            require('wisteria').setup(opts)
        end,
    },

    {

        'svrana/neosolarized.nvim',
        lazy = true,
        priority = 1000,
        config = function()
            require('neosolarized').setup({
                comment_italics = true,
                background_set = false,
            })
        end,

        dependencies = {
            'tjdevries/colorbuddy.nvim',
        },
    },
    {
        'sainnhe/everforest',
        lazy = true,
        priority = 1000,
        init = function()
            vim.g.everforest_background = 'soft'
            vim.g.everforest_transparent_background = 2
            vim.g.everforest_enable_italic = true
            vim.g.everforest_disable_italic_comment = false
            vim.g.everforest_ui_contrast = 'high'
            vim.g.everforest_sign_column_background = 'none'
            vim.g.everforest_float_style = 'bright'
            vim.g.everforest_pmenu_style = 'bright'
            vim.g.everforest_show_eob = 0
            vim.g.everforest_better_performance = 1
        end,
    },
}
