return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
    opts = function(_, opts)
      -- 确保安装 markdown 和 markdown_inline 解析器
      opts.ensure_installed = vim.list_extend(opts.ensure_installed or {}, { "markdown", "markdown_inline" })

      -- 启用高亮和缩进
      opts.highlight = {
        enable = true,
      }
      opts.indent = {
        enable = true,
        disable = { "python", "java" },
      }
    end,
    config = function(_, opts)
      require("nvim-treesitter.config").setup(opts)

      -- 粗体 - 金色
      vim.api.nvim_set_hl(0, "@markup.strong.markdown", { bold = true, fg = "#FFD700" })
      vim.api.nvim_set_hl(0, "@markup.strong.markdown_inline", { bold = true, fg = "#FFD700" })

      -- 斜体 - 蓝色
      vim.api.nvim_set_hl(0, "@markup.italic.markdown", { italic = true, fg = "#87CEFA" })
      vim.api.nvim_set_hl(0, "@markup.italic.markdown_inline", { italic = true, fg = "#87CEFA" })

      -- 行内代码 - 浅紫色背景，亮字
      -- vim.api.nvim_set_hl(0, "@markup.raw.markdown", { fg = "#C678DD", bg = "#2C2C34" })
      -- vim.api.nvim_set_hl(0, "@markup.raw.markdown_inline", { fg = "#C678DD", bg = "#2C2C34" })

      -- 删除线 - 红色
      vim.api.nvim_set_hl(0, "@markup.strikethrough.markdown", { fg = "#FF0000", strikethrough = true })
      vim.api.nvim_set_hl(0, "@markup.strikethrough.markdown_inline", { fg = "#FF0000", strikethrough = true })
    end,
  },
}
