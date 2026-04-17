-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here

-- if vim.fn.argc() == 0 then
--   require("snacks.dashboard").open()
-- end

-- Markdown 拼写检查
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown" },
  callback = function()
    vim.opt_local.spell = false
  end,
})

-- Autoformat 设置函数
local set_autoformat = function(pattern, bool_val)
  vim.api.nvim_create_autocmd("FileType", {
    pattern = pattern,
    callback = function()
      vim.b.autoformat = bool_val
    end,
  })
end

-- 各语言设置
set_autoformat({ "c" }, false)
