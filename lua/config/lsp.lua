local M = {}
local js_toolchain = require('config.js_toolchain')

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

    vim.lsp.config('eslint', {
        root_dir = js_toolchain.eslint_root_dir,
        settings = {
            format = false,
            validate = 'on',
            run = 'onType',
        },
    })

    vim.lsp.config('biome', {
        root_dir = js_toolchain.biome_root_dir,
    })

    vim.lsp.config('html', {
        settings = {
            html = {
                format = {
                    enable = false,
                },
            },
        },
    })

    vim.lsp.config('cssls', {
        settings = {
            css = {
                validate = true,
                lint = {
                    unknownAtRules = 'ignore',
                },
            },
        },
    })
    vim.lsp.config('tailwindcss', {
        settings = {
            tailwindCSS = {
                includeLanguages = {
                    html = 'html',
                    css = 'css',
                    javascript = 'javascript',
                    typescript = 'typescript',
                },
                classAttributes = { 'class', 'className', 'ngClass' },
            },
        },
    })

    vim.lsp.config('ts_ls', {
        init_options = { hostInfo = 'neovim' },
        before_init = function(params, config)
            local root = config.root_dir
            if not root then
                local uri = params.rootUri
                if type(uri) == 'string' then
                    root = vim.uri.to_fname(uri)
                end
            end
            if not root then
                return
            end
            local opts = params.initializationOptions or {}
            params.initializationOptions = opts
            for _, rel in ipairs({
                'node_modules/typescript/lib/tsserver.js',
                'node_modules/@typescript/old/lib/tsserver.js',
            }) do
                local path = vim.fs.joinpath(root, rel)
                if vim.fn.filereadable(path) == 1 then
                    opts.tsserver = { path = path }
                    params.initializationOptions = opts
                    return
                end
            end
        end,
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

            if client and client.name == 'ts_ls' then
                vim.api.nvim_create_autocmd('BufWritePre', {
                    buffer = args.buf,
                    callback = function()
                        js_toolchain.organize_imports_ts(args.buf)
                    end,
                })
            end
        end,
    })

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
        float = {
            border = 'rounded',
            source = 'if_many',
            wrap = true,
            max_width = 80,
        },
    })
end

return M
