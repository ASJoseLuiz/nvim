return {
    {
        'echasnovski/mini.indentscope',
        version = false,
        event = 'BufReadPre',
        config = function()
            require('mini.indentscope').setup({
                symbol = '\u{250A}',
                draw = {
                    animation = require('mini.indentscope').gen_animation.none(),
                },
            })
        end,
    },
}
