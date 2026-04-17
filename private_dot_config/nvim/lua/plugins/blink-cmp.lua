-- lua/plugins/blink-cmp.lua
return {
  -- LuaSnip 作为 snippet 引擎
  {
    "L3MON4D3/LuaSnip",
    version = "v2.*",
    build = "make install_jsregexp",
    dependencies = {
      "rafamadriz/friendly-snippets", -- 预定义 snippets，包括 C/C++ 的 for 等
    },
    config = function()
      require("luasnip.loaders.from_vscode").lazy_load() -- 加载 friendly-snippets
    end,
  },

  -- blink.cmp 作为补全引擎
  {
    "saghen/blink.cmp",
    enabled = true, -- 显式启用
    lazy = false, -- 确保及早加载
    version = "*", -- 或指定版本，如 "v0.10.0" 如果需要锁定
    dependencies = "rafamadriz/friendly-snippets",
    config = function()
      local blink = require("blink.cmp")
      blink.setup({
        snippets = {
          preset = "luasnip", -- 使用 LuaSnip 作为 snippet preset
        },
        -- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
        -- 'super-tab' for mappings similar to vscode (tab to accept)
        -- 'enter' for enter to accept
        -- 'none' for no mappings
        --
        -- All presets have the following mappings:
        -- C-space: Open menu or open docs if already open
        -- C-n/C-p or Up/Down: Select next/previous item
        -- C-e: Hide menu
        -- C-k: Toggle signature help (if signature.enabled = true)
        --
        -- See :h blink-cmp-config-keymap for defining your own keymap
        keymap = {
          preset = "none", -- 禁用默认 preset，避免冲突
          ["<Tab>"] = { "snippet_forward", "select_next", "fallback" },

          -- Shift-Tab 同理，优先向后跳转
          ["<S-Tab>"] = { "snippet_backward", "select_prev", "fallback" },

          ["<Enter>"] = { "select_and_accept", "fallback" },
          ["<C-h>"] = { "show", "hide" },
          ["<C-d>"] = { "show_documentation", "hide_documentation" },
        },
        sources = {
          -- 定义 providers
          providers = {
            lsp = {
              name = "LSP",
              module = "blink.cmp.sources.lsp",
              score_offset = 100,
              fallbacks = {},
              -- 可添加其他选项，如 min_keyword_length = 1, score_offset = 90 等
            },
            path = {
              name = "Path",
              module = "blink.cmp.sources.path",
            },
            buffer = {
              name = "Buffer",
              module = "blink.cmp.sources.buffer",
              min_keyword_length = 2,
              score_offset = 10,
            },
            snippets = {
              name = "Snippets",
              module = "blink.cmp.sources.snippets",
              -- opts = {
              --   friendly_snippets = true,
              --
              --   extended_filetypes = {
              --     markdown = { 'jekyll' },
              --     sh = { 'shelldoc' },
              --     cpp = { 'unreal' },
              --   }
              -- }
            },
          },
          -- 默认启用的 sources 列表
          default = { "lsp", "path", "snippets", "buffer" },
        },

        appearance = {
          nerd_font_variant = "mono",
        },

        completion = {
          ghost_text = { enabled = true },
          list = { selection = { preselect = false, auto_insert = false } },
          menu = { auto_show = true },
          documentation = { auto_show = true },
        },

        fuzzy = { implementation = "prefer_rust_with_warning" },

        -- 窗口样式
        -- window = {
        --   autocomplete = { border = "rounded" },
        --   documentation = { border = "rounded" },
        -- },
      })
    end,
  },
}
