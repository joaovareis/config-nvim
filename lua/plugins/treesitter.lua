-- Destaque de Sintaxe Avançado (Treesitter)
return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").install({
      "python", "lua", "cpp", "c", "cmake", "xml", "yaml", "bash",
      -- markdown: usado nas janelas de documentação do LSP (hover)
      "markdown", "markdown_inline", "vim", "vimdoc", "json", "toml",
    })
    vim.api.nvim_create_autocmd("FileType", {
      callback = function() pcall(vim.treesitter.start) end,
    })
  end,
}
