return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown", "codecompanion" },
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-mini/mini.nvim",
    },
    config = function()
      -- -- ------------------------------------------------------------------
      -- -- I. 定义高亮组的颜色 (Tokyo Night 搭配)
      -- -- ------------------------------------------------------------------
      -- local code_bg = "#3b4261" -- Tokyo Night 中常用的深色区块背景 (如 Telescope/Float Window)
      -- local lang_fg = "#9aa5ce" -- 柔和的淡色，用于语言名称，避免太突兀
      --
      -- -- 1. 定义整个代码块内容的背景色 (RenderMarkdownCode)
      -- -- 使用 'Normal' 链接来继承默认的前景色
      -- vim.api.nvim_set_hl(0, "RenderMarkdownCode", { link = "Normal", bg = code_bg })
      --
      -- -- 2. 定义语言信息行的高亮色 (RenderMarkdownCodeInfo)
      -- -- 这是 ```lua 所在的行
      -- vim.api.nvim_set_hl(0, "RenderMarkdownCodeInfo", { link = "Normal", bg = code_bg })
      --
      -- -- 3. 定义语言名称和图标的颜色 (RenderMarkdownCodeLanguage)
      -- -- 使用 'bold' 属性让语言名称更突出
      -- vim.api.nvim_set_hl(0, "RenderMarkdownCodeLanguage", { fg = lang_fg, bg = code_bg, bold = true })

      vim.filetype.add({
        filename = {
          ["README"] = "markdown",
          ["CHANGELOG"] = "markdown",
          ["CONTRIBUTING"] = "markdown",
          ["LICENSE"] = "markdown",
          ["TODO"] = "markdown",
          ["JOURNAL"] = "markdown",
          ["GITCOMMITEDITMSG"] = "markdown",
          ["GITREBASEEDITMSG"] = "markdown",
        },
      })

      require("render-markdown").setup({
        enabled = true,
        preset = "lazy",

        win_options = {
          -- 必须与 math-conceal 的 opt.conceallevel / opt.concealcursor 一致：
          -- 两边都在写窗口选项，谁后写谁生效，不一致会让光标行走廊暴露源码。
          conceallevel = {
            default = vim.o.conceallevel,
            rendered = 2,
          },
          concealcursor = {
            default = vim.o.concealcursor,
            rendered = "n",
          },
          wrap = {
            default = true,
            rendered = true,
          },
          linebreak = {
            default = true,
            rendered = true,
          },
          breakindent = {
            default = true,
            rendered = true,
          },
        },

        -- Keep the chat buffer readable without changing normal Markdown's
        -- CJK-friendly wrapping rules.
        overrides = {
          filetype = {
            codecompanion = {
              win_options = {
                wrap = {
                  default = true,
                  rendered = true,
                },
                linebreak = {
                  default = true,
                  rendered = true,
                },
              },
            },
          },
        },

        heading = {
          enabled = true,
          sign = true,
          icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
          signs = { "󰫎 " },
          width = "full",
          backgrounds = {
            "RenderMarkdownH1Bg",
            "RenderMarkdownH2Bg",
            "RenderMarkdownH3Bg",
            "RenderMarkdownH4Bg",
            "RenderMarkdownH5Bg",
            "RenderMarkdownH6Bg",
          },
          foregrounds = {
            "RenderMarkdownH1",
            "RenderMarkdownH2",
            "RenderMarkdownH3",
            "RenderMarkdownH4",
            "RenderMarkdownH5",
            "RenderMarkdownH6",
          },
        },

        -- code = {
        --   enabled = true,
        --   sign = true,
        --   style = "full",
        --   position = "left",
        --   language_pad = 0,
        --   language = true,
        --   highlight = "RenderMarkdownCode",
        --   language_highlight = "RenderMarkdownCodeLanguage",
        -- },

        code = {
          enabled = true,
          style = "full",
          -- general
          width = "block",
          min_width = 80,
          -- borders
          border = "thin",
          left_pad = 1,
          right_pad = 1,
          -- language info
          language = true,
          position = "left",
          language_icon = true,
          language_name = true,
          -- avoid making headings ugly
          highlight = "RenderMarkdownCode",
          language_highlight = "RenderMarkdownCodeLanguage",
        },

        dash = {
          enabled = true,
          width = "full",
          icon = "─",
          highlight = "RenderMarkdownDash",
        },

        bullet = {
          enabled = true,
          icons = { "•", "◦", "▪", "▫" },
          highlight = "RenderMarkdownBullet",
        },

        checkbox = {
          enabled = true,
          position = "inline",
          unchecked = {
            icon = "󰄱 ",
            highlight = "RenderMarkdownUnchecked",
          },
          checked = {
            icon = "󰱒 ",
            highlight = "RenderMarkdownChecked",
          },
        },

        quote = {
          enabled = true,
          icon = "▋",
          highlight = "RenderMarkdownQuote",
          custom = {
            note = { raw = "[!NOTE]", rendered = "󰋽 Note", highlight = "RenderMarkdownInfo" },
            tip = { raw = "[!TIP]", rendered = "󰌶 Tip", highlight = "RenderMarkdownSuccess" },
            important = { raw = "[!IMPORTANT]", rendered = "󰅾 Important", highlight = "RenderMarkdownHint" },
            warning = { raw = "[!WARNING]", rendered = "󰀪 Warning", highlight = "RenderMarkdownWarn" },
            caution = { raw = "[!CAUTION]", rendered = "󰳦 Caution", highlight = "RenderMarkdownError" },
            abstract = { raw = "[!ABSTRACT]", rendered = "󰨸 Abstract", highlight = "RenderMarkdownInfo" },
            summary = { raw = "[!SUMMARY]", rendered = "󰨸 Summary", highlight = "RenderMarkdownInfo" },
            tldr = { raw = "[!TLDR]", rendered = "󰨸 Tldr", highlight = "RenderMarkdownInfo" },
            info = { raw = "[!INFO]", rendered = "󰋽 Info", highlight = "RenderMarkdownInfo" },
            todo = { raw = "[!TODO]", rendered = "󰗡 Todo", highlight = "RenderMarkdownInfo" },
            hint = { raw = "[!HINT]", rendered = "󰌶 Hint", highlight = "RenderMarkdownSuccess" },
            success = { raw = "[!SUCCESS]", rendered = "󰄬 Success", highlight = "RenderMarkdownSuccess" },
            check = { raw = "[!CHECK]", rendered = "󰄬 Check", highlight = "RenderMarkdownSuccess" },
            done = { raw = "[!DONE]", rendered = "󰄬 Done", highlight = "RenderMarkdownSuccess" },
            question = { raw = "[!QUESTION]", rendered = "󰘥 Question", highlight = "RenderMarkdownWarn" },
            help = { raw = "[!HELP]", rendered = "󰘥 Help", highlight = "RenderMarkdownWarn" },
            faq = { raw = "[!FAQ]", rendered = "󰘥 Faq", highlight = "RenderMarkdownWarn" },
            attention = { raw = "[!ATTENTION]", rendered = "󰀪 Attention", highlight = "RenderMarkdownWarn" },
            failure = { raw = "[!FAILURE]", rendered = "󰅖 Failure", highlight = "RenderMarkdownError" },
            fail = { raw = "[!FAIL]", rendered = "󰅖 Fail", highlight = "RenderMarkdownError" },
            missing = { raw = "[!MISSING]", rendered = "󰅖 Missing", highlight = "RenderMarkdownError" },
            danger = { raw = "[!DANGER]", rendered = "󱐌 Danger", highlight = "RenderMarkdownError" },
            error = { raw = "[!ERROR]", rendered = "󱐌 Error", highlight = "RenderMarkdownError" },
            bug = { raw = "[!BUG]", rendered = "󰨰 Bug", highlight = "RenderMarkdownError" },
            example = { raw = "[!EXAMPLE]", rendered = "󰉹 Example", highlight = "RenderMarkdownHint" },
            quote = { raw = "[!QUOTE]", rendered = "󱆨 Quote", highlight = "RenderMarkdownQuote" },
            cite = { raw = "[!CITE]", rendered = "󱆨 Cite", highlight = "RenderMarkdownQuote" },
          },
        },

        pipe_table = {
          -- Pipe tables are rendered by local markdown-table-wrap.nvim instead.
          enabled = false,
          -- Additional modes to render pipe tables.
          render_modes = false,
          -- Pre configured settings largely for setting table border easier.
          -- | heavy  | use thicker border characters     |
          -- | double | use double line border characters |
          -- | round  | use round border corners          |
          -- | none   | does nothing                      |
          preset = "none",
          -- Determines how individual cells of a table are rendered.
          -- | overlay | writes completely over the table, removing conceal behavior and highlights |
          -- | raw     | replaces only the '|' characters in each row, leaving the cells unmodified |
          -- | padded  | raw + cells are padded to maximum visual width for each column             |
          -- | trimmed | padded except empty space is subtracted from visual width calculation      |
          cell = "padded",
          -- Adjust the computed width of table cells using custom logic.
          cell_offset = function()
            return 0
          end,
          -- Amount of space to put between cell contents and border.
          padding = 1,
          -- Minimum column width to use for padded or trimmed cell.
          min_width = 0,
        -- Characters used to replace table border.
        -- Correspond to top(3), delimiter(3), bottom(3), vertical, & horizontal.
        -- stylua: ignore
        border = {
            '┌', '┬', '┐',
            '├', '┼', '┤',
            '└', '┴', '┘',
            '│', '─',
        },
          -- Turn on / off top & bottom lines.
          border_enabled = true,
          -- Always use virtual lines for table borders instead of attempting to use empty lines.
          -- Will be automatically enabled if indentation module is enabled.
          border_virtual = false,
          -- Gets placed in delimiter row for each column, position is based on alignment.
          alignment_indicator = "━",
          -- Highlight for table heading, delimiter, and the line above.
          head = "RenderMarkdownTableHead",
          -- Highlight for everything else, main table rows and the line below.
          row = "RenderMarkdownTableRow",
          -- Highlight for inline padding used to add back concealed space.
          filler = "RenderMarkdownTableFill",
          -- Determines how the table as a whole is rendered.
          -- | none   | { enabled = false }        |
          -- | normal | { border_enabled = false } |
          -- | full   | uses all default values    |
          style = "full",
        },
        -- table = {
        --   enabled = true,
        --   preset = "normal",
        --   normal = {
        --     -- 保持边框为空格，避免边框符号导致的问题
        --     border = { " ", " ", " ", " ", " ", " ", " ", " " },
        --     fill_char = "　",
        --   },
        --   min_width = 2,
        --   padding = 1,
        -- },

        link = {
          wiki = { icon = " ", highlight = "RenderMarkdownWikiLink", scope_highlight = "RenderMarkdownWikiLink" },
          image = " ",
          custom = {
            github = { pattern = "github", icon = " " },
            gitlab = { pattern = "gitlab", icon = "󰮠 " },
            youtube = { pattern = "youtube", icon = " " },
            bilibili = { pattern = "bilibili", icon = "󰟴 " },
            cern = { pattern = "cern.ch", icon = " " },
          },
          hyperlink = " ",
        },

        sign = {
          enabled = true,
          highlight = "RenderMarkdownSign",
        },
      })
    end,
  },
}
