-- Small quality-of-life automations.
local group = vim.api.nvim_create_augroup("zeasyvim", { clear = true })

-- Briefly highlight text you just yanked (copied)
vim.api.nvim_create_autocmd("TextYankPost", {
  group = group,
  callback = function() vim.hl.on_yank() end,
})

-- Reopen a file at the line you last left it
vim.api.nvim_create_autocmd("BufReadPost", {
  group = group,
  callback = function(event)
    local mark = vim.api.nvim_buf_get_mark(event.buf, '"')
    local lines = vim.api.nvim_buf_line_count(event.buf)
    if mark[1] > 0 and mark[1] <= lines then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Keep splits even when the terminal window is resized
vim.api.nvim_create_autocmd("VimResized", {
  group = group,
  callback = function() vim.cmd("tabdo wincmd =") end,
})

-- Lua and web files use 2-space indents; Python keeps the default 4
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = { "lua", "json", "yaml", "html", "css", "javascript", "typescript" },
  callback = function()
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
  end,
})

-- Close helper windows with q
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = { "help", "qf", "lspinfo", "checkhealth", "notify" },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = event.buf, silent = true })
  end,
})
