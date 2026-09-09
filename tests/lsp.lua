local function check()
    vim.cmd.edit(vim.fn.stdpath("config") .. "/tests/fixtures/diagnostic.lua")
    local bufnr = vim.api.nvim_get_current_buf()
    local received = vim.wait(60000, function()
        for _, diagnostic in ipairs(vim.diagnostic.get(bufnr)) do
            if diagnostic.message:find("definitely_missing_for_neovim_test", 1, true) then
                return true
            end
        end
        return false
    end, 200)
    assert(received, "Lua language-server diagnostic was not received within 60 seconds")
    assert(vim.fn.maparg("gd", "n", false, true).buffer == 1, "LSP buffer keymaps missing")
    print("PASS: LuaLS attached, published a diagnostic, and installed buffer-local keybindings")
end

local ok, err = xpcall(check, debug.traceback)
if ok then
    vim.cmd("qa!")
else
    vim.api.nvim_err_writeln(err)
    vim.cmd("cquit 1")
end
