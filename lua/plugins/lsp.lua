return {

    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            "neovim/nvim-lspconfig",
            "saghen/blink.cmp",
        },
        opts = {
            ensure_installed = { "lua_ls" },
            automatic_enable = { "lua_ls" },
        },
        config = function(_, opts)
            require("config.lsp").setup(opts)
        end,
    },
}
