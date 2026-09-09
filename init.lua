if vim.fn.has("nvim-0.12") == 0 then
    error("This configuration requires Neovim 0.12 or newer. See README.md.")
end

vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("jowe.options")
require("jowe.help").setup()
require("jowe.keymaps")
require("jowe.lazy")
