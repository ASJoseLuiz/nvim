local function get_hl(name)
    return vim.api.nvim_get_hl(0, {
        name = name,
        link = false,
    })
end

local function remove_bold(group)
    local current = get_hl(group)
    if not vim.tbl_isempty(current) then
        ---@type vim.api.keyset.highlight
        local hl = {}

        for key, value in pairs(current) do
            hl[key] = value
        end

        hl.bold = nil

        vim.api.nvim_set_hl(0, group, hl)
    end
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

    vim.api.nvim_set_hl(0, 'SpecialKey', {
        bg = 'NONE',
    })

    vim.api.nvim_set_hl(0, 'BlinkCmpMenu', { link = 'NormalFloat' })
    vim.api.nvim_set_hl(0, 'BlinkCmpMenuBorder', { link = 'FloatBorder' })
    vim.api.nvim_set_hl(0, 'BlinkCmpDoc', { link = 'NormalFloat' })
    vim.api.nvim_set_hl(0, 'BlinkCmpDocBorder', { link = 'FloatBorder' })
    vim.api.nvim_set_hl(0, 'BlinkCmpMenuSelection', { fg = fg, bg = get_hl('Visual').bg, bold = false })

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
        'Normal',
        'NormalNC',
        'NormalFloat',
        'FloatBorder',
        'FloatTitle',
        'SignColumn',
        'WinBar',
        'WinBarNC',
        'CursorLine',
        'CursorLineNr',
        'CursorLineSign',
        'CursorLineFold',
    }) do
        local current = get_hl(group)
        if not vim.tbl_isempty(current) then
            ---@type vim.api.keyset.highlight
            local hl = {}

            for key, value in pairs(current) do
                hl[key] = value
            end

            hl.bg = 'NONE'

            vim.api.nvim_set_hl(0, group, hl)
        end
    end

    if vim.g.colors_name == 'retrobox' then
        for _, group in ipairs({
            'Function',
            '@function',
            '@function.builtin',
            '@function.call',
            '@function.macro',
            '@function.method',
            '@function.method.call',
        }) do
            remove_bold(group)
        end
        vim.api.nvim_set_hl(0, 'SnacksPickerDir', { fg = gray })
    end
end

local colorscheme_file = vim.fn.stdpath('state') .. '/colorscheme'
local default_colorscheme = 'kanagawa-dragon'

local function read_colorscheme()
    if vim.fn.filereadable(colorscheme_file) == 0 then
        return default_colorscheme
    end

    local name = vim.fn.readfile(colorscheme_file)[1]
    if name and name ~= '' then
        return name
    end

    return default_colorscheme
end

local function colorscheme_picker_open()
    local ok, pickers = pcall(function()
        return require('snacks').picker.get({ source = 'colorschemes' })
    end)

    return ok and pickers and #pickers > 0
end

local augroup = vim.api.nvim_create_augroup('CustomHighlights', {
    clear = true,
})

vim.api.nvim_create_autocmd('ColorScheme', {
    group = augroup,
    callback = function(ev)
        set_custom_hl()

        if colorscheme_picker_open() then
            return
        end

        vim.fn.writefile({ ev.match }, colorscheme_file)
    end,
})

vim.api.nvim_create_autocmd('FileType', {
    group = augroup,
    pattern = { 'help', 'lazy', 'mason', 'neo-tree', 'gitsigns-blame' },
    callback = function()
        vim.b.miniindentscope_disable = true
    end,
})

-- Gitsigns blame: vsplit uses Normal + CursorLine on synced rows (opaque bg by default)
vim.api.nvim_create_autocmd('FileType', {
    group = augroup,
    pattern = 'gitsigns-blame',
    callback = function()
        vim.wo.winhighlight = table.concat({
            'Normal:Normal',
            'NormalNC:Normal',
            'WinBar:WinBar',
            'WinBarNC:WinBarNC',
            'CursorLine:CursorLine',
            'SignColumn:SignColumn',
        }, ',')
    end,
})

local colorscheme = read_colorscheme()
if not pcall(vim.cmd.colorscheme, colorscheme) then
    vim.cmd.colorscheme(default_colorscheme)
end

set_custom_hl()
