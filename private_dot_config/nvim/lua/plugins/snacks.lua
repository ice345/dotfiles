return {
  {
    "folke/snacks.nvim",
    event = "VeryLazy",
    opts = {
      -- dashboard = {
      --   enabled = false,
      -- },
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
          enabled = true,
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
    -- config = function()
    --   local Snacks = require("snacks")
    --   local copilot_exists = pcall(require, "copilot")
    --
    --   if copilot_exists then
    --     vim.defer_fn(function()
    --       local ok, err = pcall(function()
    --         Snacks.toggle({
    --           name = "Copilot Completion",
    --           color = {
    --             enabled = "azure",
    --             disabled = "orange",
    --           },
    --           get = function()
    --             local status_ok, is_disabled = pcall(function()
    --               return require("copilot.client").is_disabled()
    --             end)
    --             if status_ok then
    --               return not is_disabled
    --             else
    --               return false
    --             end
    --           end,
    --           set = function(state)
    --             if state then
    --               pcall(function()
    --                 require("copilot.command").enable()
    --               end)
    --             else
    --               pcall(function()
    --                 require("copilot.command").disable()
    --               end)
    --             end
    --           end,
    --         }):map("<leader>at")
    --       end)
    --       if not ok then
    --         vim.notify("Snacks Copilot toggle setup failed: " .. err, vim.log.levels.ERROR)
    --       end
    --     end, 100)
    --   end
    --   -- 这里可以继续添加其他的 Snacks toggle
    -- end,
  },
}
