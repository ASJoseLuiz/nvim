-- Lua Language Server
vim.lsp.config("lua_ls", {
    capabilities = require("blink.cmp").get_lsp_capabilities(),

    settings = {
        Lua = {
            runtime = {
                version = "LuaJIT",
            },

            diagnostics = {
                globals = { "vim" },
            },

            workspace = {
                checkThirdParty = false,
            },

            telemetry = {
                enable = false,
            },
	    hint = {
		enable = true,
	    },
        },
    },
})

vim.lsp.enable("lua_ls")

-- Diagnostics
vim.diagnostic.config({
    virtual_text = true,
    signs = true,
    underline = true,
    severity_sort = true,
})
