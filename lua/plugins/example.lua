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
