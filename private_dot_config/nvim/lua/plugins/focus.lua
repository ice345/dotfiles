return {
  "nvim-focus/focus.nvim",
  event = "VeryLazy",
  config = function()
    require("focus").setup({
      enable = true,
      autoresize = {
        enable = true,
        width = 140, -- 主窗口宽度
        height = 999, -- 保证垂直分割时高度不变
      },
    })
  end,
}
