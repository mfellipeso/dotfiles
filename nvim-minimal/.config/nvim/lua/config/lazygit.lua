local M = {}

-- Open lazygit in a floating terminal that closes when lazygit exits.
function M.open()
  if vim.fn.executable("lazygit") == 0 then
    vim.notify("lazygit is not installed", vim.log.levels.ERROR)
    return
  end

  local root = vim.fs.root(0, ".git") -- before the float becomes the current buffer
  local width = math.floor(vim.o.columns * 0.9)
  local height = math.floor(vim.o.lines * 0.9)
  local buf = vim.api.nvim_create_buf(false, true)
  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    col = math.floor((vim.o.columns - width) / 2),
    row = math.floor((vim.o.lines - height) / 2) - 1,
  })

  vim.fn.jobstart({ "lazygit" }, {
    term = true,
    cwd = root,
    on_exit = function(_, code)
      if code ~= 0 then
        return -- keep the error on screen
      end
      local opened
      if vim.api.nvim_win_is_valid(win) then
        -- Editing a file from lazygit opens it in the float: move it to the main window.
        local shown = vim.api.nvim_win_get_buf(win)
        opened = shown ~= buf and shown or nil
        vim.api.nvim_win_close(win, true)
      end
      if opened then
        vim.api.nvim_set_current_buf(opened)
      end
      if vim.api.nvim_buf_is_valid(buf) then
        vim.api.nvim_buf_delete(buf, { force = true })
      end
      vim.cmd.checktime()
    end,
  })
  vim.cmd.startinsert()
end

return M
