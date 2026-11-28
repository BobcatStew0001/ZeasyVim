# ZeasyVim

My personal Neovim config with the look and feel of LazyVim, built from scratch on lazy.nvim.
It installs as its own app (`NVIM_APPNAME=zeasyvim`), so it never touches an existing `~/.config/nvim`.

## What you get

| Area | Plugins |
| --- | --- |
| Colors | tokyonight (moon), catppuccin as a spare |
| Look | snacks dashboard, bufferline tabs, lualine status bar, noice, indent guides |
| Shortcuts | which-key hints, LazyVim-style Space groups, `jj` exits insert mode |
| Autocomplete | blink.cmp + friendly-snippets |
| Python | pyright (types, go to definition), ruff (lint, organize imports, format on save), venv picker |
| Search / files | snacks picker + explorer |
| Git | gitsigns, lazygit, git log/status pickers |
| Extras | trouble (problems panel), todo-comments, grug-far (find & replace), flash, mini.pairs/ai/surround, sessions |

## Install on any machine

**Needs:** Neovim 0.11.2+ (0.12 recommended), git, a C compiler, Node.js (for pyright), a [Nerd Font](https://www.nerdfonts.com/) in your terminal.
**Nice to have:** ripgrep (`rg`), fd, lazygit.

macOS / Linux:
```sh
git clone https://github.com/BobcatStew0001/ZeasyVim ~/.config/zeasyvim
echo 'alias zvim="NVIM_APPNAME=zeasyvim nvim"' >> ~/.zshrc   # or ~/.bashrc
zvim
```

Windows (PowerShell):
```powershell
git clone https://github.com/BobcatStew0001/ZeasyVim $env:LOCALAPPDATA\zeasyvim
if (!(Test-Path $PROFILE)) { New-Item -Force $PROFILE | Out-Null }
Add-Content $PROFILE 'function zvim { $env:NVIM_APPNAME="zeasyvim"; nvim @args; Remove-Item Env:NVIM_APPNAME }'
. $PROFILE
zvim
```

First launch installs every plugin, then Mason installs pyright, ruff, lua-language-server, stylua and tree-sitter-cli.
Wait for it to finish (`:Mason` shows progress), then restart once. `:checkhealth` reports anything missing.

`lazy-lock.json` pins every plugin version. Commit it so every machine gets the same setup.
Update plugins with `:Lazy update`, then commit the new lock file.

## Key shortcuts (Space is the leader; press it and wait for hints)

| Action | Keys |
| --- | --- |
| Exit insert mode | `jj` (or Esc) |
| Save | `Ctrl+s` |
| Find file | `Space Space` |
| Find in files | `Space /` |
| File explorer | `Space e` |
| Switch tabs | `Shift+h` / `Shift+l`, close `Space b d` |
| Go to definition / references | `gd` / `gr` |
| Hover docs | `K` |
| Rename / code action | `Space c r` / `Space c a` |
| Format | `Space c f` (also on save; toggle `Space u f`) |
| Problems panel | `Space x x` |
| Pick Python venv | `Space c v` |
| Terminal | `Ctrl+/` |
| Lazygit | `Space g g` |
| Toggle relative numbers | `Space u l` |
| Change colorscheme | `Space u C` |
| All keymaps | `Space s k` |

## Layout

```
init.lua              -- loads the four config modules in order
lua/config/
  options.lua         -- leader key, line numbers, tabs, clipboard...
  lazy.lua            -- bootstraps lazy.nvim and loads lua/plugins/
  keymaps.lua         -- general keymaps
  autocmds.lua        -- yank highlight, restore cursor, indent per filetype
lua/plugins/          -- one file per feature; add a file to add a feature
  colorscheme.lua  ui.lua  completion.lua  lsp.lua  python.lua
  formatting.lua   treesitter.lua  editor.lua
```

Add a language: put its server in `servers` and its Mason package in `tools` in `lua/plugins/lsp.lua`, and its parser in `treesitter.lua`.
