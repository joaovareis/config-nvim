-- Busca de arquivos / texto / símbolos (usa rg e fd do sistema)
return {
  "nvim-telescope/telescope.nvim",
  cmd = "Telescope",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
  },
  keys = {
    { "<C-p>", "<cmd>Telescope find_files<cr>", desc = "Buscar arquivo" },
    { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Buscar arquivo" },
    { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Buscar texto no projeto" },
    { "<leader>fw", "<cmd>Telescope grep_string<cr>", desc = "Buscar palavra sob o cursor" },
    { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Arquivos abertos" },
    { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Arquivos recentes" },
    { "<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>", desc = "Símbolos do arquivo" },
    { "<leader>fS", "<cmd>Telescope lsp_dynamic_workspace_symbols<cr>", desc = "Símbolos do projeto" },
    { "<leader>fd", "<cmd>Telescope diagnostics<cr>", desc = "Erros/avisos" },
    { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Ajuda do nvim" },
  },
  config = function()
    local telescope = require("telescope")
    telescope.setup({
      defaults = {
        color_devicons = false,
        prompt_prefix = "> ",
        selection_caret = "> ",
        sorting_strategy = "ascending",
        layout_config = { prompt_position = "top" },
        file_ignore_patterns = { "%.git/", "__pycache__/" },
      },
      pickers = {
        find_files = { hidden = true },
      },
    })
    pcall(telescope.load_extension, "fzf")
  end,
}
