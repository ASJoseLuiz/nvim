-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set('n', '<leader>e', '<cmd>Neotree toggle<cr>', {
    desc = 'Toggle neo-tree',
})

-- gitsigs keymap
vim.keymap.set('n', '<leader>gb', '<cmd>Gitsigns toggle_current_line_blame<cr>', {
    desc = 'Git: toggle blame na linha atual',
})

vim.keymap.set('n', '<leader>gf', '<cmd>Gitsigns blame<cr>', {
    desc = 'Git: blame do arquivo',
})
