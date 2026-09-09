local function check()
    assert(vim.fn.has("nvim-0.12") == 1, "Neovim 0.12+ required")
    assert(vim.fn.exists(":PackerSync") == 0, "Old Packer plugins were loaded")
    assert(vim.g.colors_name == "nord", "Nord theme did not load")

    for _, command in ipairs({ "ConfigHelp", "ExplainConfig" }) do
        vim.cmd(command)
        assert(vim.bo.filetype == "help", command .. " did not open help")
        assert(vim.api.nvim_buf_get_name(0):match("jowe%-config.txt$"), "Wrong help topic")
        local text = table.concat(vim.api.nvim_buf_get_lines(0, 0, -1, false), "\n")
        assert(text:find("<Space>pk", 1, true), "Guide lacks keybinding discovery")
        vim.cmd.quit()
    end
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Space>?", true, false, true), "xt", false)
    assert(vim.bo.filetype == "help", "Space ? did not open guide")
    vim.cmd.quit()

    vim.cmd.NvimTreeToggle()
    assert(require("nvim-tree.api").tree.is_visible(), "File tree did not open")
    vim.cmd.NvimTreeToggle()
    assert(not require("nvim-tree.api").tree.is_visible(), "File tree did not close")

    require("telescope.builtin").find_files({ cwd = vim.fn.stdpath("config") })
    assert(vim.bo.filetype == "TelescopePrompt", "File picker did not open")
    require("telescope.actions").close(vim.api.nvim_get_current_buf())

    vim.cmd.enew()
    require("luasnip").lsp_expand("hello ${1:world}")
    assert(vim.api.nvim_get_current_line() == "hello world", "Snippet expansion failed")
    vim.cmd.stopinsert()
    vim.bo.modified = false
    vim.cmd.enew()

    local samples = {
        vim = "let x = 1", vimdoc = "*example*", lua = "local x = 1",
        python = "x = 1", go = "package main", javascript = "const x = 1;",
        typescript = "const x: number = 1;", tsx = "const x = <div />;",
        svelte = "<h1>Hello</h1>", json = '{"x": 1}',
    }
    for language, source in pairs(samples) do
        local parser = vim.treesitter.get_string_parser(source, language)
        assert(parser:parse()[1], "Could not parse " .. language)
    end
    vim.api.nvim_buf_set_lines(0, 0, -1, false, { "local value = 1" })
    vim.bo.filetype = "lua"
    assert(vim.treesitter.highlighter.active[vim.api.nvim_get_current_buf()], "Highlighting did not start")

    for _, server in ipairs({ "pyright", "gopls", "lua_ls", "ts_ls", "svelte" }) do
        assert(vim.lsp.is_enabled(server), "Server not enabled: " .. server)
    end
    print("PASS: help commands/keybinding, tree, Telescope, snippets, 10 parsers, highlighting, server configs")
end

local ok, err = xpcall(check, debug.traceback)
if not ok then
    vim.api.nvim_err_writeln(err)
    vim.cmd("cquit 1")
else
    vim.cmd("qa!")
end
