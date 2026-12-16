return {
  {
    "rebelot/kanagawa.nvim",
    lazy = false,
    priority = 1000,
    config = function()
        require("kanagawa").setup({
            theme = "dragon",
        })

        vim.cmd.colorscheme("kanagawa-dragon")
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
    "mason-org/mason.nvim",
    opts = {}, -- Equivalente a chamar require("mason").setup()
  },
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      -- Lista de LSPs para instalar automaticamente
      ensure_installed = { "lua_ls" },
    },
  },
  {
        "saghen/blink.cmp",
        version = "1.*",

        opts = {
            keymap = {
                preset = "enter",
            },

            completion = {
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
