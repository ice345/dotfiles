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

-- macism change keyboard
if vim.fn.executable("macism") == 1 then
  local function get_im()
    return vim.fn.system("macism"):gsub("%s+", "")
  end

  vim.g.prev_im = nil

  vim.api.nvim_create_autocmd("InsertLeave", {
    callback = function()
      vim.g.prev_im = get_im()
      vim.system({ "macism", "com.apple.keylayout.ABC" })
    end,
  })

  vim.api.nvim_create_autocmd("InsertEnter", {
    callback = function()
      if vim.g.prev_im then
        vim.system({ "macism", vim.g.prev_im })
      end
    end,
  })
end
