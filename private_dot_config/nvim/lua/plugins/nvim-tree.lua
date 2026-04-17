return {
  "nvim-tree/nvim-tree.lua",
  opts = {
    update_focused_file = {
      enable = true,
      update_root = true,
    },
    sync_root_with_cwd = false, -- 不同步全局 cwd（避免干扰）
    respect_buf_cwd = true, -- 使用当前 buffer 所在路径
  },
}
