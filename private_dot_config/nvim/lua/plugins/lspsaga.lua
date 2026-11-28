-- ~/.config/nvim/lua/plugins/lspsaga.lua
return {
  "nvimdev/lspsaga.nvim",
  event = "LspAttach",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
    "nvim-treesitter/nvim-treesitter",
  },
  config = function()
    local hover_bufnr
    local hover_winid
    local hover_source_winid

    local close_hover = function()
      if hover_winid and vim.api.nvim_win_is_valid(hover_winid) then
        vim.api.nvim_win_close(hover_winid, true)
      end
      if hover_source_winid and vim.api.nvim_win_is_valid(hover_source_winid) then
        vim.api.nvim_set_current_win(hover_source_winid)
      end
      hover_winid = nil
      hover_bufnr = nil
      hover_source_winid = nil
    end

    local get_call_target_position = function()
      local row, col = unpack(vim.api.nvim_win_get_cursor(0))
      local line = vim.api.nvim_get_current_line()
      local before_cursor = line:sub(1, col)
      local paren_start = before_cursor:match("^.*()%(")

      if not paren_start then
        return row - 1, col
      end

      local prefix = before_cursor:sub(1, paren_start - 1)
      local identifier = prefix:match("([%w_%.:!]+)%s*$")
      if not identifier then
        return row - 1, col
      end

      return row - 1, #prefix - #identifier
    end

    local open_bottom_right_hover = function(lines)
      close_hover()

      lines = vim.lsp.util.trim_empty_lines(lines)
      if vim.tbl_isempty(lines) then
        vim.notify("No information available")
        return
      end

      local max_width = math.min(62, math.floor(vim.o.columns * 0.42))
      local max_height = math.min(10, math.floor(vim.o.lines * 0.35))
      local content_width = 0
      for _, line in ipairs(lines) do
        content_width = math.max(content_width, vim.fn.strdisplaywidth(line))
      end
      local width = math.min(max_width, math.max(30, content_width))
      local height = math.min(max_height, #lines)
      local cmdheight = vim.o.cmdheight == 0 and 1 or vim.o.cmdheight

      hover_source_winid = vim.api.nvim_get_current_win()
      hover_bufnr = vim.api.nvim_create_buf(false, true)
      vim.api.nvim_buf_set_lines(hover_bufnr, 0, -1, false, lines)
      -- Avoid markdown/noice buffer keymaps such as `K` opening man pages inside the hover window.
      vim.bo[hover_bufnr].filetype = "markdown.hover"
      vim.bo[hover_bufnr].buftype = "nofile"
      vim.bo[hover_bufnr].bufhidden = "wipe"
      vim.bo[hover_bufnr].modifiable = false

      hover_winid = vim.api.nvim_open_win(hover_bufnr, false, {
        relative = "editor",
        anchor = "NW",
        row = math.max(0, vim.o.lines - height - cmdheight - 2),
        col = math.max(0, vim.o.columns - width - 2),
        width = width,
        height = height,
        border = "rounded",
        style = "minimal",
        title = " hover ",
        title_pos = "center",
      })

      vim.wo[hover_winid].wrap = true
      vim.wo[hover_winid].linebreak = true
      vim.wo[hover_winid].conceallevel = 2
      vim.wo[hover_winid].winblend = 8

      pcall(vim.treesitter.start, hover_bufnr, "markdown")
      vim.keymap.set("n", "q", close_hover, { buffer = hover_bufnr, silent = true })
      vim.keymap.set("n", "<Esc>", close_hover, { buffer = hover_bufnr, silent = true })
    end

    local hover_bottom_right = function(opts)
      opts = opts or {}
      if hover_winid and vim.api.nvim_win_is_valid(hover_winid) then
        if opts.focus_existing then
          vim.api.nvim_set_current_win(hover_winid)
        else
          close_hover()
        end
        return
      end

      local params = vim.lsp.util.make_position_params()
      if opts.prefer_call_target then
        local line, character = get_call_target_position()
        params.position = { line = line, character = character }
      end

      vim.lsp.buf_request_all(0, "textDocument/hover", params, function(results)
        local markdown_lines = {}

        for _, result in pairs(results or {}) do
          local contents = result.result and result.result.contents
          if contents then
            local lines = vim.lsp.util.convert_input_to_markdown_lines(contents)
            vim.list_extend(markdown_lines, lines)
          end
        end

        vim.schedule(function()
          open_bottom_right_hover(markdown_lines)
        end)
      end)
    end

    require("lspsaga").setup({
      ui = {
        border = "rounded",
        title = true,
        winblend = 10,
      },
      hover = {
        max_width = 0.45,
        max_height = 0.45,
      },
      lightbulb = {
        enable = false, -- 你可以根据需要开启
      },
    })

    -- 映射快捷键
    local keymap = vim.keymap.set
    local opts = { noremap = true, silent = true }

    local insert_hover = function()
      hover_bottom_right({ prefer_call_target = true })
      vim.schedule(function()
        if vim.api.nvim_get_mode().mode ~= "i" then
          vim.cmd("startinsert")
        end
      end)
    end

    local set_hover_keymaps = function(bufnr)
      local map_opts = vim.tbl_extend("force", opts, {
        buffer = bufnr,
        desc = "Hover documentation",
      })

      -- Buffer-local mappings override LazyVim's default K/<C-k> LSP mappings.
      keymap("n", "K", function()
        hover_bottom_right({ focus_existing = true })
      end, map_opts)
      keymap("i", "<C-k>", insert_hover, map_opts)
    end

    set_hover_keymaps(0)
    vim.api.nvim_create_autocmd("LspAttach", {
      callback = function(event)
        vim.schedule(function()
          if vim.api.nvim_buf_is_valid(event.buf) then
            set_hover_keymaps(event.buf)
          end
        end)
      end,
    })

    -- 代码跳转预览
    keymap("n", "gp", "<cmd>Lspsaga peek_definition<CR>", opts)

    -- 查看实现
    keymap("n", "gi", "<cmd>Lspsaga finder imp<CR>", opts)

    -- 查看引用
    keymap("n", "gr", "<cmd>Lspsaga finder ref<CR>", opts)

    -- 显示代码操作
    keymap("n", "<leader>ca", "<cmd>Lspsaga code_action<CR>", opts)

    -- 显示诊断信息
    keymap("n", "<leader>cd", "<cmd>Lspsaga show_line_diagnostics<CR>", opts)
  end,
}
