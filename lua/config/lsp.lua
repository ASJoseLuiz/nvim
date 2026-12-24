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

    vim.lsp.config('basedpyright', {
        settings = {
            basedpyright = {
                analysis = {
                    typeCheckingMode = 'standard',
                    autoImportCompletions = true,
                    diagnosticMode = 'openFilesOnly',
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

                inlayHints = {
                    typeHints = {
                        enable = true,
                    },
                    parameterHints = {
                        enable = true,
                    },
                    chainingHints = {
                        enable = true,
                    },
                    closureReturnTypeHints = {
                        enable = 'always',
                    },
                },
            },
        },
    })

    require('mason-lspconfig').setup(mason_opts)

    vim.lsp.enable('rust_analyzer')

    vim.api.nvim_create_autocmd('LspAttach', {
        callback = function(args)
            local client = vim.lsp.get_client_by_id(args.data.client_id)

            if client and client.name == 'rust_analyzer' and client:supports_method('textDocument/inlayHint') then
                vim.lsp.inlay_hint.enable(true, {
                    bufnr = args.buf,
                })
            end
        end,
    })

    vim.diagnostic.config({
        virtual_text = true,
        signs = true,
        underline = true,
        severity_sort = true,
    })
end

return M
