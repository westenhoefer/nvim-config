return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            local treesitter = require("nvim-treesitter")
            treesitter.setup({ install_dir = vim.fn.stdpath("data") .. "/site" })
            treesitter.install({ "vim", "vimdoc", "lua", "python", "go", "javascript", "typescript", "tsx", "svelte", "json" })

            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("JoweTreesitter", { clear = true }),
                callback = function(event)
                    local language = vim.treesitter.language.get_lang(vim.bo[event.buf].filetype)
                    -- On first launch, parser installation is asynchronous. Until it
                    -- finishes, leave the buffer's normal syntax highlighting alone.
                    if language and #vim.api.nvim_get_runtime_file("parser/" .. language .. ".*", false) > 0 then
                        vim.treesitter.start(event.buf, language)
                    end
                end,
            })
        end,
    },
}
