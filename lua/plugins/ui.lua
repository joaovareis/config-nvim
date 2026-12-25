-- Interface: só a barra lateral de arquivos, sem ícones nem git
return {
  "nvim-tree/nvim-tree.lua",
  cmd = { "NvimTreeToggle", "NvimTreeFindFile" },
  keys = {
    { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "Explorador de arquivos" },
    { "<leader>E", "<cmd>NvimTreeFindFile<cr>", desc = "Mostrar arquivo atual no explorador" },
  },
  opts = {
    view = { width = 32 },
    renderer = {
      group_empty = true,
      icons = {
        show = { file = false, folder = false, git = false, modified = false, diagnostics = false, bookmarks = false },
        glyphs = { folder = { arrow_closed = "+", arrow_open = "-" } },
      },
    },
    filters = { dotfiles = false, custom = { "^.git$", "__pycache__" } },
    git = { enable = false },
    update_focused_file = { enable = true },
  },
}
