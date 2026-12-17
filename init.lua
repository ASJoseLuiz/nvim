require("config.options")
require("config.lazy")

vim.opt.encoding = "utf-8"
vim.opt.fileencoding = "utf-8"

vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.smartindent = true
vim.opt.title = true
vim.opt.titlestring = "nvim"
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cmdheight = 0

vim.opt.clipboard = "unnamedplus"

vim.g.clipboard = {
    name = "WSL Clipboard",
    copy = {
        ["+"] = "clip.exe",
        ["*"] = "clip.exe",
    },
    paste = {
        ["+"] = {
            "powershell.exe",
            "-NoProfile",
            "-Command",
            '[Console]::Out.Write((Get-Clipboard -Raw).Replace("`r", ""))',
        },
        ["*"] = {
            "powershell.exe",
            "-NoProfile",
            "-Command",
            '[Console]::Out.Write((Get-Clipboard -Raw).Replace("`r", ""))',
        },
    },
    cache_enabled = false,
}
