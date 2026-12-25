local map = vim.keymap.set

-- ── Comentar (Ctrl+/ como no VSCode; Alt+/ também) ──────────────────────────
-- Usa o `gc` nativo do nvim (≥ 0.10). Terminais antigos mandam Ctrl+/ como <C-_>.
for _, key in ipairs({ "<C-/>", "<C-_>", "<M-/>" }) do
  map("n", key, "gcc", { remap = true, desc = "Comentar linha" })
  map("x", key, "gcgv", { remap = true, desc = "Comentar seleção" })
  map("i", key, "<C-o>gcc", { remap = true, desc = "Comentar linha" })
end

-- ── Indentar com Tab / Shift+Tab ────────────────────────────────────────────
-- Na seleção: indenta/desindenta e mantém a seleção (dá p/ apertar várias vezes)
map("x", "<Tab>", ">gv", { desc = "Indentar seleção" })
map("x", "<S-Tab>", "<gv", { desc = "Desindentar seleção" })
-- No modo normal, Shift+Tab desindenta a linha (Tab fica livre: é o "avançar" do Ctrl+O)
map("n", "<S-Tab>", "<<", { desc = "Desindentar linha" })
-- No modo inserção, Tab/Shift+Tab são tratados no nvim-cmp (lua/plugins/completion.lua)

-- ── Mover linhas com Alt+↑/↓ (como no VSCode) ───────────────────────────────
map("n", "<M-Up>", "<cmd>m .-2<cr>==", { desc = "Mover linha p/ cima" })
map("n", "<M-Down>", "<cmd>m .+1<cr>==", { desc = "Mover linha p/ baixo" })
map("x", "<M-Up>", ":m '<-2<cr>gv=gv", { desc = "Mover seleção p/ cima", silent = true })
map("x", "<M-Down>", ":m '>+1<cr>gv=gv", { desc = "Mover seleção p/ baixo", silent = true })

-- ── Gerais ──────────────────────────────────────────────────────────────────
map({ "n", "i", "x" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Salvar" })
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Limpar destaque da busca" })
map("n", "<leader>x", "<cmd>bdelete<cr>", { desc = "Fechar arquivo (buffer)" })
-- Trocar de arquivo aberto: [b / ]b (nativo do nvim)

-- Erros/avisos
map("n", "<leader>d", vim.diagnostic.open_float, { desc = "Ver erro da linha" })

-- Remove os atalhos LSP nativos "gr*" do nvim 0.11+ (grn, grr, gra...) para o
-- `gr` (referências, em lua/plugins/lsp.lua) não ficar esperando a 2ª tecla.
for _, k in ipairs({ "grn", "grr", "gra", "gri", "grt", "grx" }) do
  pcall(vim.keymap.del, "n", k)
  pcall(vim.keymap.del, "x", k)
end

-- j/k e as setas andam pela linha da tela quando a linha está quebrada.
-- Com um número antes (ex.: 5j), andam pela linha do arquivo.
for _, key in ipairs({ "j", "<Down>" }) do
  map({ "n", "x" }, key, "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
end
for _, key in ipairs({ "k", "<Up>" }) do
  map({ "n", "x" }, key, "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
end
-- No modo inserção também (com a lista de sugestões aberta, as setas escolhem a sugestão)
map("i", "<Down>", "<C-o>gj", { silent = true })
map("i", "<Up>", "<C-o>gk", { silent = true })

-- ── Copiar e colar com Ctrl+Shift+C / Ctrl+Shift+V ──────────────────────────
-- O Ctrl+Shift+V já é do kitty e funciona em qualquer modo. O Ctrl+Shift+C o kitty só
-- deixa passar para cá quando a variável in_editor existe (última linha do kitty.conf).
map("x", "<C-S-c>", '"+y', { desc = "Copiar seleção" })
map({ "n", "i" }, "<C-S-c>", "<Nop>", { desc = "Sem seleção: não faz nada" })
vim.api.nvim_create_autocmd({ "VimEnter", "VimResume", "UIEnter" }, {
  callback = function() vim.api.nvim_ui_send("\x1b]1337;SetUserVar=in_editor=MQ==\007") end,
})
vim.api.nvim_create_autocmd({ "VimLeave", "VimSuspend" }, {
  callback = function() vim.api.nvim_ui_send("\x1b]1337;SetUserVar=in_editor\007") end,
})
