# ZeasyVim

A personal Neovim config with the look and feel of [LazyVim](https://github.com/LazyVim/LazyVim), built from scratch on [lazy.nvim](https://github.com/folke/lazy.nvim).
It runs as its own app (`NVIM_APPNAME=zeasyvim`, started with `zvim`), so it never touches an existing Neovim config.

**New here? Read the [User Guide](GUIDE.md)** for every shortcut and command.

## Features

| Area | What you get |
| --- | --- |
| Colors | tokyonight (moon), catppuccin as a spare, live picker with `Space u C` |
| Look | ZeasyVim dashboard, bufferline tabs, lualine status bar, noice command line, indent guides |
| Shortcuts | which-key hints, LazyVim-style Space groups, `jj` exits insert mode, `Ctrl+s` saves, `Space h` returns to the dashboard |
| Autocomplete | blink.cmp with snippets, docs popup and signature help |
| Python | pyright (types, go to definition), ruff (lint, organize imports, format on save), venv picker, `Space r` saves and runs the file in a terminal split |
| Files / search | snacks picker (fuzzy find, grep) and file explorer |
| Git | gitsigns in the gutter, lazygit, git log / status pickers |
| Extras | trouble problems panel, todo-comments, grug-far find & replace, flash jump, sessions |

## Install on Windows

Run these in **PowerShell** inside **Windows Terminal**.

**1. Install the tools**

```powershell
winget install Neovim.Neovim Git.Git OpenJS.NodeJS.LTS BurntSushi.ripgrep.MSVC sharkdp.fd JesseDuffield.lazygit LLVM.LLVM
```

If an ID is not found, look it up with `winget search <name>`. Close and reopen the terminal afterwards so the new tools are on your PATH.

**2. Install a Nerd Font** (needed for icons)

1. Download *JetBrainsMono Nerd Font* from [nerdfonts.com](https://www.nerdfonts.com/font-downloads) and extract it.
2. Select the `.ttf` files, right-click, **Install** (Windows 11: **Show more options → Install for all users**). If Install is greyed out on a network drive, copy the folder to your Desktop first.
3. Windows Terminal → `Ctrl+,` → **Profiles → Defaults → Appearance → Font face** → *JetBrainsMono Nerd Font* (Mono if listed) → Save.

**3. Clone the config**

```powershell
git clone https://github.com/BobcatStew0001/ZeasyVim $env:LOCALAPPDATA\zeasyvim
```

**4. Add the `zvim` command**

```powershell
if (!(Test-Path $PROFILE)) { New-Item -Force $PROFILE | Out-Null }
Add-Content $PROFILE 'function zvim { $env:NVIM_APPNAME="zeasyvim"; nvim @args; Remove-Item Env:NVIM_APPNAME }'
. $PROFILE
```

If you see *"running scripts is disabled on this system"*, allow your profile to run once, then reload it:

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
. $PROFILE
```

**5. First launch**

Run `zvim`. Plugins install first, then Mason installs pyright, ruff, lua-language-server, stylua and tree-sitter-cli (`:Mason` shows progress).
When it is done, quit with `Space q q`, start `zvim` again and run `:checkhealth` to spot anything missing.

## Install on macOS

Run these in **Terminal** (or iTerm2 / WezTerm / Ghostty).

**1. Install the tools** with [Homebrew](https://brew.sh)

```sh
xcode-select --install   # C compiler (skip if already installed)
brew install neovim git node ripgrep fd lazygit
```

**2. Install a Nerd Font**

```sh
brew install --cask font-jetbrains-mono-nerd-font
```

Then pick *JetBrainsMono Nerd Font* in your terminal's settings (Terminal: **Settings → Profiles → Text → Font**).

**3. Clone the config**

```sh
git clone https://github.com/BobcatStew0001/ZeasyVim ~/.config/zeasyvim
```

**4. Add the `zvim` command** (macOS uses zsh by default)

```sh
echo 'alias zvim="NVIM_APPNAME=zeasyvim nvim"' >> ~/.zshrc
source ~/.zshrc
```

**5. First launch:** run `zvim`, let plugins and Mason finish, quit with `Space q q`, start again and run `:checkhealth`.

## Install on Linux

Run these in your terminal. Neovim must be **0.11.2 or newer** (`nvim --version`); many distro packages are older, so the commands below use the official release where needed.

**1. Install the tools**

Ubuntu / Debian:

```sh
sudo apt update
sudo apt install -y git build-essential curl unzip ripgrep fd-find nodejs npm
# Neovim (official release, apt's version is often too old)
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
sudo rm -rf /opt/nvim && sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
```

Fedora:

```sh
sudo dnf install -y neovim git gcc make curl unzip ripgrep fd-find nodejs lazygit
```

Arch:

```sh
sudo pacman -S --needed neovim git base-devel curl unzip ripgrep fd nodejs npm lazygit
```

lazygit on Ubuntu / Debian: see the [lazygit install page](https://github.com/jesseduffield/lazygit#installation) (optional, only needed for `Space g g`).

**2. Install a Nerd Font**

```sh
mkdir -p ~/.local/share/fonts
curl -LO https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip
unzip -o JetBrainsMono.zip -d ~/.local/share/fonts/JetBrainsMono
fc-cache -f
```

Then pick *JetBrainsMono Nerd Font* in your terminal's preferences.

**3. Clone the config**

```sh
git clone https://github.com/BobcatStew0001/ZeasyVim ~/.config/zeasyvim
```

**4. Add the `zvim` command** (use `~/.bashrc` for bash, `~/.zshrc` for zsh)

```sh
echo 'alias zvim="NVIM_APPNAME=zeasyvim nvim"' >> ~/.bashrc
source ~/.bashrc
```

**5. First launch:** run `zvim`, let plugins and Mason finish, quit with `Space q q`, start again and run `:checkhealth`.

On macOS and Linux, pull updates with `cd ~/.config/zeasyvim && git pull`.

## Keeping machines in sync

- `lazy-lock.json` pins every plugin version, so every machine gets the same setup.
- Pull the latest config on any machine:
  ```powershell
  cd $env:LOCALAPPDATA\zeasyvim
  git pull
  ```
  then start `zvim` and run `:Lazy sync`.
- After changing settings or running `:Lazy update`, commit and push from that folder.

## Troubleshooting

| Problem | Fix |
| --- | --- |
| `zvim` not recognized | Run `. $PROFILE` or open a new PowerShell window |
| `nvim` not recognized | Reopen the terminal after installing Neovim |
| Boxes or `?` instead of icons | Nerd Font not installed or not selected in Windows Terminal |
| Python / bash parsers missing in `:checkhealth` | Make sure LLVM (C compiler) and tree-sitter-cli are installed, restart, then `:TSUpdate` |
| `Space c v` does nothing | Install `fd` (`winget install sharkdp.fd`) |
| No completion or go to definition in Python | Check `:Mason` shows pyright installed and Node.js is on PATH |

## Layout

```
init.lua              -- loads the config modules in order
lua/config/
  options.lua         -- leader key, line numbers, tabs, clipboard
  lazy.lua            -- bootstraps lazy.nvim and loads lua/plugins/
  keymaps.lua         -- general keymaps
  autocmds.lua        -- yank highlight, restore cursor, indent per filetype
lua/plugins/          -- one file per feature; add a file to add a feature
  colorscheme.lua  ui.lua  completion.lua  lsp.lua  python.lua
  formatting.lua   treesitter.lua  editor.lua
GUIDE.md              -- user guide: every shortcut and command
```
