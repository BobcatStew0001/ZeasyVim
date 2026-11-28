-- Editor options. See `:help option-list` for everything available.
local opt = vim.opt

-- Leader keys must be set BEFORE plugins load so their keymaps use Space.
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Line numbers: absolute number on the cursor line, relative elsewhere (LazyVim style).
-- Toggle relative numbers with <leader>ul if you prefer plain PyCharm-style numbers.
opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes" -- always show the gutter so text doesn't jump when git/diagnostic signs appear
opt.cursorline = true

-- Colors
opt.termguicolors = true

-- Indentation (Python-friendly defaults: 4 spaces)
opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.smartindent = true
opt.shiftround = true

-- Search
opt.ignorecase = true
opt.smartcase = true -- case-sensitive only when the search has a capital letter

-- Behaviour that feels like a regular IDE
opt.mouse = "a" -- mouse works everywhere
opt.clipboard = vim.env.SSH_CONNECTION and "" or "unnamedplus" -- share the system clipboard
opt.undofile = true -- undo history survives closing the file
opt.confirm = true -- ask to save instead of failing on :q
opt.splitright = true
opt.splitbelow = true
opt.scrolloff = 6
opt.wrap = false
opt.updatetime = 200
opt.timeoutlen = 300 -- which-key pops up faster
opt.completeopt = "menu,menuone,noselect"
opt.laststatus = 3 -- one global status line
opt.showmode = false -- lualine already shows the mode
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
opt.fillchars = { eob = " " }
opt.pumheight = 10
opt.winborder = "rounded" -- rounded borders on hover/signature popups (Neovim 0.11+)

-- Folding with Treesitter, everything open by default
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevel = 99
