-- Engine de Autocompletar (nvim-cmp) + snippets
return {
  "hrsh7th/nvim-cmp",
  event = "InsertEnter",
  dependencies = {
    "hrsh7th/cmp-nvim-lsp",
    "hrsh7th/cmp-nvim-lsp-signature-help", -- mostra os parâmetros enquanto digita f(
    "hrsh7th/cmp-buffer",
    "hrsh7th/cmp-path",
    "saadparwaiz1/cmp_luasnip",
    {
      "L3MON4D3/LuaSnip",
      dependencies = { "rafamadriz/friendly-snippets" }, -- snippets prontos (estilo VSCode)
      config = function() require("luasnip.loaders.from_vscode").lazy_load() end,
    },
  },
  config = function()
    local cmp = require("cmp")
    local luasnip = require("luasnip")

    -- Sem sugestões dentro de comentários (senão "//" lista diretórios e o Enter aceita um)
    local default_enabled = require("cmp.config.default")().enabled
    local function in_comment()
      local ok, parser = pcall(vim.treesitter.get_parser, 0)
      if not ok or not parser then return false end
      parser:parse() -- a árvore pode estar atrasada em relação ao que foi digitado
      return require("cmp.config.context").in_treesitter_capture("comment")
    end

    cmp.setup({
      enabled = function() return default_enabled() and not in_comment() end,
      snippet = {
        expand = function(args) luasnip.lsp_expand(args.body) end,
      },
      window = {
        completion = cmp.config.window.bordered(),
        documentation = cmp.config.window.bordered(),
      },
      sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "nvim_lsp_signature_help" },
        { name = "luasnip" },
        { name = "path" },
      }, {
        { name = "buffer" },
      }),
      mapping = cmp.mapping.preset.insert({
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<C-e>"] = cmp.mapping.abort(),
        ["<CR>"] = cmp.mapping.confirm({ select = true }),
        ["<C-d>"] = cmp.mapping.scroll_docs(4),
        ["<C-u>"] = cmp.mapping.scroll_docs(-4),
        -- Tab: próxima sugestão → próximo campo do snippet → Tab normal
        ["<Tab>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_next_item()
          elseif luasnip.locally_jumpable(1) then
            luasnip.jump(1)
          else
            fallback()
          end
        end, { "i", "s" }),
        -- Shift+Tab: sugestão anterior → campo anterior → desindenta a linha
        ["<S-Tab>"] = cmp.mapping(function()
          if cmp.visible() then
            cmp.select_prev_item()
          elseif luasnip.locally_jumpable(-1) then
            luasnip.jump(-1)
          else
            vim.api.nvim_feedkeys(vim.keycode("<C-d>"), "n", false)
          end
        end, { "i", "s" }),
      }),
    })
  end,
}
