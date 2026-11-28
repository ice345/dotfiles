require("config.neovide")
vim.opt.termguicolors = true
vim.env.TERM = "xterm-kitty"
vim.env.COLORTERM = "truecolor"

-- 全局
vim.opt.clipboard = ""

-- Clipboard defaults, while preserving explicit registers such as "a and "_.
-- Expression mappings retain Vim's count/operator-pending behavior.
for _, key in ipairs({ "y", "p", "P", "x", "d", "c" }) do
  local operator = key
  vim.keymap.set({ "n", "x" }, operator, function()
    if vim.v.register ~= '"' then
      return operator
    end
    local register = (operator == "d" or operator == "c") and "_" or "+"
    return '"' .. register .. operator
  end, { expr = true, remap = false, desc = "Register-aware " .. operator })
end

-- Native unnamed yanks (including Reader cell operators) also reach the system
-- clipboard. Named and black-hole registers must never be copied over it.
vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("UserYankClipboard", { clear = true }),
  callback = function()
    local event = vim.v.event
    if event.operator == "y" and (event.regname == "" or event.regname == '"') then
      pcall(vim.fn.setreg, "+", event.regcontents, event.regtype)
    end
  end,
})

vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { noremap = true })
-- vim.g.mapleader = ","
vim.opt.exrc = true -- Enable per-directory .nvimrc/.vimrc/.nvim.lua files
vim.opt.secure = true -- Disable potentially unsafe commands in .nvimrc/.vimrc/.nvim.lua files

-- set up the specific lines and columns to avoid ugly black line at the bottom of the screen
-- while the neovide is installed by pacman or yay
-- if vim.g.neovide then
--   vim.g.neovide_remember_window_size = true
--   vim.o.lines = 30
--   vim.o.columns = 120
-- end

-- init.lua
if vim.g.vscode then
  -- VSCode-specific setup
  vim.opt.number = true -- Disable Neovim line numbers (VSCode handles it)
  vim.opt.relativenumber = true -- Enable relative numbers
  vim.opt.clipboard = "unnamedplus"
  vim.api.nvim_create_autocmd("CursorHold", {
    pattern = "*",
    callback = function()
      vim.lsp.buf.hover()
      vim.o.updatetime = 1000
    end,
  })
  -- Bootstrap lazy.nvim (minimal setup for VSCode)
  local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
  if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
      "git",
      "clone",
      "--filter=blob:none",
      "https://github.com/folke/lazy.nvim.git",
      "--branch=stable",
      lazypath,
    })
  end
  vim.opt.rtp:prepend(lazypath)

  -- Load a minimal or VSCode-compatible plugin set
  -- require("lazy").setup({
  --   -- Example: Only load plugins that work in VSCode
  --   { "folke/which-key.nvim" }, -- Safe for VSCode
  --   -- Add other VSCode-compatible plugins here
  -- })
else
  -- Standalone Neovim with full LazyVim setup
  require("config.lazy") -- Load your existing LazyVim config
end
