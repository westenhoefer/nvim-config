return {
    {
        "shaunsingh/nord.nvim",
        priority = 1000,
        config = function()
            vim.cmd.colorscheme("nord")
            vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
            vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
        end,
    },
    {
        "nvim-telescope/telescope.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        config = function()
            require("telescope").setup({})
            local builtin = require("telescope.builtin")
            vim.keymap.set("n", "<leader>pf", builtin.find_files, { desc = "Find files" })
            vim.keymap.set("n", "<C-p>", builtin.git_files, { desc = "Find Git-tracked files" })
            vim.keymap.set("n", "<leader>ps", function()
                builtin.grep_string({ search = vim.fn.input("Grep > ") })
            end, { desc = "Search project for text" })
            vim.keymap.set("n", "<leader>pg", builtin.live_grep, { desc = "Search project as you type" })
            vim.keymap.set("n", "<leader>pb", builtin.buffers, { desc = "Find open buffers" })
            vim.keymap.set("n", "<leader>pk", builtin.keymaps, { desc = "Search active keybindings" })
            vim.keymap.set("n", "<leader>pc", builtin.commands, { desc = "Search commands" })
            vim.keymap.set("n", "<leader>ph", builtin.help_tags, { desc = "Search Neovim/plugin help" })
        end,
    },
    {
        "nvim-tree/nvim-tree.lua",
        lazy = false, -- Keep its commands available before the first keypress.
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {
            git = { enable = false },
            filesystem_watchers = {
                debounce_delay = 200,
                ignore_dirs = {
                    ".git",
                    "node_modules",
                    "dist",
                    "build",
                    "coverage",
                    ".cache",
                    ".next",
                    ".turbo",
                    "target",
                    "__pycache__",
                    ".pytest_cache",
                },
            },
        },
        keys = {
            { "<leader>e", "<cmd>NvimTreeToggle<CR>", desc = "Toggle file tree" },
        },
    },
    {
        "christoomey/vim-tmux-navigator",
        -- tmux integration is useful in WSL/Linux, not native Windows.
        cond = function()
            return vim.fn.has("win32") == 0 and vim.env.TMUX ~= nil
        end,
    },
}
