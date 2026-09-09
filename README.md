# Personal Neovim configuration

Portable Lua configuration for **Neovim 0.12+**, kept in `~/.nvim` and linked
into Neovim's standard configuration directory. Windows and WSL use separate
Neovim installations and plugin/tool data, even when using the same config.

## Help inside Neovim

Run **`:ConfigHelp`** (alias **`:ExplainConfig`**) or press **Space then ?** in
Normal mode. The guide covers editing basics, all custom keybindings,
completion, language servers, plugin commands and troubleshooting. Search it
with `/text`, then `n`/`N`; close it with `:q`.

- `Space pk`: searchable active keybindings, with descriptions.
- `Space pc`: searchable commands.
- `Space ph`: searchable Neovim/plugin help.
- `Space e`: file tree; `Space pf`: find files; `Space pg`: live text search.

Neovim commands start with `:`, not `/`. Full reference: [the guide](doc/jowe-config.txt).

## Dependencies

Install prerequisites before first launch. Startup installs plugins and missing
language servers/parsers, so it requires network access and may take a few minutes.

| Dependency | Purpose |
| --- | --- |
| Neovim >= 0.12 | Native LSP API and current Treesitter |
| Git | Lazy bootstrap, plugins and Git file search |
| ripgrep (`rg`) | Telescope project text search |
| `fd` | Recommended for fast file finding; Telescope can work without it |
| Node.js + npm | Mason's Pyright, TypeScript and Svelte servers |
| Go | Building/installing gopls through Mason |
| `tree-sitter` CLI >= 0.26.1 | Parser generation; install a native release, **not the npm package** |
| C compiler (`gcc`/`clang`/MSVC) | Build syntax parsers; Windows needs a compiler targeting Windows |
| `tar`, `curl`, archive tools | Download/unpack parsers and Mason packages; run `:checkhealth mason` for platform checks |

Mason manages Pyright, gopls, lua-language-server, typescript-language-server
and svelte-language-server under Neovim's data directory. You do not need to
install those servers globally. Go may download a newer Go toolchain when
building the version of gopls published by Mason.

Optional: a Nerd Font for icons; tmux on Unix/WSL. Clipboard uses `unnamedplus`;
WSL needs a functioning clipboard provider (see `:checkhealth vim.provider`).
No native Telescope FZF extension, Make/CMake, Python provider, separate
formatter or snippet collection is required by this config. LuaSnip's optional
`jsregexp` module is not built, so advanced snippet regex transformations are
unavailable; ordinary snippet expansion and placeholders work. Language project
runtimes and dependencies remain the project's responsibility.

### Windows prerequisites

For an existing Winget-managed Neovim install (administrator approval may be needed):

```powershell
winget upgrade --id Neovim.Neovim --exact
winget install --id tree-sitter.tree-sitter-cli --exact --scope user
winget install --id BurntSushi.ripgrep.MSVC --exact --scope user
winget install --id sharkdp.fd --exact --scope user
```

Restart your terminal after installation so the new PATH is visible. Ensure
`git`, `rg`, `node`, `npm`, `go`, a C compiler, `tree-sitter`, `tar` and `curl`
are available **inside Neovim**, not just in a Bash shell. On this machine the
Windows-targeting compiler is MSYS2 UCRT64 GCC.

## Install / link

### Windows (PowerShell)

Clone only if the destination does not already exist:

```powershell
git clone https://github.com/westenhoefer/.nvim.git "$HOME\.nvim"
```

Back up an existing **ordinary** configuration directory, then create a directory
junction (normally no administrator privileges or Developer Mode needed):

```powershell
$config = Join-Path $env:LOCALAPPDATA 'nvim'
$repo = (Resolve-Path "$HOME\.nvim").Path
if (Test-Path -LiteralPath $config) {
    $item = Get-Item -LiteralPath $config -Force
    if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
        throw 'Configuration is already a link. Inspect its target before changing it.'
    }
    Move-Item -LiteralPath $config -Destination "$config.backup-$(Get-Date -Format yyyyMMdd-HHmmss)"
}
New-Item -ItemType Junction -Path $config -Target $repo
```

Do not use Git Bash `ln -s` here: depending on its configuration, it can create
a copy instead of a Windows link. Leave the backup and old Packer data alone;
Lazy resets `packpath` so old Packer plugins are not automatically loaded.

### Linux / WSL

Install the prerequisites using your preferred distribution/package tools. Check
versions: distribution Neovim packages may be older than 0.12.

```sh
git clone https://github.com/westenhoefer/.nvim.git "$HOME/.nvim"
config_root="${XDG_CONFIG_HOME:-$HOME/.config}"
mkdir -p "$config_root"
# Inspect any existing config/link and move it to a unique backup first.
# This intentionally refuses to replace an existing destination.
ln -sT "$HOME/.nvim" "$config_root/nvim"
```

Use Linux Neovim (`command -v nvim`), not Windows `nvim.exe`. Do not share
compiled parsers or Mason executables between Windows and WSL. These examples
assume `NVIM_APPNAME` is unset; Windows also assumes no `XDG_CONFIG_HOME` override.

## First launch and updates

1. Start `nvim`; Lazy bootstraps and installs missing plugins using `lazy-lock.json`.
2. Wait for plugin, Mason server and parser installs. Inspect `:Lazy` and `:Mason`.
3. Restart Neovim to attach servers and enable newly installed parsers.
4. Run `:checkhealth`, then `:ConfigHelp`.

Plugin revisions are pinned in `lazy-lock.json`. Use `:Lazy restore` after
pulling an existing lockfile; use `:Lazy update` only for an intentional plugin
upgrade, then test and review the lockfile diff. Parser revisions follow the
locked Treesitter plugin. Mason server releases are **not** pinned by Lazy.

The configuration retains Nord (transparent background), four-space indentation,
relative line numbers, Telescope, nvim-tree, nvim-cmp and LuaSnip. Treesitter
supports Vim/help, Lua, Python, Go, JS/TS/TSX, Svelte and JSON. tmux navigation
loads only inside tmux on Unix. Git decorations in the tree remain off.

Completion now accepts only a **selected** item with Enter; Tab indents.
`Space f` requests LSP formatting, but Pyright does not provide Python formatting.
There is no format-on-save. See the guide for the rest of the bindings.

## Layout and verification

`init.lua` composes options, help, keybindings and Lazy. Plugin configuration is
split by concern under `lua/jowe/plugins/`. There are no generated Packer loaders
or machine-specific paths. Keep `doc/jowe-config.txt` in sync with custom bindings;
`doc/tags` makes the guide usable even before plugins are installed.

After dependencies, plugins, servers and parsers have finished installing, run
from the repository root with this config active:

```sh
nvim --headless -i NONE -c "luafile tests/smoke.lua"
nvim --headless -i NONE -c "luafile tests/lsp.lua"
git diff --check
```

The smoke test exercises the actual help commands, file-tree and Telescope UI,
snippet expansion, parser loading/highlighting, and enabled server configs. The
LSP test requires installed LuaLS and checks a real diagnostic and buffer-local
keybinding. Neither proves interactive terminal rendering or every language
server's runtime behavior. `:checkhealth vim.lsp` shows attached clients in a
real source file.

Health checks may still warn about preserved Packer directories, optional remote
providers (Python/Node/Ruby/Perl), or tools for languages we do not configure.
Those do not mean you need to install all of them. Lazy's unused LuaRocks support
is disabled. On Windows, Mason can use PowerShell/tar for the configured packages
without Unix unzip/gzip or 7-Zip. The default gopls configuration may also warn
about the unregistered `gotmpl` filetype; Go-template detection is not configured
here, independently of ordinary `.go` support.

To roll back, close Neovim, inspect and remove **only the config junction/link**
(not its target), then move the preserved backup back to the config path. Do not
recursively delete a junction target or the old plugin data.
