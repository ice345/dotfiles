return {
  "chentoast/marks.nvim",
  event = "VeryLazy",
  config = function()
    require("marks").setup({
      default_mappings = true, -- 启用默认的 ]' 和 [' 快捷键跳转
      signs = true, -- 显示 signcolumn 标记
      mappings = {}, -- 你也可以自定义跳转映射
    })
  end,
}
