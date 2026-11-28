-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Register-aware mappings in init.lua own clipboard defaults. Keeping the
-- unnamed register separate lets explicit "+d differ from an ordinary delete.
vim.opt.clipboard = ""

-- 这是 options.lua 文件的内容
vim.opt.number = true -- 显示行号
vim.opt.relativenumber = true -- 显示相对行号
vim.opt.virtualedit = "all"
vim.opt.shiftwidth = 2 -- 缩进宽度
vim.opt.tabstop = 2 -- Tab 的宽度
vim.opt.expandtab = true -- 将 Tab 转为空格
vim.opt.ignorecase = true -- 搜索时忽略大小写
vim.opt.smartcase = true -- 如果包含大写字母，搜索时区分大小写
vim.opt.visualbell = true

-- Keep normal break points and add common CJK punctuation. `linebreak` will
-- prefer these boundaries instead of cutting ordinary English words.
vim.opt.breakat = " ^I!@*-+;:,./?，。！？；：、）】》」』"

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown", "text", "typst" },
  callback = function()
    -- 超出窗口宽度时进行视觉换行
    vim.opt_local.wrap = true

    -- 尽量在空格或合适的边界处换行，避免拆开英文单词
    vim.opt_local.linebreak = true

    -- 软换行后的内容保持缩进
    vim.opt_local.breakindent = true

    -- 可选：标记软换行的延续行
    -- vim.opt_local.showbreak = "↳ "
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
