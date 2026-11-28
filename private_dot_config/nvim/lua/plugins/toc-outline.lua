return {
  {
    "hedyhli/outline.nvim",
    cmd = { "Outline", "OutlineOpen" },
    keys = {
      { "<leader>mO", "<cmd>Outline<cr>", desc = "Document outline" },
    },
    opts = {
      outline_window = {
        position = "right", -- 窗口显示在右侧
        width = 30,
      },
      preview_window = {
        auto_jump = true, -- 光标选中后自动跳转
      },
    },
  },
}
