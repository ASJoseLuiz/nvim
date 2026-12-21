return {
    'folke/snacks.nvim',
    priority = 1000,
    lazy = false,
    opts = {
        explorer = { enabled = false },
        picker = { enabled = true },
    },
    keys = {
        {
            '<leader><space>',
            function()
                require('snacks').picker.smart()
            end,
            desc = 'find files',
        },
        {
            '<leader>/',
            function()
                require('snacks').picker.grep()
            end,
            desc = 'find text in project',
        },
        {
            '<leader>uC',
            function()
                require('snacks').picker.colorschemes()
            end,
            desc = 'change colorschemes',
        },
    },
}
