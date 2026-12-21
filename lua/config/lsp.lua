local M = {}

function M.setup(mason_opts)
    vim.lsp.config('*', {
        capabilities = require('blink.cmp').get_lsp_capabilities(),
    })

    vim.lsp.config('lua_ls', {
        settings = {
            Lua = {
                runtime = { version = 'LuaJIT' },
                diagnostics = { globals = { 'vim' } },
                workspace = {
                    checkThirdParty = false,
                    library = { vim.env.VIMRUNTIME },
                },
            },
        },
    })

    vim.lsp.config('rust_analyzer', {
        settings = {
            ['rust-analyzer'] = {
                check = {
                    command = 'clippy',
                },
            },
        },
    })

    vim.lsp.enable('rust_analyzer')

    require('mason-lspconfig').setup(mason_opts)

    vim.diagnostic.config({
        virtual_text = true,
        signs = true,
        underline = true,
        severity_sort = true,
    })
end

return M
