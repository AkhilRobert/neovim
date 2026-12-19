local o = vim.o
local wo = vim.wo
local opt = vim.opt

o.termguicolors = true
o.syntax = "on"
opt.smartindent = true
opt.autoindent = true
o.tabstop = 4
o.softtabstop = 4
o.shiftwidth = 4
wo.colorcolumn = "120"
opt.expandtab = true
wo.number = true
wo.relativenumber = true
wo.cursorline = false
wo.signcolumn = "yes"
o.splitright = true
o.scrolloff = 10
o.sidescrolloff = 5
o.mouse = "a"
o.swapfile = true
o.updatetime = 300
o.clipboard = "unnamedplus"

vim.g.mapleader = " "

-- Treesitter indent can be unstable for C-family nesting; prefer builtin cindent.
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "c", "cpp" },
    callback = function()
        vim.bo.indentexpr = ""
        vim.bo.cindent = true
    end,
})
