return {
    {
        'nvim-mini/mini.icons',
        lazy = false,
        priority = 1000,
        opts = {
            extension = {
                rs = { glyph = '\u{e7a8}', hl = 'MiniIconsOrange' },
                toml = { glyph = '\u{f013}', hl = 'MiniIconsGrey' },
            },
            file = {
                ['.gitignore'] = { glyph = '\u{e65d}', hl = 'GitColor' },
                ['init.lua'] = { glyph = '\u{e620}', hl = 'MiniIconsAzure' },
                ['package.json'] = { glyph = '\u{e60b}', hl = 'MiniIconsGrey' },
                ['lazy-lock.json'] = { glyph = '\u{e60b}', hl = 'MiniIconsGrey' },
                ['Cargo.toml'] = { glyph = '\u{f013}', hl = 'MiniIconsOrange' },
                ['Cargo.lock'] = { glyph = '\u{f456}', hl = 'MiniIconsGrey' },
            },
        },
        config = function(_, opts)
            require('mini.icons').setup(opts)
            require('mini.icons').mock_nvim_web_devicons()
        end,
    },
}
