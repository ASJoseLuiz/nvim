return {
    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        opts = {
            check_ts = true, -- Usa o Treesitter para evitar fechar pares dentro de strings/coment rios
        },
    },
    {
        "stevearc/conform.nvim",
        event = { "BufWritePre" },
        cmd = { "ConformInfo" },
        opts = {
            -- Define qual formatador usar para cada linguagem
            formatters_by_ft = {
                lua = { "stylua" },
                rust = { "rustfmt" },
                -- Se nÆo houver formatador configurado, limpa espaos sobrando
                ["_"] = { "trim_whitespace" },
            },
            -- Formata automaticamente ao salvar
            format_on_save = {
                timeout_ms = 500,
                lsp_format = "fallback", -- Usa o LSP se nÆo houver formatador externo
            },
        },
    },
    {
        "rebelot/kanagawa.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            require("kanagawa").setup({
                theme = "dragon",
            })

            vim.cmd.colorscheme("kanagawa-dragon")

            vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
            vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
            vim.api.nvim_set_hl(0, "LineNr", {
                bg = "none",
                fg = "#625C54",
            })

            vim.api.nvim_set_hl(0, "CursorLineNr", {
                bg = "none",
                fg = "#C8C093",
                bold = true,
            })
        end,
    },
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("lualine").setup()
        end,
    },
    {
        "saghen/blink.cmp",
        version = "1.*",
        opts = {
            keymap = {
                preset = "enter",
            },
            completion = {
                accept = {
                    auto_brackets = {
                        enabled = true,
                    },
                },
                documentation = {
                    auto_show = true,
                    auto_show_delay_ms = 300,
                },
            },
            sources = {
                default = {
                    "lsp",
                    "path",
                    "buffer",
                    "snippets",
                },
            },
        },
    },
}
