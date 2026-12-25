-- LSP: Pyright (com .venv), clangd, bash, XML/xacro/urdf, CMake, ruff
-- Servidores instalados pelo Mason (:Mason); o clangd vem do sistema.
return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      { "mason-org/mason.nvim", opts = { ui = { border = "rounded" } } },
      "mason-org/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      -- Capacidades do autocompletar valem p/ todos os servidores
      vim.lsp.config("*", {
        capabilities = require("cmp_nvim_lsp").default_capabilities(),
      })

      -- Função que busca o executável do Python no .venv local
      local function get_python_path(root_dir)
        -- Check 1: Se o venv já estiver ativado no terminal
        if vim.env.VIRTUAL_ENV then
          return vim.env.VIRTUAL_ENV .. "/bin/python"
        end
        -- Check 2: Se existe a pasta .venv na raiz do projeto aberto
        local venv_path = (root_dir or vim.fn.getcwd()) .. "/.venv/bin/python"
        if vim.fn.executable(venv_path) == 1 then
          return venv_path
        end
        -- Check 3: Fallback para o Python do sistema
        return vim.fn.exepath("python3") or "python"
      end

      vim.lsp.config("pyright", {
        before_init = function(_, config)
          config.settings.python.pythonPath = get_python_path(config.root_dir)
        end,
        settings = {
          python = {
            analysis = {
              -- "off" = padrão do VSCode/Pylance: só imports, nomes indefinidos e sintaxe.
              -- "basic" acusa muitos erros de tipagem em código sem anotações.
              typeCheckingMode = "off",
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
            },
          },
        },
      })

      -- XML: xacro/urdf/sdf/launch já são tratados como xml (options.lua)
      vim.lsp.config("lemminx", {
        filetypes = { "xml", "xsd", "xsl", "xslt", "svg" },
        -- urdf/xacro não declaram schema: sem isso todo arquivo ganha um aviso inútil
        settings = { xml = { validation = { noGrammar = "ignore" } } },
      })

      -- Ruff ≥ 0.17 liga ~400 regras por padrão (estilo, logging, segurança...).
      -- Aqui volta às regras clássicas (erros de sintaxe, nomes indefinidos,
      -- imports não usados). Se o projeto tiver ruff.toml/pyproject.toml, ele vale.
      vim.lsp.config("ruff", {
        init_options = {
          settings = {
            configurationPreference = "filesystemFirst",
            lint = { select = { "E4", "E7", "E9", "F" } },
          },
        },
      })

      -- Mason instala e ativa automaticamente estes servidores
      require("mason-lspconfig").setup({
        ensure_installed = {
          "pyright",  -- Python (tipos, definição, etc.)
          "ruff",     -- Python (lint rápido + formatação)
          "bashls",   -- Bash
          "lemminx",  -- XML / xacro / urdf / launch
          "neocmake", -- CMakeLists.txt
        },
        automatic_enable = true,
      })

      -- C++ (rclcpp, PX4): clangd do sistema/container, se existir
      if vim.fn.executable("clangd") == 1 then
        vim.lsp.config("clangd", {
          cmd = { "clangd", "--background-index", "--header-insertion=never" },
        })
        vim.lsp.enable("clangd")
      end

      -- Atalhos quando um servidor LSP se conecta ao arquivo
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          local client = vim.lsp.get_client_by_id(ev.data.client_id)
          -- Hover fica com o pyright; o ruff só dá lint/formatação
          if client and client.name == "ruff" then
            client.server_capabilities.hoverProvider = false
          end

          local map = function(keys, fn, desc, mode)
            vim.keymap.set(mode or "n", keys, fn, { buffer = ev.buf, desc = desc })
          end
          local tb = function(picker) return "<cmd>Telescope " .. picker .. "<cr>" end
          map("gd", tb("lsp_definitions"), "Ir para definição")        -- F12 no VSCode
          map("<F12>", tb("lsp_definitions"), "Ir para definição")
          map("gD", vim.lsp.buf.declaration, "Ir para declaração")
          map("gr", tb("lsp_references"), "Referências")               -- Shift+F12
          map("gI", tb("lsp_implementations"), "Implementações")
          map("gy", tb("lsp_type_definitions"), "Definição do tipo")
          map("K", function() vim.lsp.buf.hover({ border = "rounded" }) end, "Documentação")
          map("<F2>", vim.lsp.buf.rename, "Renomear símbolo")
          map("<leader>cr", vim.lsp.buf.rename, "Renomear símbolo")
          map("<leader>ca", vim.lsp.buf.code_action, "Ações de código", { "n", "x" }) -- Ctrl+. no VSCode
          map("<C-.>", vim.lsp.buf.code_action, "Ações de código", { "n", "x" })
          map("<C-k>", function() vim.lsp.buf.signature_help({ border = "rounded" }) end, "Parâmetros da função", "i")
          -- C/C++: alternar entre .h e .cpp
          if client and client.name == "clangd" then
            map("<leader>ch", "<cmd>LspClangdSwitchSourceHeader<cr>", "Alternar .h/.cpp")
          end
        end,
      })
    end,
  },
}
