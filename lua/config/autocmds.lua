local function set_custom_hl()
    local dragon_fg = '#c5c9c5'
    local dragon_gray = '#7a8382'
    local dragon_ash = '#625e5a'
    local dragon_red = '#c4746e'

    vim.api.nvim_set_hl(0, 'MiniIndentscopeSymbol', { fg = '#282727' })
    vim.api.nvim_set_hl(0, 'GitColor', { fg = dragon_red })

    vim.api.nvim_set_hl(0, 'NeoTreeDirectoryIcon', { fg = dragon_gray })
    vim.api.nvim_set_hl(0, 'NeoTreeDirectoryName', { fg = dragon_gray })
    vim.api.nvim_set_hl(0, 'NeoTreeFileName', { fg = dragon_fg })
    vim.api.nvim_set_hl(0, 'NeoTreeGitModified', { fg = dragon_fg })
    vim.api.nvim_set_hl(0, 'NeoTreeGitUntracked', { fg = dragon_fg })
    vim.api.nvim_set_hl(0, 'NeoTreeRootName', { fg = dragon_ash, bold = true })

    vim.api.nvim_set_hl(0, 'FloatBorder', { fg = dragon_ash, bg = 'NONE' })
    vim.api.nvim_set_hl(0, 'SnacksPickerBorder', { fg = dragon_ash, bg = 'NONE' })
end

set_custom_hl()

vim.api.nvim_create_autocmd('ColorScheme', {
    callback = set_custom_hl,
})

vim.api.nvim_create_autocmd('FileType', {
    pattern = { 'help', 'lazy', 'mason', 'neo-tree' },
    callback = function()
        vim.b.miniindentscope_disable = true
    end,
})
