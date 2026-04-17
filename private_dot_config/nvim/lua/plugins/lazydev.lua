return {
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        -- { path = "hrsh7th/nvim-cmp", words = { "cmp" } }, -- 删除这一行
        "LazyVim",
      },
    },
  },
  { "folke/neodev.nvim", enabled = false },
}
