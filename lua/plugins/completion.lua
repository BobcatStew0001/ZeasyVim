-- Autocomplete popup (like IntelliSense) with snippets.
return {
  {
    "saghen/blink.cmp",
    version = "1.*", -- release builds ship a prebuilt fuzzy matcher, so no Rust toolchain needed
    event = { "InsertEnter", "CmdlineEnter" },
    dependencies = { "rafamadriz/friendly-snippets" },
    opts = {
      -- "enter": Enter accepts, Tab/Shift-Tab move through items and snippet fields, Ctrl+Space opens the menu
      keymap = {
        preset = "enter",
        ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
        ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
      },
      appearance = { nerd_font_variant = "mono" },
      completion = {
        accept = { auto_brackets = { enabled = true } },
        documentation = { auto_show = true, auto_show_delay_ms = 200 },
        ghost_text = { enabled = true },
        menu = { draw = { treesitter = { "lsp" } } },
      },
      signature = { enabled = true },
      sources = { default = { "lsp", "path", "snippets", "buffer" } },
      cmdline = { enabled = true },
    },
  },
}
