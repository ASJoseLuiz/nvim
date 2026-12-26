local M = {}

M.JS_FTS = {
    'javascript',
    'javascriptreact',
    'typescript',
    'typescriptreact',
}

local biome_markers = { 'biome.json', 'biome.jsonc' }

local eslint_markers = {
    'eslint.config.js',
    'eslint.config.mjs',
    'eslint.config.cjs',
    '.eslintrc.json',
    '.eslintrc.js',
    '.eslintrc.cjs',
}

local prettier_markers = {
    '.prettierrc',
    '.prettierrc.json',
    'prettier.config.js',
    'prettier.config.mjs',
}

local function find_up(bufnr, names)
    local path = vim.api.nvim_buf_get_name(bufnr)
    if path == '' then
        return nil
    end
    local found = vim.fs.find(names, {
        path = path,
        type = 'file',
        limit = 1,
        upward = true,
    })
    return found[1]
end

local function lsp_root(bufnr)
    return vim.fs.root(bufnr, { '.git' }) or vim.fn.getcwd()
end

---@return 'eslint_prettier'|'biome'
function M.mode(bufnr)
    if find_up(bufnr, biome_markers) then
        return 'biome'
    end
    if find_up(bufnr, eslint_markers) and find_up(bufnr, prettier_markers) then
        return 'eslint_prettier'
    end
    return 'biome'
end

function M.uses_eslint_prettier(bufnr)
    return M.mode(bufnr) == 'eslint_prettier'
end

function M.uses_biome(bufnr)
    return M.mode(bufnr) == 'biome'
end

function M.eslint_root_dir(bufnr, on_dir)
    if M.mode(bufnr) ~= 'eslint_prettier' then
        return
    end
    on_dir(lsp_root(bufnr))
end

function M.biome_root_dir(bufnr, on_dir)
    if M.mode(bufnr) ~= 'biome' then
        return
    end
    on_dir(lsp_root(bufnr))
end

function M.js_formatters(bufnr)
    if M.mode(bufnr) == 'eslint_prettier' then
        return { 'prettier' }
    end
    return { 'biome-check' }
end

function M.web_formatters(bufnr)
    return M.js_formatters(bufnr)
end

function M.organize_imports_ts(bufnr)
    if M.mode(bufnr) ~= 'eslint_prettier' then
        return
    end

    local clients = vim.lsp.get_clients({ bufnr = bufnr, name = 'ts_ls' })
    local client = clients[1]
    if not client then
        return
    end

    client:request_sync('workspace/executeCommand', {
        command = '_typescript.organizeImports',
        arguments = { vim.api.nvim_buf_get_name(bufnr) },
    }, 1000, bufnr)
end

return M
