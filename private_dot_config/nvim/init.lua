-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
require("config.neovide")
vim.opt.termguicolors = true
vim.env.TERM = "xterm-kitty"
vim.env.COLORTERM = "truecolor"
vim.o.clipboard = "unnamedplus" -- Use system clipboard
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
