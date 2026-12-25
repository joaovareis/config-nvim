-- Tema "Treehouse" — mesmas cores do kitty (~/.config/kitty/current-theme.conf)
-- e do i3/i3status. Gerado com mini.base16 a partir de lua/config/palette.lua.
local p = require("config.palette")

return {
  "nvim-mini/mini.base16",
  lazy = false,
  priority = 1000,
  config = function()
    require("mini.base16").setup({ palette = p })
    vim.g.colors_name = "treehouse"

    local hl = function(name, opts) vim.api.nvim_set_hl(0, name, opts) end
    -- Ajustes finos
    hl("CursorLineNr", { fg = "#e55a1c", bold = true }) -- laranja do i3
    hl("Visual", { bg = p.base02 })
    hl("WinSeparator", { fg = p.base02 })
    hl("FloatBorder", { fg = p.base03, bg = p.base00 })
    hl("NormalFloat", { bg = p.base00 })
    hl("Comment", { fg = p.base03, italic = true })
    hl("@comment", { link = "Comment" })
    hl("Whitespace", { fg = p.base02 }) -- • da indentação
    hl("MatchParen", { fg = p.base07, bold = true, underline = true })
  end,
}
