-- telescope-fzf-native is written in C and must be compiled on install and update.
vim.api.nvim_create_autocmd("PackChanged", {
  group = vim.api.nvim_create_augroup("config.plugins", {}),
  callback = function(ev)
    if ev.data.spec.name == "telescope-fzf-native.nvim" and ev.data.kind ~= "delete" then
      local result = vim.system({ "make" }, { cwd = ev.data.path }):wait()
      if result.code ~= 0 then
        vim.notify("telescope-fzf-native build failed:\n" .. result.stderr, vim.log.levels.ERROR)
      end
    end
  end,
})

-- Managed by the built-in vim.pack. Update with :packupdate.
vim.pack.add({
  "https://github.com/stevearc/oil.nvim", -- edit directories like a buffer
  "https://github.com/folke/flash.nvim", -- jump to any text on screen
  "https://github.com/nvim-lualine/lualine.nvim", -- status line
  "https://github.com/neovim/nvim-lspconfig", -- ready-made server configs
  "https://github.com/mason-org/mason.nvim", -- installs language servers
  "https://github.com/mason-org/mason-lspconfig.nvim", -- enables whatever mason installs
  "https://github.com/nvim-lua/plenary.nvim", -- required by telescope
  { src = "https://github.com/nvim-telescope/telescope.nvim", version = vim.version.range("*") },
  "https://github.com/nvim-telescope/telescope-fzf-native.nvim", -- faster telescope sorting
})

require("telescope").load_extension("fzf")

require("flash").setup({
  -- Keep the native f, t, F and T.
  modes = { char = { enabled = false } },
})

require("oil").setup({
  -- Keep <C-h> and <C-l> for window navigation, and <C-s> for saving.
  keymaps = { ["<C-h>"] = false, ["<C-l>"] = false, ["<C-s>"] = false },
})
