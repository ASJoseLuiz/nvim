return {

    {
        'nvim-treesitter/nvim-treesitter',
        lazy = false,
        build = ':TSUpdate',
        config = function()
            require('nvim-treesitter').install({
                'rust',
                'toml',
                'typescript',
                'tsx',
                'javascript',
                'html',
                'css',
                'python',
            })

            vim.api.nvim_create_autocmd('FileType', {

                pattern = {
                    'rust',
                    'typescript',
                    'typescriptreact',
                    'javascript',
                    'javascriptreact',
                    'html',
                    'css',
                    'python',
                },

                callback = function()
                    vim.treesitter.start()
                    -- vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
                    -- vim.wo[0][0].foldmethod = 'expr'
                end,
            })
        end,
    },
}
