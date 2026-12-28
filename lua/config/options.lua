local opt = vim.opt

-- Exibição de números nas linhas
opt.number = true
opt.relativenumber = true

-- Indentação de 4 espaços
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true

-- Destacar linha atual e busca inteligente
opt.cursorline = true
opt.ignorecase = true
opt.smartcase = true

-- Visual
opt.termguicolors = true
opt.signcolumn = "yes"      -- coluna fixa p/ erros (texto não "pula")
opt.scrolloff = 8
opt.wrap = true            -- quebra a linha longa na tela (o arquivo não muda)
opt.linebreak = true       -- quebra entre palavras, não no meio da palavra
opt.breakindent = true     -- a parte quebrada mantém a indentação da linha
opt.showbreak = "↪ "       -- marca o início de cada parte quebrada
opt.laststatus = 0          -- sem barra de status (Ctrl+G mostra arquivo e posição)
opt.ruler = false
opt.splitright = true
opt.splitbelow = true

-- Comportamento
opt.mouse = "a"
opt.undofile = true           -- desfazer persiste depois de fechar o arquivo
opt.updatetime = 250
opt.timeoutlen = 400

-- Filetypes do ROS
vim.filetype.add({
  extension = { xacro = "xml", urdf = "xml", sdf = "xml", launch = "xml" },
})

-- Enter (r) e o/O (o) não repetem o "//" na linha nova.
-- O schedule faz rodar depois do ftplugin, que liga essas opções de novo.
vim.api.nvim_create_autocmd("FileType", {
  callback = function(ev)
    vim.schedule(function()
      if not vim.api.nvim_buf_is_valid(ev.buf) then return end
      vim.api.nvim_buf_call(ev.buf, function() vim.opt_local.formatoptions:remove({ "r", "o" }) end)
    end)
  end,
})

-- Diagnósticos (erros/avisos do LSP) no estilo VSCode
vim.diagnostic.config({
  virtual_text = { prefix = "●", spacing = 2 },
  severity_sort = true,
  underline = true,
  update_in_insert = false,
  float = { border = "rounded", source = true },
})

-- Pisca o trecho copiado
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function() vim.hl.hl_op({ timeout = 150 }) end,
})

-- Guia de indentação: um • no começo de cada nível (nativo, sem plugin).
-- Acompanha o shiftwidth do arquivo; só em arquivos normais, não em painéis.
vim.api.nvim_create_autocmd({ "BufWinEnter", "FileType", "OptionSet" }, {
  callback = function(ev)
    if ev.event == "OptionSet" and not vim.tbl_contains({ "shiftwidth", "tabstop" }, ev.match) then return end
    if vim.bo.buftype ~= "" then
      vim.opt_local.list = false
      return
    end
    vim.opt_local.list = true
    vim.opt_local.listchars = {
      tab = "• ",
      leadmultispace = "•" .. string.rep(" ", math.max(vim.fn.shiftwidth(), 2) - 1),
      nbsp = "+",
    }
  end,
})
