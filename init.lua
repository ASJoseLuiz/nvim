require("config.options")
require("config.lazy")
require("config.lsp")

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
            "[Console]::Out.Write((Get-Clipboard -Raw).Replace(\"`r\", \"\"))",
        },
        ["*"] = {
            "powershell.exe",
            "-NoProfile",
            "-Command",
            "[Console]::Out.Write((Get-Clipboard -Raw).Replace(\"`r\", \"\"))",
        },
    },
    cache_enabled = false,
}
