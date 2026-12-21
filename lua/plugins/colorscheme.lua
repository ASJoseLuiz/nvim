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
                    }
                end,
            })
            vim.cmd.colorscheme('kanagawa-dragon')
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
            vim.cmd.colorscheme('neosolarized')
        end,

        dependencies = {
            'tjdevries/colorbuddy.nvim',
        },
    },
}
