return {
    {
        'echasnovski/mini.indentscope',
        version = false,
        event = 'BufReadPre',
        config = function()
            vim.api.nvim_set_hl(0, 'MiniIndentscopeSymbol', { fg = '#363646' })

            require('mini.indentscope').setup({
                symbol = '\u{250A}',
                draw = {
                    animation = require('mini.indentscope').gen_animation.none(), -- tira a anima‡Æo se preferir instantƒneo
                },
            })
        end,
    },
}
