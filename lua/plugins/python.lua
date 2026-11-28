-- Python extras. Pyright and ruff are set up in lsp.lua; this adds a virtualenv picker.
-- Tip: start ZeasyVim from inside an activated venv and pyright uses it automatically.
return {
  {
    "linux-cultist/venv-selector.nvim",
    -- venv-selector needs the `fd` search tool; skip it quietly on machines without fd
    cond = function() return vim.fn.executable("fd") == 1 or vim.fn.executable("fdfind") == 1 end,
    ft = "python",
    cmd = "VenvSelect",
    opts = { options = { notify_user_on_venv_activation = true } },
    keys = { { "<leader>cv", "<cmd>VenvSelect<cr>", desc = "Select Python Venv", ft = "python" } },
  },
}
