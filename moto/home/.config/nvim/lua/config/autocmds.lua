-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Remove trailing whitespace on save
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*",
  callback = function()
    local save_cursor = vim.fn.getpos(".")
    vim.cmd([[%s/\s\+$//e]])
    vim.fn.setpos(".", save_cursor)
  end,
})

-- Fall back to regex syntax when nothing is actually highlighting the buffer.
-- Snacks quickfile starts treesitter for the first file opened; with
-- nvim-treesitter disabled there are no queries for most languages, so it
-- clears b:syntax and leaves plain text.
vim.api.nvim_create_autocmd({ "BufWinEnter", "FileType" }, {
  group = vim.api.nvim_create_augroup("syntax_fallback", { clear = true }),
  callback = function(ev)
    vim.schedule(function()
      local buf = ev.buf
      if not vim.api.nvim_buf_is_valid(buf) then
        return
      end
      local ft = vim.bo[buf].filetype
      if ft == "" or vim.bo[buf].syntax ~= "" then
        return
      end
      local lang = vim.treesitter.language.get_lang(ft)
      if vim.treesitter.highlighter.active[buf] and lang and vim.treesitter.query.get(lang, "highlights") then
        return
      end
      vim.bo[buf].syntax = ft
    end)
  end,
})

-- write all buffers on focus change or buffer change.
vim.api.nvim_create_autocmd({ "BufLeave", "FocusLost" }, {
  pattern = "*",
  callback = function()
    vim.cmd("silent! wall")
  end,
})
