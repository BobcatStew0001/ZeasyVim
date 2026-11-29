-- General keymaps (plugin keymaps live next to their plugin in lua/plugins/).
-- Groups follow LazyVim: b buffer, c code, f file, g git, s search, u toggle, w window, x diagnostics.
local map = vim.keymap.set

-- Exit insert mode by typing jj quickly (Esc still works too)
map("i", "jj", "<esc>", { desc = "Exit Insert Mode" })

-- Save like any IDE
map({ "n", "i", "x", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save File" })

-- Move between windows with Ctrl + h/j/k/l
map("n", "<C-h>", "<C-w>h", { desc = "Go to Left Window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to Lower Window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to Upper Window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to Right Window" })

-- Resize windows with Ctrl + arrows
map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase Window Height" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease Window Height" })
map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease Window Width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase Window Width" })

-- Move lines up/down with Alt + j/k (like Alt+Up/Down in VSCode)
map("n", "<A-j>", "<cmd>m .+1<cr>==", { desc = "Move Line Down" })
map("n", "<A-k>", "<cmd>m .-2<cr>==", { desc = "Move Line Up" })
map("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Line Down" })
map("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Line Up" })
map("v", "<A-j>", ":m '>+1<cr>gv=gv", { desc = "Move Selection Down", silent = true })
map("v", "<A-k>", ":m '<-2<cr>gv=gv", { desc = "Move Selection Up", silent = true })

-- Buffers (open files) — Shift+h / Shift+l cycles the tabs at the top
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next Buffer" })
map("n", "<leader>bb", "<cmd>e #<cr>", { desc = "Switch to Other Buffer" })

-- Keep the selection when indenting in visual mode
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Clear search highlight with Esc
map({ "i", "n" }, "<esc>", "<cmd>noh<cr><esc>", { desc = "Escape and Clear hlsearch" })

-- Windows
map("n", "<leader>-", "<C-w>s", { desc = "Split Window Below" })
map("n", "<leader>|", "<C-w>v", { desc = "Split Window Right" })
map("n", "<leader>wd", "<C-w>c", { desc = "Delete Window" })

-- Files / quit
map("n", "<leader>fn", "<cmd>enew<cr>", { desc = "New File" })
map("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit All" })
map("n", "<leader>l", "<cmd>Lazy<cr>", { desc = "Lazy (plugins)" })

-- Home: jump back to the start screen (snacks dashboard)
map("n", "<leader>h", function() Snacks.dashboard() end, { desc = "Home (Dashboard)" })

-- Run: save the current Python file, then run it in a terminal split at the bottom.
-- The split stays open after the script ends so you can read the output (:q closes it).
-- Running again replaces the old split instead of stacking new ones.
-- Uses Neovim's built-in terminal: snacks' auto_close = false made :qa hang.
local run_buf
map("n", "<leader>r", function()
  if vim.bo.filetype ~= "python" then
    vim.notify("Run only works on Python files", vim.log.levels.WARN)
    return
  end
  vim.cmd("write")
  local file = vim.fn.expand("%:p")
  if run_buf and vim.api.nvim_buf_is_valid(run_buf) then
    vim.api.nvim_buf_delete(run_buf, { force = true }) -- also closes its window
  end
  vim.cmd("botright split")
  vim.cmd("resize " .. math.floor(vim.o.lines * 0.3))
  vim.cmd("enew")
  run_buf = vim.api.nvim_get_current_buf()
  vim.fn.jobstart({ "python", file }, { term = true })
end, { desc = "Run Python File" })

-- Diagnostics (errors / warnings)
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line Diagnostics" })
map("n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, { desc = "Next Diagnostic" })
map("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, { desc = "Prev Diagnostic" })
map("n", "]e", function() vim.diagnostic.jump({ count = 1, severity = vim.diagnostic.severity.ERROR, float = true }) end, { desc = "Next Error" })
map("n", "[e", function() vim.diagnostic.jump({ count = -1, severity = vim.diagnostic.severity.ERROR, float = true }) end, { desc = "Prev Error" })

-- Toggles
map("n", "<leader>ul", function() vim.opt.relativenumber = not vim.opt.relativenumber:get() end, { desc = "Toggle Relative Numbers" })
map("n", "<leader>uw", function() vim.opt.wrap = not vim.opt.wrap:get() end, { desc = "Toggle Word Wrap" })
map("n", "<leader>uh", function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled()) end, { desc = "Toggle Inlay Hints" })

-- Terminal: Esc Esc leaves terminal mode
map("t", "<esc><esc>", "<c-\\><c-n>", { desc = "Exit Terminal Mode" })
