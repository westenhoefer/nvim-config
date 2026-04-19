require("jowe.tree")
require("jowe.remap")
require("jowe.packer")

-- Ensure the colorscheme is loaded
vim.cmd[[colorscheme nord]]
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })


-- 4-space indent
vim.opt.tabstop = 4 -- visual column width of \t
vim.opt.softtabstop = 4 -- how many columns to move on Tab/Backspace
vim.opt.shiftwidth = 4 -- sets how many spaces are used with << and >>
vim.opt.expandtab = true -- tab is replaced with spaces


-- Line Numbers for navigation
vim.opt.number = true
vim.opt.relativenumber = true

-- Better clipboard support
vim.opt.clipboard = "unnamedplus"

