return {
    {
        'mason-org/mason-lspconfig.nvim',
        dependencies = {
            { 'mason-org/mason.nvim', opts = {} },
            'neovim/nvim-lspconfig',
            'saghen/blink.cmp',
            {
                'whoissethdaniel/mason-tool-installer.nvim',
                opts = {
                    ensure_installed = {
                        'lua_ls',
                        'ts_ls',
                        'biome',
                        'eslint',
                        'html',
                        'cssls',
                        'tailwindcss',
                        'basedpyright',

                        'stylua',
                        'prettier',
                        'ruff',
                    },
                },
            },
        },
        opts = {
            automatic_enable = true,
        },
        config = function(_, opts)
            require('config.lsp').setup(opts)
        end,
    },
}
