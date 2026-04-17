return {
  "mikesmithgh/kitty-scrollback.nvim",
  lazy = true,
  cmd = { "KittyScrollbackGenerateKittens", "KittyScrollbackCheckHealth" },
  event = { "User KittyScrollbackLaunch" },
  config = function()
    require("kitty-scrollback").setup({
      -- 添加回调函数来修改缓冲区属性
      callbacks = {
        after_setup = function()
          vim.opt_local.modifiable = true
        end,
      },
    })
  end,
}
