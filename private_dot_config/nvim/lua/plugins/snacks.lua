return {
  {
    "folke/snacks.nvim",
    event = "VeryLazy",
    opts = {
      bigfile = { enabled = true },
      -- dashboard = {
      --   enabled = false,
      -- },
      input = { enabled = true },
      quickfile = { enabled = true },
      image = {
        enabled = true,

        formats = {
          "png",
          "jpg",
          "jpeg",
          "gif",
          "bmp",
          "webp",
          "tiff",
          "heic",
          "avif",
          "mp4",
          "mov",
          "avi",
          "mkv",
          "webm",
          "pdf",
        },

        -- 可选：强制渲染，即使终端不支持
        force = false,

        doc = {
          enabled = true,
          inline = true,
          float = true,
          max_width = 80,
          max_height = 40,

          -- 是否 conceal 渲染的内容（如数学公式）
          conceal = function(lang, type)
            return type == "math"
          end,
        },

        img_dirs = { "img", "images", "assets", "static", "public", "media", "attachments" },

        wo = {
          wrap = false,
          number = false,
          relativenumber = false,
          cursorcolumn = false,
          signcolumn = "no",
          foldcolumn = "0",
          list = false,
          spell = false,
          statuscolumn = "",
        },

        cache = vim.fn.stdpath("cache") .. "/snacks/image",

        debug = {
          request = false,
          convert = false,
          placement = false,
        },

        env = {},

        icons = {
          math = "󰪚 ",
          chart = "󰄧 ",
          image = " ",
        },

        convert = {
          notify = true,
          mermaid = function()
            local theme = vim.o.background == "light" and "neutral" or "dark"
            return { "-i", "{src}", "-o", "{file}", "-b", "transparent", "-t", theme, "-s", "{scale}" }
          end,
          magick = {
            default = { "{src}[0]", "-scale", "1920x1080>" },
            vector = { "-density", 192, "{src}[0]" },
            math = { "-density", 192, "{src}[0]", "-trim" },
            pdf = { "-density", 192, "{src}[0]", "-background", "white", "-alpha", "remove", "-trim" },
          },
        },

        math = {
          -- LaTeX/typst 公式渲染交给 math-conceal.nvim（Conceal 文本，不需要
          -- tectonic/latex 编译）。snacks 的图片式公式渲染会抢占同一批
          -- `$...$` / ```math 区域并依赖外部工具链，这里关掉。
          enabled = false,
          latex = {
            font_size = "Large",
            packages = { "amsmath", "amssymb", "amsfonts", "amsscd", "mathtools" },
            tpl = [[
                \documentclass[preview,border=0pt,varwidth,12pt]{standalone}
                \usepackage{${packages}}
                \usepackage{xcolor}
                \begin{document}
                ${header}
                { \${font_size} \selectfont
                  \color[HTML]{${color}}
                ${content}}
                \end{document}]],
          },
        },
      },
    },
  },
}
