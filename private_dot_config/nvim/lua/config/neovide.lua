vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    if vim.g.neovide then
      vim.o.termguicolors = true
      vim.g.neovide_multigrid = true

      -- 字体设置
      -- vim.o.guifont = "Maple Mono NL NF CN:h17" -- 字体 + 字号

      -- 常见的气泡风格, 可选值有 "railgun", "pixiedust", "torpedo", "ripple", "sonicboom", "wireframe"
      vim.g.neovide_cursor_vfx_mode = "pixiedust"

      -- 参数调整，增加粒子数量和持续时间
      vim.g.neovide_cursor_vfx_opacity = 220.0
      vim.g.neovide_cursor_vfx_particle_lifetime = 0.7
      vim.g.neovide_cursor_vfx_density = 1.0
      vim.g.neovide_cursor_vfx_particle_speed = 20.0

      -- 光标动画参数
      vim.g.neovide_cursor_animation_length = 0.13
      vim.g.neovide_cursor_trail_size = 0.8
      vim.g.neovide_cursor_antialiasing = true
      vim.g.neovide_cursor_animate_in_insert_mode = true
      vim.g.neovide_cursor_animate_command_line = true
    end
  end,
})
