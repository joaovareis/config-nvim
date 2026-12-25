-- Ponto de entrada. A config fica dividida em:
--   lua/config/options.lua  → opções do editor
--   lua/config/keymaps.lua  → atalhos gerais (comentar, indentar, etc.)
--   lua/config/lazy.lua     → gerenciador de plugins
--   lua/plugins/*.lua       → um arquivo por grupo de plugins
-- Atalhos resumidos no README.md desta pasta.

-- Leader precisa ser definida antes de carregar os plugins
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Desliga o netrw (o nvim-tree assume a navegação de arquivos)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("config.options")
require("config.keymaps")
require("config.lazy")
