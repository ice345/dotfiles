return {
  "norcalli/nvim-colorizer.lua",
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    require("colorizer").setup({
      "*", -- 所有文件类型都启用
    }, {
      RGB = true, -- #RGB
      RRGGBB = true, -- #RRGGBB
      RRGGBBAA = true, -- #RRGGBBAA
      rgb_fn = true, -- rgb() 函数支持
      hsl_fn = true, -- hsl() 函数支持
      css = true, -- 支持 css 特性
      css_fn = true, -- 支持 css 函数
      names = false, -- 不启用 'red'、'green' 这类名字
    })
  end,
}
