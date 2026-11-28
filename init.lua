-- ZeasyVim: a personal Neovim config with the look and feel of LazyVim.
-- Load order matters: options (sets <leader>) -> plugins -> keymaps/autocmds.
require("config.options")
require("config.lazy")
require("config.keymaps")
require("config.autocmds")
