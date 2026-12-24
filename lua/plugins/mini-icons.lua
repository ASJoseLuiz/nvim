return {
    {
        'nvim-mini/mini.icons',
        lazy = false,
        priority = 1000,
        opts = {
            extension = {
                rs = { glyph = '\u{e7a8}', hl = 'MiniIconsOrange' },
                toml = { glyph = '\u{f013}', hl = 'MiniIconsGrey' },
                lock = { glyph = '\u{f456}', hl = 'MiniIconsGrey' },
                yml = { glyph = '\u{f0279}', hl = 'MiniIconsPurple' },
                yaml = { glyph = '\u{f0279}', hl = 'MiniIconsPurple' },
            },
            file = {
                ['.gitignore'] = { glyph = '\u{e65d}', hl = 'GitColor' },
                ['init.lua'] = { glyph = '\u{e620}', hl = 'MiniIconsAzure' },
                ['package.json'] = { glyph = '\u{e60b}', hl = 'MiniIconsGrey' },
                ['lazy-lock.json'] = { glyph = '\u{e60b}', hl = 'MiniIconsGrey' },
                ['Cargo.toml'] = { glyph = '\u{f013}', hl = 'MiniIconsOrange' },
                ['Cargo.lock'] = { glyph = '\u{f456}', hl = 'MiniIconsGrey' },

                ['Dockerfile'] = { glyph = '\u{f308}', hl = 'MiniIconsAzure' },
                ['docker-compose.yml'] = { glyph = '\u{f308}', hl = 'MiniIconsAzure' },
                ['docker-compose.yaml'] = { glyph = '\u{f308}', hl = 'MiniIconsAzure' },
                ['docker-compose.override.yml'] = { glyph = '\u{f308}', hl = 'MiniIconsAzure' },
                ['docker-compose.override.yaml'] = { glyph = '\u{f308}', hl = 'MiniIconsAzure' },
                ['compose.yml'] = { glyph = '\u{f308}', hl = 'MiniIconsAzure' },
                ['compose.yaml'] = { glyph = '\u{f308}', hl = 'MiniIconsAzure' },

                ['README.md'] = { glyph = '\u{f405}', hl = 'MiniIconsYellow' },
                ['readme.md'] = { glyph = '\u{f405}', hl = 'MiniIconsYellow' },
            },
        },
        config = function(_, opts)
            require('mini.icons').setup(opts)
            require('mini.icons').mock_nvim_web_devicons()
        end,
    },
}
