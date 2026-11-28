return {
  "pxwg/math-conceal.nvim",
  -- Load before filetype detection so ftplugin/markdown.lua actually runs for
  -- files opened from the command line (VeryLazy fires after their FileType).
  lazy = false,
  -- 仓库自带 math-conceal.nvim-*.rockspec，lazy 的 pkg 探测会注入
  -- build = "rockspec"，然后去装 hererocks/luarocks（本机都没有）。
  -- 显式给 cargo 命令即可覆盖那个探测，且插件更新后会自动重建图形渲染服务。
  build = "cargo build --release --manifest-path service/Cargo.toml",
  main = "math-conceal",
  version = "*", -- 建议使用 release 标签，以确保与服务版本匹配
  opts = {
    conceal = { "greek", "script", "math", "font", "delim", "phy" },
    ft = { "plaintex", "tex", "context", "bibtex", "markdown", "typst" },
    opt = {
      conceallevel = 2,
      concealcursor = "n",
    },
    image = {
      -- 图形化公式隐藏：service/target/release/typst-concealer-service 已用
      -- cargo 构建（typst 0.15 内置引擎 + 内嵌字体），typst/markdown 的公式
      -- 会按真实排版渲染成图片，经 Kitty Graphics Protocol 叠加显示。
      enabled = true,
    },
  },
  config = function(_, opts)
    require("math-conceal").setup(opts)
    -- markdown-table-wrap 的 Reader 缓冲区沿用 markdown filetype，表格画成框线
    -- 文本后反引号消失，`$0`…`$1` 会被当成跨行 $…$ 公式渲染。Reader 里不挂载。
    local api = require("math-conceal.nvim")
    local image = require("math-conceal.image")
    if api._skip_mtw_reader then
      return
    end
    local function is_reader(buf)
      buf = (buf == nil or buf == 0) and vim.api.nvim_get_current_buf() or buf
      return vim.api.nvim_buf_is_valid(buf) and vim.b[buf].markdown_table_wrap_reader == true
    end
    local set, attach_buf = api.set, image.attach_buf
    api.set = function(filetype, bufnr)
      if is_reader(bufnr) then
        return
      end
      return set(filetype, bufnr)
    end
    image.attach_buf = function(bufnr, ...)
      if is_reader(bufnr) then
        return false
      end
      return attach_buf(bufnr, ...)
    end
    api._skip_mtw_reader = true
  end,
}
