local js_toolchain = require('config.js_toolchain')

return {

    {
        'stevearc/conform.nvim',
        event = { 'BufWritePre' },
        cmd = { 'ConformInfo' },
        opts = {
            formatters_by_ft = {
                lua = { 'stylua' },
                javascript = js_toolchain.js_formatters,
                typescript = js_toolchain.js_formatters,
                javascriptreact = js_toolchain.js_formatters,
                typescriptreact = js_toolchain.js_formatters,
                html = js_toolchain.web_formatters,
                css = js_toolchain.web_formatters,
                python = { 'ruff_format', 'ruff_organize_imports' },
                rust = { 'rustfmt' },
            },
            format_on_save = {
                timeout_ms = 500,
                lsp_format = 'fallback',
            },
        },
    },
}
