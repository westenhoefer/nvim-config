local mason = require('mason')
local mason_lspconfig = require('mason-lspconfig')

-- Install LSPs
mason.setup()
mason_lspconfig.setup({
    ensure_installed = { 
        'pyright', 
        'gopls', 
        'lua_ls', 
        'ts_ls'  
    }
})

