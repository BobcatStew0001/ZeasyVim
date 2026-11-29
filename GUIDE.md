# ZeasyVim User Guide

## Getting started

Type `zvim` in PowerShell to open ZeasyVim, or `zvim shop.py` to open a file. Press **Space** and wait half a second: a hint box lists every shortcut that starts with Space.

**Modes.** Neovim has modes; the status bar (bottom left) shows which one you are in.

| Mode | What it is for | Enter it | Leave it |
| --- | --- | --- | --- |
| Normal | Moving around and running commands (the default) | `jj` or `Esc` from any mode | — |
| Insert | Typing text like a normal editor | `i` (before cursor), `a` (after), `o` (new line below) | `jj` or `Esc` |
| Visual | Selecting text | `v` (characters), `V` (lines) | `Esc` |
| Command | Typing `:` commands | `:` | `Enter` runs, `Esc` cancels |

**Reading the shortcuts below.** `Space f f` means press Space, then f, then f. `Ctrl+s` means hold Ctrl and press s. `gd` means press g then d in Normal mode.

**Start screen.** On launch you get the ZeasyVim dashboard: `f` find file, `n` new file, `g` find text, `r` recent files, `c` open the config, `l` plugins, `q` quit.

## Keymaps

Every shortcut below is defined in ZeasyVim's config; Space shortcuts are grouped by their second letter (b buffer, c code, f find, g git, q quit, s search, u toggle, w window, x problems). `Space s k` searches all of them live.

### Everyday basics

| Keys | Action |
| --- | --- |
| `jj` | Exit insert mode (Esc also works) |
| `Ctrl+s` | Save file (works in any mode) |
| `u` / `Ctrl+r` | Undo / redo |
| `Esc` | Clear search highlight |
| `Alt+j` / `Alt+k` | Move line or selection down / up |
| `<` / `>` (Visual) | Indent left / right, keeps selection |
| `s` + 2 letters | Jump anywhere on screen (flash) |
| `gcc` / `gc` (Visual) | Toggle comment on line / selection |
| `Space r` | Save and run this Python file in a terminal split (`:q` closes it) |
| `Space h` | Back to the dashboard (home screen) |
| `Space q q` | Quit everything |

### Autocomplete (while typing)

| Keys | Action |
| --- | --- |
| `Enter` | Accept suggestion |
| `Tab` / `Shift+Tab` | Next / previous suggestion, or jump between snippet fields |
| `Ctrl+Space` | Open suggestions |
| `Ctrl+e` | Close suggestions |
| `Ctrl+k` | Show function signature |

### Find and search

| Keys | Action |
| --- | --- |
| `Space Space` or `Space f f` | Find file by name |
| `Space f r` | Recent files |
| `Space f b` or `Space ,` | Open buffers (files) |
| `Space f c` | Find a ZeasyVim config file |
| `Space f n` | New file |
| `Space /` or `Space s g` | Find text in all files (grep) |
| `Space s w` | Search word under cursor / selection |
| `Space s b` | Search lines in this file |
| `Space s r` | Search and replace across files |
| `Space s s` / `Space s S` | Symbols in file / workspace |
| `Space s d` | Diagnostics list |
| `Space s t` | TODO comments |
| `Space s k` | All keymaps |
| `Space s h` | Help pages |
| `Space s R` | Resume last search |
| `Space e` | File explorer |

### Code (works when a language server is attached)

| Keys | Action |
| --- | --- |
| `gd` | Go to definition |
| `gr` | Find references (usages) |
| `gI` | Go to implementation |
| `gy` | Go to type definition |
| `gD` | Go to declaration |
| `K` | Hover docs |
| `gK` | Signature help |
| `]]` / `[[` | Next / previous use of the word under cursor |
| `Space c a` | Code action / quick fix |
| `Space c r` | Rename symbol |
| `Space c R` | Rename file |
| `Space c f` | Format file or selection |
| `Space c o` | Organize imports |
| `Space c s` | Symbols outline panel |
| `Space c d` | Show this line's diagnostics |
| `Space c v` | Pick Python virtualenv (needs `fd`) |
| `Space c l` | LSP health info |
| `Space c m` | Open Mason |

### Problems / diagnostics

| Keys | Action |
| --- | --- |
| `]d` / `[d` | Next / previous diagnostic |
| `]e` / `[e` | Next / previous error |
| `Space x x` | Problems panel (whole project) |
| `Space x X` | Problems panel (this file) |
| `Space x t` | TODOs panel |

### Buffers (tabs) and windows

| Keys | Action |
| --- | --- |
| `Shift+h` / `Shift+l` | Previous / next tab |
| `[b` / `]b` | Previous / next tab |
| `Space b b` | Switch to last file |
| `Space b d` | Close tab |
| `Space b o` | Close other tabs |
| `Space b p` | Pin tab |
| `Space -` / `Space \|` | Split below / right |
| `Space w d` | Close window |
| `Ctrl+h/j/k/l` | Move to left / lower / upper / right window |
| `Ctrl+arrows` | Resize window |

### Git

| Keys | Action |
| --- | --- |
| `Space g g` | Lazygit (full git UI) |
| `Space g s` | Git status |
| `Space g l` | Git log |
| `Space g b` | Blame this line |
| `]h` / `[h` | Next / previous changed block |
| `Space g h s` / `Space g h r` | Stage / reset changed block |
| `Space g h p` | Preview change inline |
| `Space g h d` | Diff this file |

### Text editing helpers

| Keys | Action |
| --- | --- |
| `gsa` + motion + char | Add surround, e.g. `gsaiw"` wraps a word in quotes |
| `gsd` + char | Delete surround |
| `gsr` + old + new | Replace surround |
| `vaf` / `vif` | Select around / inside a function call, e.g. `print(...)` |
| `ci"` / `ci(` | Change inside quotes / parens |

### Toggles, terminal, misc

| Keys | Action |
| --- | --- |
| `Space u l` | Relative line numbers on/off |
| `Space u w` | Word wrap on/off |
| `Space u h` | Inlay type hints on/off |
| `Space u f` | Format on save on/off |
| `Space u C` | Pick a colorscheme |
| `Ctrl+/` | Toggle terminal |
| `Esc Esc` (terminal) | Leave terminal mode |
| `Space n` | Notification history |
| `Space q s` / `Space q l` | Restore session for this folder / last session |
| `Space l` | Plugin manager (Lazy) |
| `Space ?` | Shortcuts for this file |
| `q` | Close help / quickfix windows |

## Commands

Type these in Normal mode after `:` and press Enter.

| Command | What it does |
| --- | --- |
| `:w` / `:q` / `:wq` | Save / quit / save and quit |
| `:qa!` | Quit everything without saving |
| `:e shop.py` | Open or create a file |
| `:Lazy` | Plugin manager: install, update (`U`), sync (`S`) |
| `:Lazy update` | Update all plugins, then commit `lazy-lock.json` |
| `:Mason` | Install / update language servers and tools |
| `:checkhealth` | Find missing tools or broken setup |
| `:checkhealth vim.lsp` | Which language servers are attached |
| `:ConformInfo` | Which formatter runs for this file |
| `:TSUpdate` | Install / update syntax parsers |
| `:VenvSelect` | Choose a Python virtualenv |
| `:Trouble diagnostics` | Open the problems panel |
| `:GrugFar` | Find and replace across files |
| `:colorscheme catppuccin` | Switch theme for this session |
| `:help <topic>` | Built-in help, e.g. `:help motion` |

`:Tutor` (the built-in tutorial) is turned off in ZeasyVim; run `nvim +Tutor` with plain Neovim to learn the basics.

## Python workflow

1. Open a terminal in your project folder and activate its venv (`.venv\Scripts\Activate.ps1`), then run `zvim .` so pyright uses that venv. Or pick one inside with `Space c v`.
2. Open a file with `Space Space`. Errors and warnings appear inline; `Space x x` lists them all.
3. Write code with autocomplete (`Enter` accepts). `K` shows docs, `gd` jumps to a definition.
4. Fix issues with `Space c a` (quick fix) and `Space c o` (organize imports).
5. Save with `Ctrl+s`: ruff sorts imports and formats the file automatically.
6. Run it with `Space r`: it saves and opens the output in a split at the bottom. Or use the terminal: `Ctrl+/`, then `python shop.py`.

## Customizing ZeasyVim

All settings live in `%LOCALAPPDATA%\zeasyvim` (open any file there with `Space f c`).

| To change | Edit |
| --- | --- |
| Options (numbers, tabs, clipboard) | `lua/config/options.lua` |
| General shortcuts (`jj`, `Ctrl+s`) | `lua/config/keymaps.lua` |
| Theme style (moon, storm, night, day) | `lua/plugins/colorscheme.lua` |
| Autocomplete keys | `lua/plugins/completion.lua` |
| Add a language server | `servers` and `tools` lists in `lua/plugins/lsp.lua` |
| Formatters per language | `lua/plugins/formatting.lua` |
| Add a plugin | A new file in `lua/plugins/` that returns `{ "owner/repo", opts = {} }` |

After a change: restart `zvim`, then `git commit` and `git push` so every machine gets it. On another machine, `git pull` in the config folder, then `:Lazy sync`.
