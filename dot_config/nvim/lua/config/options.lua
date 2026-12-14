-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
--
vim.opt.termguicolors = true
vim.opt.guicursor = ""
vim.o.background = "dark"

local o = vim.opt
o.relativenumber = true
o.number = true
o.wrap = true
o.breakindent = true
o.scrolloff = 8
o.expandtab = true
o.smartindent = true
o.tabstop = 2
o.shiftwidth = 2
o.softtabstop = 2
o.foldmethod = "indent"
o.foldlevel = 99
o.conceallevel = 2
o.concealcursor = "nc"
