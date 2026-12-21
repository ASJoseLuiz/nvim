local function set_indent_hl()
    vim.api.nvim_set_hl(0, 'MiniIndentscopeSymbol', { fg = '#363646' })
end

set_indent_hl()
vim.api.nvim_create_autocmd('ColorScheme', { callback = set_indent_hl })

-- Desativar em pain‚is laterais:
vim.api.nvim_create_autocmd('FileType', {
    pattern = { 'help', 'lazy', 'mason', 'neo-tree' },
    callback = function()
        vim.b.miniindentscope_disable = true
    end,
})

vim.opt.encoding = 'utf-8'

vim.opt.laststatus = 3

vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.smartindent = true

vim.opt.title = true
vim.opt.titlestring = 'nvim'

vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.cmdheight = 0

vim.opt.clipboard = 'unnamedplus'
vim.g.clipboard = {
    name = 'WSL Clipboard',
    copy = {
        ['+'] = 'clip.exe',
        ['*'] = 'clip.exe',
    },
    paste = {
        ['+'] = {
            'powershell.exe',
            '-NoProfile',
            '-Command',
            '[Console]::Out.Write((Get-Clipboard -Raw).Replace("`r", ""))',
        },
        ['*'] = {
            'powershell.exe',
            '-NoProfile',
            '-Command',
            '[Console]::Out.Write((Get-Clipboard -Raw).Replace("`r", ""))',
        },
    },
    cache_enabled = false,
}
