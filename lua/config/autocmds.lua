local function get_hl(name)
    return vim.api.nvim_get_hl(0, {
        name = name,
        link = false,
    })
end

local function set_custom_hl()
    local normal = get_hl('Normal')
    local comment = get_hl('Comment')
    local nontext = get_hl('NonText')
    local colorcolumn = get_hl('ColorColumn')

    local fg = normal.fg or '#ffffff'
    local gray = comment.fg or fg
    local ash = nontext.fg or gray
    local indent = colorcolumn.bg or ash

    vim.api.nvim_set_hl(0, 'MiniIndentscopeSymbol', {
        fg = indent,
    })

    vim.api.nvim_set_hl(0, 'GitColor', {
        fg = '#c4746e',
    })

    vim.api.nvim_set_hl(0, 'BlinkCmpMenu', { link = 'NormalFloat' })
    vim.api.nvim_set_hl(0, 'BlinkCmpMenuBorder', { link = 'FloatBorder' })
    vim.api.nvim_set_hl(0, 'BlinkCmpDoc', { link = 'NormalFloat' })
    vim.api.nvim_set_hl(0, 'BlinkCmpDocBorder', { link = 'FloatBorder' })
    vim.api.nvim_set_hl(0, 'BlinkCmpMenuSelection', { fg = fg, bg = 'NONE', bold = true })

    vim.api.nvim_set_hl(0, 'NeoTreeDirectoryIcon', { fg = gray })
    vim.api.nvim_set_hl(0, 'NeoTreeDirectoryName', { fg = gray })
    vim.api.nvim_set_hl(0, 'NeoTreeFileName', { fg = fg })
    vim.api.nvim_set_hl(0, 'NeoTreeGitModified', { fg = fg })
    vim.api.nvim_set_hl(0, 'NeoTreeGitUntracked', { fg = fg })
    vim.api.nvim_set_hl(0, 'NeoTreeRootName', {
        fg = ash,
        bold = true,
    })

    vim.api.nvim_set_hl(0, 'FloatBorder', {
        fg = ash,
        bg = 'NONE',
    })

    vim.api.nvim_set_hl(0, 'SnacksPickerBorder', {
        fg = ash,
        bg = 'NONE',
    })

    for _, group in ipairs({
        'NormalFloat',
        'FloatBorder',
        'FloatTitle',
    }) do
        local current = get_hl(group)

        ---@type vim.api.keyset.highlight
        local hl = {}

        for key, value in pairs(current) do
            hl[key] = value
        end

        hl.bg = 'NONE'

        vim.api.nvim_set_hl(0, group, hl)
    end
end

local augroup = vim.api.nvim_create_augroup('CustomHighlights', {
    clear = true,
})

vim.api.nvim_create_autocmd('ColorScheme', {
    group = augroup,
    callback = set_custom_hl,
})

vim.api.nvim_create_autocmd('FileType', {
    group = augroup,
    pattern = { 'help', 'lazy', 'mason', 'neo-tree' },
    callback = function()
        vim.b.miniindentscope_disable = true
    end,
})

set_custom_hl()
