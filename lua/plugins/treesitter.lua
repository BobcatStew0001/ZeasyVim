-- Treesitter: accurate syntax colors, indentation and folding.
-- Parsers are compiled on first use; needs a C compiler and the tree-sitter CLI (Mason installs the CLI).
local parsers = { "bash", "json", "lua", "markdown", "markdown_inline", "python", "query", "toml", "vim", "vimdoc", "yaml" }

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local ts = require("nvim-treesitter")
      -- Install any missing parsers in the background (needs tree-sitter CLI on PATH)
      local function install_missing()
        local missing = vim.tbl_filter(function(p) return not vim.tbl_contains(ts.get_installed(), p) end, parsers)
        if #missing > 0 and vim.fn.executable("tree-sitter") == 1 then
          ts.install(missing)
        end
      end
      -- Wait until startup (and the dashboard) has finished drawing, so install messages
      -- can't collide with it (that collision caused E565 at startup).
      vim.api.nvim_create_autocmd("User", {
        pattern = "VeryLazy",
        once = true,
        callback = function() vim.schedule(install_missing) end,
      })
      -- First launch on a new machine: Mason installs tree-sitter-cli in the background, then we retry
      vim.api.nvim_create_autocmd("User", { pattern = "MasonToolsUpdateCompleted", callback = install_missing })

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("zeasyvim-treesitter", { clear = true }),
        callback = function(event)
          if pcall(vim.treesitter.start, event.buf) then
            vim.bo[event.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
}
