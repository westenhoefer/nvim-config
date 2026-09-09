local M = {}

function M.setup()
    local function open_help()
        vim.cmd.help("jowe-config")
    end

    vim.api.nvim_create_user_command("ConfigHelp", open_help, { desc = "Open the configuration guide" })
    vim.api.nvim_create_user_command("ExplainConfig", open_help, { desc = "Open the configuration guide" })
    vim.keymap.set("n", "<leader>?", open_help, { desc = "Help: configuration guide" })
end

return M
