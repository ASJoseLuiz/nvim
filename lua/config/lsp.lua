local M = {}

function M.setup(mason_opts)
    require("mason-lspconfig").setup(mason_opts)

    vim.lsp.config("lua_ls", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
        settings = {
            Lua = {
                runtime = { version = "LuaJIT" },
                diagnostics = { globals = { "vim" } },
                workspace = {
                    checkThirdParty = false,
                    library = { vim.env.VIMRUNTIME },
                },
            },
        },
    })

    vim.diagnostic.config({
        virtual_text = true,
        signs = true,
        underline = true,
        severity_sort = true,
    })
end

return M
