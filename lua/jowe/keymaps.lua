vim.keymap.set("n", "<leader>w", "<cmd>write<CR>", { desc = "Save file" })
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlighting" })
vim.keymap.set("n", "<leader>dd", vim.diagnostic.open_float, { desc = "Diagnostics: show at cursor" })
vim.keymap.set("n", "<leader>dl", vim.diagnostic.setloclist, { desc = "Diagnostics: list for this buffer" })

vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("JoweLspKeymaps", { clear = true }),
    callback = function(event)
        local function map(keys, action, description)
            vim.keymap.set("n", keys, action, { buffer = event.buf, desc = description })
        end
        map("gd", vim.lsp.buf.definition, "LSP: go to definition")
        map("gD", vim.lsp.buf.declaration, "LSP: go to declaration")
        map("gr", vim.lsp.buf.references, "LSP: find references")
        map("K", vim.lsp.buf.hover, "LSP: documentation")
        map("<leader>rn", vim.lsp.buf.rename, "LSP: rename symbol")
        map("<leader>ca", vim.lsp.buf.code_action, "LSP: code action")
        map("<leader>f", function()
            vim.lsp.buf.format({ async = true })
        end, "LSP: format buffer (if supported)")
    end,
})
