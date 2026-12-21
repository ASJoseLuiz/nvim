return {
    {
        'mason-org/mason-lspconfig.nvim',
        dependencies = {
            { 'mason-org/mason.nvim', opts = {} },
            'neovim/nvim-lspconfig',
            'saghen/blink.cmp',
            {
                'WhoIsSethDaniel/mason-tool-installer.nvim',
                opts = {
                    ensure_installed = {
                        'lua_ls',
                        'ts_ls',
                        'html',
                        'cssls',
                        'pyright',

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
