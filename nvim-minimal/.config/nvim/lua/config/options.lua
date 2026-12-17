local opt = vim.o

-- Interface
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
-- The status line already shows the mode.
opt.showmode = false
opt.scrolloff = 4
opt.splitright = true
opt.splitbelow = true
opt.winborder = "rounded"
-- Use the terminal's 16 ANSI colors, so the local theme decides the palette.
opt.termguicolors = false
vim.cmd.colorscheme("colors")

-- Indentation
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2

-- Search
opt.ignorecase = true
opt.smartcase = true

-- Editing
opt.undofile = true
opt.completeopt = "menuone,noselect,popup"

-- Clipboard over SSH: copy through OSC 52, but paste what Neovim itself copied last.
-- Most terminals refuse OSC 52 reads, and Neovim would hang waiting for one.
if vim.env.SSH_CONNECTION then
  local osc52 = require("vim.ui.clipboard.osc52")

  local copied

  local function copy(reg)
    local send = osc52.copy(reg)
    return function(lines, regtype)
      copied = { lines, regtype }
      send(lines)
    end
  end

  local function paste()
    -- Nothing copied yet: use the register saved from the previous session.
    return copied
      or { vim.fn.split(vim.fn.getreg(""), "\n", true), vim.fn.getregtype(""):sub(1, 1) }
  end

  vim.g.clipboard = {
    name = "OSC 52",
    copy = { ["+"] = copy("+"), ["*"] = copy("*") },
    paste = { ["+"] = paste, ["*"] = paste },
  }
  opt.clipboard = "unnamedplus"
end
