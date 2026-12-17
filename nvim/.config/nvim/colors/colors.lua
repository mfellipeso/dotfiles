-- Minimal colors, using the terminal's 16 ANSI colors.
vim.cmd.highlight("clear")
vim.g.colors_name = "colors"

local red, green, yellow, blue, cyan, gray = 1, 2, 3, 4, 6, 8
-- The exceptions: no ANSI color is subtle enough for the cursor line and the selection.
local dark = vim.o.background == "dark"
local cursorline = dark and 236 or 254
local selection = dark and 238 or 251

local groups = {
  -- Plain text: most of the code stays in the terminal's foreground
  Normal = {},
  Identifier = {},
  Operator = {},
  Delimiter = {},
  ["@variable"] = {},
  ["@lsp.type.namespace"] = {},

  -- Syntax
  Statement = { ctermfg = yellow, cterm = { bold = true } },
  Keyword = { link = "Statement" },
  String = { ctermfg = green },
  Comment = { ctermfg = gray },
  Function = { ctermfg = blue },
  Type = { ctermfg = cyan },
  Constant = { ctermfg = cyan },
  PreProc = { ctermfg = cyan },
  Special = { ctermfg = cyan },

  -- Diffs
  DiffAdd = { ctermfg = green },
  DiffDelete = { ctermfg = red },

  -- Interface
  LineNr = { ctermfg = gray },
  CursorLine = { ctermbg = cursorline },
  Visual = { ctermbg = selection },
  CursorLineNr = { ctermfg = yellow, cterm = { bold = true } },
  WinSeparator = { ctermfg = gray },
  Search = { ctermfg = 0, ctermbg = yellow },
  CurSearch = { ctermfg = 0, ctermbg = green },
  FlashLabel = { ctermfg = 0, ctermbg = red },
  Pmenu = { ctermfg = 15, ctermbg = gray },
  PmenuSel = { ctermfg = 0, ctermbg = yellow },
}

for name, spec in pairs(groups) do
  vim.api.nvim_set_hl(0, name, spec)
end
