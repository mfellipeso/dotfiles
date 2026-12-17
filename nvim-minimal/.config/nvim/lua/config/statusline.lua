-- Status line using the terminal's ANSI colors, with the mode as the accent.
local black, red, green, yellow, blue, magenta, cyan = 0, 1, 2, 3, 4, 5, 6
-- Same shade as the cursor line in colors/colors.lua.
local surface = vim.o.background == "dark" and 236 or 254

local function mode(color)
  return {
    a = { fg = black, bg = color, gui = "bold" },
    b = { fg = color, bg = surface },
    c = {},
  }
end

require("lualine").setup({
  options = {
    theme = {
      normal = mode(blue),
      insert = mode(green),
      visual = mode(magenta),
      replace = mode(red),
      command = mode(yellow),
      terminal = mode(cyan),
      inactive = mode(blue),
    },
    globalstatus = true,
    section_separators = { left = "", right = "" },
    component_separators = "",
  },
  sections = {
    lualine_a = { "mode" },
    lualine_b = { "branch" },
    lualine_c = {
      { "filename", path = 1 },
      {
        "diff",
        diff_color = { added = { fg = green }, modified = { fg = yellow }, removed = { fg = red } },
      },
      {
        "diagnostics",
        diagnostics_color = {
          error = { fg = red },
          warn = { fg = yellow },
          info = { fg = blue },
          hint = { fg = cyan },
        },
      },
    },
    lualine_x = { "lsp_status" },
    lualine_y = { "progress" },
    lualine_z = { "location" },
  },
})
