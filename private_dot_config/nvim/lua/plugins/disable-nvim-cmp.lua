-- lua/plugins/disable-cmp.lua
return {
  -- 1. 禁用 nvim-cmp 核心
  { "hrsh7th/nvim-cmp", enabled = false },

  -- 2. 禁用 nvim-cmp 的相关依赖
  { "hrsh7th/cmp-nvim-lsp", enabled = false },
  { "hrsh7th/cmp-buffer", enabled = false },
  { "hrsh7th/cmp-path", enabled = false },

  -- 3. 禁用 LazyVim 默认的 snippets 配置 (blink 自带了)
  { "garymjr/nvim-snippets", enabled = false },
}
