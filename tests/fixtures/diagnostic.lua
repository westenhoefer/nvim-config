-- Intentional undefined global: tests/lsp.lua expects LuaLS to diagnose it.
local value = definitely_missing_for_neovim_test
print(value)
