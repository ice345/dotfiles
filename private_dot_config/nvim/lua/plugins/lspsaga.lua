-- ~/.config/nvim/lua/plugins/lspsaga.lua
return {
  "nvimdev/lspsaga.nvim",
  event = "LspAttach",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
    "nvim-treesitter/nvim-treesitter",
  },
  config = function()
    require("lspsaga").setup({
      ui = {
        border = "rounded",
        title = true,
        winblend = 10,
      },
      hover = {
        max_width = 0.7,
      },
      lightbulb = {
        enable = false, -- 你可以根据需要开启
      },
    })

    -- 映射快捷键
    local keymap = vim.keymap.set
    local opts = { noremap = true, silent = true }

    -- 悬停文档（可滚动，支持j/k）
    keymap("n", "K", "<cmd>Lspsaga hover_doc<CR>", opts)

    -- 代码跳转预览
    keymap("n", "gp", "<cmd>Lspsaga peek_definition<CR>", opts)

    -- 查看实现
    keymap("n", "gi", "<cmd>Lspsaga finder imp<CR>", opts)

    -- 查看引用
    keymap("n", "gr", "<cmd>Lspsaga finder ref<CR>", opts)

    -- 显示代码操作
    keymap("n", "<leader>ca", "<cmd>Lspsaga code_action<CR>", opts)

    -- 显示诊断信息
    keymap("n", "<leader>cd", "<cmd>Lspsaga show_line_diagnostics<CR>", opts)
  end,
}
