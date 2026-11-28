return {
  -- 1. 禁用 LazyVim 官方自带的浏览器预览插件，防止和 al-kot 版本冲突
  -- LazyVim 的 lang.typst extra 默认使用 chomosuke/typst-preview.nvim
  {
    "chomosuke/typst-preview.nvim",
    enabled = false,
  },

  -- 2. 使用 al-kot/typst-preview.nvim：终端内 Typst 预览
  {
    "al-kot/typst-preview.nvim",

    -- 核心修复：
    -- 因为 chomosuke/typst-preview.nvim 和 al-kot/typst-preview.nvim 仓库名一样，
    -- lazy.nvim 默认安装目录也会一样，所以这里强制改名隔离。
    name = "typst-terminal-preview",

    ft = "typst",

    dependencies = {
      "nvim-lua/plenary.nvim",
    },

    opts = {
      preview = {
        max_width = 75,
        ppi = 144,
        position = "right",
      },
      statusline = {
        enabled = true,
      },
    },

    config = function(_, opts)
      require("typst-preview").setup(opts)

      vim.api.nvim_create_autocmd("FileType", {
        pattern = "typst",
        callback = function(event)
          local opts_buf = function(desc)
            return {
              buffer = event.buf,
              desc = desc,
              silent = true,
            }
          end

          -- <leader>ts：Start
          vim.keymap.set("n", "<leader>ts", function()
            require("typst-preview").start()
          end, opts_buf("Start Typst preview"))

          -- <leader>tq：Quit / Stop
          vim.keymap.set("n", "<leader>tq", function()
            require("typst-preview").stop()
          end, opts_buf("Stop Typst preview"))

          -- <leader>tn：Next page
          vim.keymap.set("n", "<leader>tn", function()
            require("typst-preview").next_page()
          end, opts_buf("Typst preview next page"))

          -- <leader>tp：Previous page
          vim.keymap.set("n", "<leader>tp", function()
            require("typst-preview").prev_page()
          end, opts_buf("Typst preview previous page"))

          -- <leader>tr：Refresh
          vim.keymap.set("n", "<leader>tr", function()
            require("typst-preview").refresh()
          end, opts_buf("Refresh Typst preview"))

          -- <leader>tgg：First page
          vim.keymap.set("n", "<leader>tgg", function()
            require("typst-preview").first_page()
          end, opts_buf("Typst preview first page"))

          -- <leader>tG：Last page
          vim.keymap.set("n", "<leader>tG", function()
            require("typst-preview").last_page()
          end, opts_buf("Typst preview last page"))
        end,
      })
    end,
  },
}
