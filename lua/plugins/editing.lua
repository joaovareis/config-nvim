-- Edição: fechar pares, surround, formatação
return {
  -- Fecha parênteses, colchetes e aspas automaticamente
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    dependencies = { "hrsh7th/nvim-cmp" },
    config = function()
      require("nvim-autopairs").setup({ check_ts = true })
      -- Ao aceitar uma função no autocompletar, já coloca o "()"
      local cmp_autopairs = require("nvim-autopairs.completion.cmp")
      require("cmp").event:on("confirm_done", cmp_autopairs.on_confirm_done())
    end,
  },

  -- Envolver/trocar/remover pares: ysiw" (envolve palavra com "), cs"' (troca), ds( (remove)
  { "kylechui/nvim-surround", event = "VeryLazy", opts = {} },

  -- Formatação sob demanda (<leader>cf). Não formata ao salvar.
  {
    "stevearc/conform.nvim",
    cmd = "ConformInfo",
    keys = {
      {
        "<leader>cf",
        function() require("conform").format({ async = true, lsp_format = "fallback" }) end,
        mode = { "n", "x" },
        desc = "Formatar arquivo/seleção",
      },
    },
    opts = {
      formatters_by_ft = {
        python = { "ruff_format" },
        c = { "clang_format" },
        cpp = { "clang_format" },
      },
    },
  },
}
