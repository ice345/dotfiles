-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- 这是 options.lua 文件的内容
vim.opt.number = true -- 显示行号
vim.opt.relativenumber = true -- 显示相对行号
vim.opt.virtualedit = "all"
vim.opt.shiftwidth = 2 -- 缩进宽度
vim.opt.tabstop = 2 -- Tab 的宽度
vim.opt.expandtab = true -- 将 Tab 转为空格
vim.opt.ignorecase = true -- 搜索时忽略大小写
vim.opt.smartcase = true -- 如果包含大写字母，搜索时区分大小写
vim.opt.wrap = false -- 禁止自动换行
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown", -- 仅针对 markdown 文件
  callback = function()
    vim.opt_local.wrap = false -- 注意这里是 opt_local，强制覆盖当前窗口设置
  end,
})

-- vim.g.neovide_fullscreen = true -- Neovide 全屏模式
-- vim.opt.laststatus = 2
-- vim.opt.shortmess = vim.opt.shortmess + { a = true, t = true }
-- vim.cmdheight = 0

-- 禁止自动续行注释
vim.api.nvim_create_autocmd("FileType", {
  pattern = "*",
  callback = function()
    vim.opt.formatoptions:remove({ "c", "r", "o" })
  end,
})
