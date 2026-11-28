-- Editing helpers: git signs, problems panel, auto pairs, comments, TODOs, find & replace.
return {
  -- Git changes in the gutter + hunk actions
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      on_attach = function(buf)
        local gs = require("gitsigns")
        local function map(keys, fn, desc, mode)
          vim.keymap.set(mode or "n", keys, fn, { buffer = buf, desc = desc })
        end
        map("]h", function() gs.nav_hunk("next") end, "Next Git Change")
        map("[h", function() gs.nav_hunk("prev") end, "Prev Git Change")
        map("<leader>ghs", gs.stage_hunk, "Stage Hunk")
        map("<leader>ghr", gs.reset_hunk, "Reset Hunk")
        map("<leader>ghp", gs.preview_hunk_inline, "Preview Hunk")
        map("<leader>ghd", gs.diffthis, "Diff This File")
      end,
    },
  },

  -- Problems panel (like VSCode's Problems / Rider's Problems view)
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = {},
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Problems (Trouble)" },
      { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer Problems" },
      { "<leader>cs", "<cmd>Trouble symbols toggle<cr>", desc = "Symbols Outline" },
      { "<leader>xt", "<cmd>Trouble todo toggle<cr>", desc = "TODOs (Trouble)" },
    },
  },

  -- TODO / FIXME highlighting
  {
    "folke/todo-comments.nvim",
    event = { "BufReadPost", "BufNewFile" },
    opts = {},
    keys = { { "<leader>st", function() Snacks.picker.todo_comments() end, desc = "Search TODOs" } },
  },

  -- Find and replace across the project
  {
    "MagicDuck/grug-far.nvim",
    cmd = "GrugFar",
    opts = {},
    keys = { { "<leader>sr", function() require("grug-far").open() end, mode = { "n", "x" }, desc = "Search and Replace" } },
  },

  -- Auto-close brackets and quotes
  { "nvim-mini/mini.pairs", event = "InsertEnter", opts = {} },

  -- Better text objects (e.g. vaf = select a function, ciq = change inside quotes)
  { "nvim-mini/mini.ai", event = "VeryLazy", opts = {} },

  -- Add/change/delete surroundings: gsa (add), gsd (delete), gsr (replace)
  {
    "nvim-mini/mini.surround",
    keys = { { "gs", desc = "+surround" } },
    opts = { mappings = { add = "gsa", delete = "gsd", find = "gsf", find_left = "gsF", highlight = "gsh", replace = "gsr", update_n_lines = "gsn" } },
  },

  -- Jump anywhere on screen: press s then type 2 letters
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = {},
    keys = {
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash Jump" },
    },
  },

  -- Reopen your last session per folder
  {
    "folke/persistence.nvim",
    event = "BufReadPre",
    opts = {},
    keys = {
      { "<leader>qs", function() require("persistence").load() end, desc = "Restore Session" },
      { "<leader>ql", function() require("persistence").load({ last = true }) end, desc = "Restore Last Session" },
    },
  },
}
