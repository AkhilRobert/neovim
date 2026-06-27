local o = vim.o
local bo = vim.bo
local wo = vim.wo
local opt = vim.opt

o.termguicolors = true
o.syntax = "on"
bo.smartindent = true
bo.autoindent = true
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
opt.list = true
opt.listchars = {
    tab = "> ",
    space = "⋅",
    trail = "⋅",
    extends = ">",
    precedes = "<",
    nbsp = "␣",
}

vim.g.mapleader = " "
