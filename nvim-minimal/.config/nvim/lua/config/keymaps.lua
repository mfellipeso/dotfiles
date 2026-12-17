local map = vim.keymap.set

-- Insert mode
map("i", { "jk", "jj" }, "<Esc>", { desc = "Exit insert mode" })

-- Find
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Find files" })
map("n", "<leader>/", "<cmd>Telescope live_grep<cr>", { desc = "Search text" })
map("n", "<leader>,", "<cmd>Telescope buffers<cr>", { desc = "Find buffers" })
map("n", "<Esc>", function()
  vim.cmd.nohlsearch()
  -- <C-l>, the default key that clears multicursors (Q), is used for windows below.
  vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1)
end, { desc = "Clear search highlight and multicursors" })

-- Jump: type some text, then the label shown next to the match
map({ "n", "x", "o" }, "s", function()
  require("flash").jump()
end, { desc = "Jump to text" })

-- Files
map({ "n", "i", "x" }, "<C-s>", "<Esc><cmd>write<cr>", { desc = "Save file" })
map("n", "<leader>e", "<cmd>Oil<cr>", { desc = "Open file's directory" })

-- Git
map("n", "<leader>gg", require("config.lazygit").open, { desc = "Open lazygit" })

-- Buffers
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Previous buffer" })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer" })

-- Windows
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

-- LSP, only in buffers with a server attached. Built-in defaults: grn (rename),
-- gra (code action), grr (references), gri (implementation), K (hover).
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("config.keymaps", {}),
  callback = function(ev)
    map("n", "gd", vim.lsp.buf.definition, { buf = ev.buf, desc = "Go to definition" })
  end,
})
