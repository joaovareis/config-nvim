# Config do Neovim

Configuração para Python, C/C++ e arquivos do ROS (launch, xacro, urdf, sdf), com atalhos parecidos com os do VSCode.
Tema **Treehouse** (paleta em `lua/config/palette.lua`).

## Instalação

> [!IMPORTANT]
> Se você está vindo da documentação do pacote Harpia, não é necessário realizar os passos de instalação abaixo para ter o Neovim no contêiner. O tutorial abaixo é apenas para a instalação nativa. Tudo o que você precisa fazer é clonar o conteúdo do repositório para `~/.config/nvim/` ('git clone <url> ~/.config/nvim/').

**1. Requisitos**
- **Neovim 0.13 ou mais novo.** O do `apt` costuma ser antigo; baixe em [neovim/releases](https://github.com/neovim/neovim/releases).
- **tree-sitter-cli 0.26.1 ou mais novo**, para o destaque de sintaxe. Baixe em [tree-sitter/releases](https://github.com/tree-sitter/tree-sitter/releases) (não use o do npm).
- Os pacotes abaixo (Ubuntu/Debian):

```bash
sudo apt install git curl unzip gcc g++ make ripgrep fd-find nodejs npm python3-venv xclip
```

No Wayland, troque `xclip` por `wl-clipboard`. Para C/C++, instale também `clangd` e `clang-format`.

**2. Guarde a sua config atual, se tiver uma, e baixe esta**

```bash
mv ~/.config/nvim ~/.config/nvim.bak
git clone https://github.com/USUARIO/REPOSITORIO.git ~/.config/nvim
```

**3. Abra o `nvim` e espere.** Na primeira vez ele baixa sozinho os plugins, os servidores de linguagem e as gramáticas. Acompanhe com `:Lazy` e `:Mason`. Se algo ficar faltando, feche e abra de novo: ele tenta baixar o que falta. Se continuar, veja `:checkhealth`.

**4. Só para quem usa o kitty:** para o `Ctrl+Shift+C` copiar de dentro do Neovim, acrescente ao `~/.config/kitty/kitty.conf`:

```
map --when-focus-on var:in_editor ctrl+shift+c
```

## Antes de começar
`<leader>` = **Espaço**. Se esquecer algum atalho: `:Telescope keymaps`.
Sem barra de status: `Ctrl+G` mostra o arquivo e a posição.

Cada `•` no começo da linha é um nível de indentação (só visual, não vai para o arquivo).

## Edição (estilo VSCode)
| Atalho | O que faz |
|---|---|
| `Ctrl+/` ou `Alt+/` | Comenta/descomenta a linha ou a seleção |
| `Tab` / `Shift+Tab` (com seleção) | Indenta/desindenta o bloco (a seleção continua, dá p/ repetir) |
| `Shift+Tab` (normal ou inserção) | Desindenta a linha |
| `Alt+↑` / `Alt+↓` | Move a linha ou a seleção |
| `Ctrl+S` | Salva |
| `Ctrl+Shift+C` / `Ctrl+Shift+V` | Copia a seleção / cola (no kitty, ver o passo 4 da instalação) |
| `ysiw"` / `cs"'` / `ds(` | Envolve palavra com `"` / troca `"`→`'` / remove `(` |
| `<leader>cf` | Formata (ruff p/ Python, clang-format p/ C/C++). Não formata ao salvar |

## Autocompletar
| Atalho | O que faz |
|---|---|
| `Tab` / `Shift+Tab` | Próxima/anterior sugestão (ou próximo campo do snippet) |
| `Enter` | Aceita |
| `Ctrl+Space` | Abre as sugestões |
| `Ctrl+E` | Fecha |
| `Ctrl+D` / `Ctrl+U` | Rola a documentação da sugestão |
| `Ctrl+K` | Parâmetros da função |

## Código (LSP)
| Atalho | O que faz |
|---|---|
| `gd` ou `F12` | Ir para definição |
| `gr` | Referências |
| `gD` / `gI` / `gy` | Declaração / implementações / definição do tipo |
| `K` | Documentação do símbolo (`K` de novo entra na janela) |
| `F2` | Renomear |
| `Ctrl+.` ou `<leader>ca` | Ações de código (quick fix) |
| `<leader>d` | Ver o erro da linha |
| `[d` / `]d` | Erro anterior/próximo |
| `<leader>fd` | Lista de erros/avisos |
| `<leader>ch` | Alternar entre .h e .cpp (clangd) |

Servidores: pyright + ruff (Python, acha o `.venv`), clangd (C++, do sistema), bashls, lemminx (XML/xacro/urdf/launch), neocmake (CMake). Instalar ou atualizar: `:Mason`.

## Arquivos e busca
| Atalho | O que faz |
|---|---|
| `<leader>e` | Barra lateral de arquivos (`a` cria, `d` apaga, `r` renomeia, `g?` ajuda) |
| `<leader>E` | Mostra o arquivo atual na barra lateral |
| `Ctrl+P` ou `<leader>ff` | Buscar arquivo |
| `<leader>fg` | Buscar texto no projeto |
| `<leader>fw` | Buscar a palavra sob o cursor |
| `<leader>fb` / `<leader>fr` | Arquivos abertos / recentes |
| `<leader>fs` / `<leader>fS` | Símbolos do arquivo / do projeto |
| `[b` / `]b` | Arquivo aberto anterior/próximo |
| `<leader>x` | Fecha o arquivo |
| `<leader>fh` | Buscar na ajuda do Neovim |

## Estrutura
- `init.lua`: leader, carrega os módulos
- `lua/config/`: `options.lua`, `keymaps.lua`, `lazy.lua`, `palette.lua`
- `lua/plugins/`: `colorscheme`, `ui`, `telescope`, `treesitter`, `completion`, `lsp`, `editing`
- `lazy-lock.json`: versão exata de cada plugin
