local markdown_filetypes = { "markdown", "md", "quarto", "rmd", "rmarkdown" }

return {
  {
    -- dir = vim.fn.stdpath("config") .. "/local/markdown-table-wrap.nvim",
    "ice345/markdown-table-wrap.nvim",
    ft = markdown_filetypes,
    opts = {
      max_width_ratio = 0.9,
      min_col_width = 8,
      max_col_width = 50,
      fit_to_window = true,
      border = "rounded",
      use_unicode_border = true,
      table_border = "rounded",
      row_separator = true,
      preview_mode = "reader",
      inline_mode = "replace",
      inline_position = "above",
      dim_source = true,
      auto_preview = true,
      render_all = true,
      auto_preview_in_insert = false,
      clear_on_cursor_leave = true,
      clear_on_insert = true,
      clear_on_visual = true,
      debounce_ms = 80,
      overlay_priority = 10000,
      overlay_fill = true,
      inline_virtual_text = "overlay",
      inline_disable_wrap = true,
      inline_wrap_scope = "cursor",
      inline_viewport_scrolling = false,
      reader = {
        auto_open = "has_table",
        wrap = true,
        linebreak = false,
        breakindent = true,
        conceallevel = 2,
        concealcursor = "nvc",
      },
      mappings = {
        reader = {
          passthrough = {
            H = "previous_buffer",
            L = "next_buffer",
          },
        },
      },
      highlight_preset = "catppuccin",
      theme_dir = nil,
      themes = {},
      -- highlight_preset = "teide",
      -- themes = {
      --   teide = {
      --     border = { fg = "#75a0d6" },
      --     inline = { fg = "#cdd6f4" },
      --     source = { link = "Comment" },
      --     header = { fg = "#5CCEFF", bold = true },
      --     code = { fg = "#5CCEFF", bg = "#1e2329" },
      --     link = { fg = "#41FFDC", underline = true },
      --     bold = { bold = true },
      --     italic = { italic = true },
      --     strike = { strikethrough = true },
      --     mark = { fg = "#b2a3ff", bg = "#f9e2af" },
      --     wiki_link = { fg = "#cba6f7", underline = true },
      --     image = { fg = "#94e2d5" },
      --     blank = { link = "Normal" },
      --   },
      -- },
      extra_filetypes = {},
      highlights = {},
      map_gx = false,
      link = {
        icon = "",
        wiki = { icon = " ", highlight = "MarkdownTableWrapWikiLink", scope_highlight = "MarkdownTableWrapWikiLink" },
        image = " ",
        custom = {
          github = { pattern = "github", icon = " " },
          gitlab = { pattern = "gitlab", icon = "󰮠 " },
          youtube = { pattern = "youtube", icon = " " },
          bilibili = { pattern = "bilibili", icon = "󰟴 " },
          cern = { pattern = "cern.ch", icon = " " },
        },
      },
    },
    config = function(_, opts)
      require("markdown-table-wrap").setup(opts)

      -- Intentionally prefer raw table-cell yic over mini.ai in Markdown Source.
      -- Reader keeps the plugin's native register-aware cell operators.
      local parser = require("markdown-table-wrap.parser")
      local supported_filetypes = {
        markdown = true,
        md = true,
        quarto = true,
        rmd = true,
        rmarkdown = true,
      }

      local function source_cell_at_cursor(bufnr)
        local cursor = vim.api.nvim_win_get_cursor(0)
        local ok, table_info = pcall(parser.parse_at_cursor, bufnr, cursor[1])
        if not ok or not table_info then
          return nil
        end

        local function find_cell(row)
          for _, cell in ipairs(row or {}) do
            local span = cell.source_span
            if span and span.start_lnum == cursor[1] and cursor[2] >= span.start_col and cursor[2] < span.end_col then
              return cell
            end
          end
        end

        local cell = find_cell(table_info.header)
        if cell then
          return cell
        end
        for _, row in ipairs(table_info.rows or {}) do
          cell = find_cell(row)
          if cell then
            return cell
          end
        end
      end

      local function yank_source_cell()
        local bufnr = vim.api.nvim_get_current_buf()
        local cell = source_cell_at_cursor(bufnr)
        if not cell then
          vim.notify("MarkdownTableWrap: place the cursor inside a Markdown table cell.", vim.log.levels.INFO)
          return
        end

        local span = cell.source_span
        local value = table.concat(
          vim.api.nvim_buf_get_text(bufnr, span.start_lnum - 1, span.start_col, span.end_lnum - 1, span.end_col, {}),
          "\n"
        )
        vim.fn.setreg('"', value, "c")
        vim.fn.setreg("0", value, "c")
        pcall(vim.fn.setreg, "+", value, "c")
      end

      local function attach_source_yank(bufnr)
        if
          not vim.api.nvim_buf_is_valid(bufnr)
          or vim.b[bufnr].markdown_table_wrap_reader
          or not supported_filetypes[vim.bo[bufnr].filetype]
        then
          return
        end
        vim.keymap.set("n", "yic", yank_source_cell, {
          buffer = bufnr,
          silent = true,
          nowait = true,
          desc = "Copy raw Markdown cell to clipboard",
        })
      end

      local group = vim.api.nvim_create_augroup("MarkdownTableWrapUserMappings", { clear = true })
      vim.api.nvim_create_autocmd("FileType", {
        group = group,
        pattern = markdown_filetypes,
        callback = function(args)
          attach_source_yank(args.buf)
        end,
      })
      for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
        attach_source_yank(bufnr)
      end
    end,
    keys = function()
      local keys = {
        { "<leader>mo", "<cmd>MarkdownTableToggleAutoPreview<cr>", desc = "Toggle Markdown table auto preview" },
        { "<leader>ms", "<cmd>MarkdownTableStatus<cr>", desc = "Markdown table wrap status" },
        { "<leader>mf", "<cmd>MarkdownTableFloatPreview<cr>", desc = "Float Markdown table preview" },
        { "<leader>mq", "<cmd>MarkdownTableToggleInlineViewport<cr>", desc = "Toggle inline table viewport" },
        { "<leader>mr", "<cmd>MarkdownTableToggleReader<cr>", desc = "Toggle Markdown reader/source" },
        { "<leader>me", "<cmd>MarkdownTableToggleInline<cr>", desc = "Toggle Markdown table inline view/source" },
        -- { "<leader>me", "<cmd>MarkdownTableEditSource<cr>", desc = "Edit Markdown source" },

        { "<leader>mc", "<cmd>MarkdownTableNextCell<cr>", desc = "Next table cell" },
        { "<leader>mC", "<cmd>MarkdownTablePrevCell<cr>", desc = "Previous table cell" },
        { "<leader>mJ", "<cmd>MarkdownTableNextRow<cr>", desc = "Next table row" },
        { "<leader>mK", "<cmd>MarkdownTablePrevRow<cr>", desc = "Previous table row" },
        { "<leader>mgg", "<cmd>MarkdownTableScrollTop<cr>", desc = "Scroll rendered table to top" },
        { "<leader>mG", "<cmd>MarkdownTableScrollBottom<cr>", desc = "Scroll rendered table to bottom" },
        {
          "<leader>mj",
          function()
            require("markdown-table-wrap").scroll_view(vim.v.count1)
          end,
          desc = "Scroll rendered table down",
        },
        {
          "<leader>mk",
          function()
            require("markdown-table-wrap").scroll_view(-vim.v.count1)
          end,
          desc = "Scroll rendered table up",
        },
      }
      for _, key in ipairs(keys) do
        key.ft = markdown_filetypes
      end
      return keys
    end,
  },
}
