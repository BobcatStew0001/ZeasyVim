-- Language servers (code intelligence) + Mason (installs the tools).
-- To add a language: add its server name to `servers` and its Mason package to `tools`.
local servers = { "lua_ls", "pyright", "ruff" }
local tools = { "lua-language-server", "pyright", "ruff", "stylua", "tree-sitter-cli" }

return {
  {
    "mason-org/mason.nvim",
    cmd = "Mason",
    keys = { { "<leader>cm", "<cmd>Mason<cr>", desc = "Mason" } },
    opts = {},
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    opts = { ensure_installed = tools, run_on_start = true },
  },
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = { "mason-org/mason.nvim", "saghen/blink.cmp" },
    config = function()
      -- Tell every server what blink.cmp can do
      vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })

      vim.lsp.config("lua_ls", {
        settings = { Lua = { workspace = { checkThirdParty = false }, completion = { callSnippet = "Replace" } } },
      })

      -- Python: pyright for types / go-to-definition, ruff for linting and quick fixes.
      vim.lsp.config("pyright", {
        settings = {
          python = { analysis = { typeCheckingMode = "standard", autoImportCompletions = true } },
        },
      })
      vim.lsp.config("ruff", {
        on_attach = function(client) client.server_capabilities.hoverProvider = false end, -- let pyright own hover
      })

      vim.lsp.enable(servers)

      vim.diagnostic.config({
        severity_sort = true,
        underline = true,
        virtual_text = { spacing = 4, prefix = "●" },
        float = { border = "rounded", source = true },
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = " ",
            [vim.diagnostic.severity.WARN] = " ",
            [vim.diagnostic.severity.HINT] = " ",
            [vim.diagnostic.severity.INFO] = " ",
          },
        },
      })

      -- LSP keymaps, only in buffers that have a server attached (LazyVim layout)
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("zeasyvim-lsp", { clear = true }),
        callback = function(event)
          local function map(keys, fn, desc, mode)
            vim.keymap.set(mode or "n", keys, fn, { buffer = event.buf, desc = desc })
          end
          map("gd", function() Snacks.picker.lsp_definitions() end, "Goto Definition")
          map("gr", function() Snacks.picker.lsp_references() end, "References")
          map("gI", function() Snacks.picker.lsp_implementations() end, "Goto Implementation")
          map("gy", function() Snacks.picker.lsp_type_definitions() end, "Goto Type Definition")
          map("gD", vim.lsp.buf.declaration, "Goto Declaration")
          map("K", vim.lsp.buf.hover, "Hover Docs")
          map("gK", vim.lsp.buf.signature_help, "Signature Help")
          map("<C-k>", vim.lsp.buf.signature_help, "Signature Help", "i")
          map("<leader>ca", vim.lsp.buf.code_action, "Code Action", { "n", "x" })
          map("<leader>cr", vim.lsp.buf.rename, "Rename Symbol")
          map("<leader>cR", function() Snacks.rename.rename_file() end, "Rename File")
          map("<leader>cl", "<cmd>checkhealth vim.lsp<cr>", "LSP Info")
          map("<leader>co", function()
            vim.lsp.buf.code_action({ apply = true, context = { only = { "source.organizeImports" }, diagnostics = {} } })
          end, "Organize Imports")
          map("]]", function() Snacks.words.jump(1) end, "Next Reference")
          map("[[", function() Snacks.words.jump(-1) end, "Prev Reference")
        end,
      })
    end,
  },
  -- Better Lua help while editing this config
  { "folke/lazydev.nvim", ft = "lua", opts = { library = { { path = "${3rd}/luv/library", words = { "vim%.uv" } } } } },
}
