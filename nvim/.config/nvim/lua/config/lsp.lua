-- Servers installed through :Mason are enabled automatically.
require("mason").setup()
require("mason-lspconfig").setup({
  -- Mason builds gopls with the local Go toolchain.
  ensure_installed = vim.fn.executable("go") == 1 and { "gopls", "rust_analyzer" }
    or { "rust_analyzer" },
})

vim.diagnostic.config({ virtual_text = true })

local group = vim.api.nvim_create_augroup("config.lsp", {})

-- Completion as you type
vim.api.nvim_create_autocmd("LspAttach", {
  group = group,
  callback = function(ev)
    local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
    if client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
    end
  end,
})

-- Format on save
vim.api.nvim_create_autocmd("BufWritePre", {
  group = group,
  callback = function(ev)
    if #vim.lsp.get_clients({ bufnr = ev.buf, method = "textDocument/formatting" }) > 0 then
      vim.lsp.buf.format({ bufnr = ev.buf, timeout_ms = 1000 })
    end
  end,
})
