# Neovim Hover / Completion 配置说明

这份文件记录本次关于补全、函数文档、signature help、`K` / `<C-k>` 行为的最终改动，以及为什么之前会出现混乱。

## 最终行为

### 补全菜单

配置位置：`lua/plugins/blink-cmp.lua`

- `blink.cmp` 是当前实际使用的补全引擎。
- `nvim-cmp` 已被禁用，旧的 `nvimcmp.lua.bak` / `supertab.lua.bak` 已移动到 `lua/plugins/_bak/`。
- 补全菜单出现时：
  - `<Tab>`：选择下一个候选项
  - `<S-Tab>`：选择上一个候选项
- 补全菜单没有出现时：
  - `<Tab>`：跳到下一个 LuaSnip 参数位置
  - `<S-Tab>`：跳到上一个 LuaSnip 参数位置
- `<C-g>`：手动显示补全菜单 / 补全文档
- `<C-d>`：显示或隐藏补全文档
- `<C-e>`：关闭补全菜单
- `<C-h>`：切换补全菜单显示/隐藏

### 函数参数时的自动弹窗

配置位置：

- `lua/plugins/blink-cmp.lua`
- `lua/plugins/noice.lua`

当前已经关闭自动 signature help：

- `blink.cmp` 的 `signature.enabled = false`
- `noice.nvim` 的 `lsp.signature.enabled = false`
- `noice.nvim` 的 `lsp.signature.auto_open.enabled = false`

结果：

- 写 `foo(...)` 参数时，不再自动弹出参数说明窗口。
- 需要看文档时，手动按键打开。

### Hover 文档

配置位置：`lua/plugins/lspsaga.lua`

当前 `K` 和 insert mode `<C-k>` 都被改为自定义 LSP hover：

- normal mode `K`：
  - 第一次按：显示 hover 文档，但焦点仍留在源码窗口
  - 第二次按：跳转到 hover 窗口，用于滚动查看
  - 在 hover 窗口按 `q` 或 `<Esc>`：关闭 hover，并回到源码窗口
- insert mode `<C-k>`：显示/隐藏 hover 文档，并尽量保持回到 insert mode
- hover 文档固定在右下角
- hover 窗口较小，可滚动
- hover 窗口第一次打开时不抢焦点，第二次按 `K` 才进入
- hover buffer 的 filetype 是 `markdown.hover`

为什么用 `markdown.hover`：

- noice 会给普通 `markdown` 文档 buffer 自动加 `K` / `gx` 映射。
- 如果 hover 窗口被识别成普通 markdown，再按 `K` 可能会触发 noice 的 markdown link/man 行为。
- 这就是之前出现 `man.lua: no manual entry for iter` 的原因之一。

## 问题来源

这次问题难处理，是因为多个插件同时管理类似功能：

### 1. LazyVim 默认 LSP 映射覆盖 `<C-k>`

LazyVim 默认会给 LSP buffer 设置：

- normal mode `K`：`vim.lsp.buf.hover()`
- insert mode `<C-k>`：`vim.lsp.buf.signature_help()`

这些映射是 buffer-local，优先级高于普通全局映射。

所以之前虽然在 `lspsaga.lua` 里写了 insert mode `<C-k>`，但进入具体 Rust/LSP buffer 后，LazyVim 的 buffer-local `<C-k>` 仍然会覆盖它，导致按下 `<C-k>` 看到的是函数声明/参数提示窗口，而不是自定义 hover。

修复位置：`lua/plugins/lspconfig.lua`

处理方式：

```lua
["*"] = {
  keys = {
    { "K", false },
    { "<C-k>", false, mode = "i" },
  },
},
```

这会从 LazyVim LSP key spec 源头禁掉默认 `K` 和 insert `<C-k>`。

### 2. noice.nvim 自动 signature 弹窗

noice 会接管 LSP signature，并可在输入函数参数时自动弹窗。

这就是“写函数括号参数时自动出现很详细文档/声明窗口”的主要来源之一。

修复位置：`lua/plugins/noice.lua`

处理方式：

```lua
lsp = {
  signature = {
    enabled = false,
    auto_open = {
      enabled = false,
      trigger = false,
      luasnip = false,
    },
  },
},
```

### 3. noice 给 markdown hover buffer 添加 `K`

noice 的 `noice/text/markdown.lua` 会给 markdown buffer 添加 `K` 和 `gx` 映射，用来处理 markdown 链接 hover。

如果 hover 浮窗抢焦点，当前 buffer 就变成了 markdown 文档 buffer。此时再按 `K`，不再是 Rust 文件上的 LSP hover，而是 noice markdown 的 `K` 行为。

这就是为什么会出现：

```text
n  K *@<Lua .../noice.nvim/lua/noice/text/markdown.lua:221>
man.lua: no manual entry for iter
```

修复位置：`lua/plugins/lspsaga.lua`

处理方式：

- hover 窗口 `focusable = false`，不抢焦点
- hover buffer filetype 改为 `markdown.hover`

### 4. `stylize_markdown(0, ...)` 会写坏当前源码 buffer

自定义 hover 初版里曾经调用：

```lua
vim.lsp.util.stylize_markdown(0, markdown_lines, {})
```

这里的 `0` 表示当前 buffer。Neovim 的 `stylize_markdown()` 不只是“格式化返回值”，它内部会执行：

```lua
nvim_buf_set_lines(bufnr, 0, -1, false, stripped)
```

也就是说，传入 `0` 会把当前源码文件内容直接替换成 hover 文档内容。

这就是后来出现“按 `K` 后整个文件变成 hover 文档页面”的真正原因。

修复方式：

- 不再调用 `stylize_markdown(0, ...)`
- 只用 `convert_input_to_markdown_lines()` 获取 LSP 返回的 markdown 行
- 再把这些行写入新建的 hover 浮窗 buffer
- 绝不对当前源码 buffer 调用 `nvim_buf_set_lines()`

修复后检测结果：

```text
content_same true
modified false
same_win true
ft rust
float_ft markdown.hover
float_count 1
float_count_after_close 0
```

含义：

- 按 `K` 前后源码内容完全一致
- 源码 buffer 没有被标记为 modified
- 当前窗口仍是 Rust 文件
- hover 只显示在右下角浮窗
- 再按一次 `K` 可以关闭浮窗

### 5. rust-analyzer 对 `iter` 实际是支持 hover 的

测试中确认，`values.iter()` 上的 `iter` 可以从 rust-analyzer 返回 hover 文档，例如：

```text
pub const fn iter(&self) -> Iter<'_, T>
Returns an iterator over the slice.
# Examples
```

所以之前 `iter` 不显示，不是 rust-analyzer 不支持，而是按键/焦点被 noice markdown buffer 接管了。

## 本次新增/修改的主要文件

- `lua/plugins/blink-cmp.lua`
  - 调整 Tab / Shift-Tab 行为
  - 补全文档改为手动显示
  - 关闭 blink signature help
- `lua/plugins/lspsaga.lua`
  - 自定义右下角 hover 浮窗
  - `K` 和 insert `<C-k>` 映射到自定义 hover
  - hover 窗口不抢焦点
  - hover buffer 使用 `markdown.hover`
- `lua/plugins/lspconfig.lua`
  - 禁掉 LazyVim 默认 LSP `K` / insert `<C-k>` 映射
- `lua/plugins/noice.lua`
  - 关闭 noice signature 自动弹窗
- `lazyvim.json`
  - 移除 `lazyvim.plugins.extras.coding.nvim-cmp`
- `init.lua`
  - 避免重复加载 `config.lazy`
- `lua/config/autocmds.lua`
  - 给 `macism` 加可执行检查
- `lua/plugins/_bak/`
  - 集中存放旧 `.bak` 插件配置

## 排查命令

如果以后又出现按键被覆盖，可以在 Neovim 中执行：

```vim
:verbose nmap K
:verbose imap <C-k>
```

重点看最后一行：

```text
Last set from ...
```

如果看到：

```text
LazyVim/lua/lazyvim/plugins/lsp/init.lua
```

说明 LazyVim 默认 LSP keymap 又接管了。

如果看到：

```text
noice.nvim/lua/noice/text/markdown.lua
```

说明当前焦点在 noice/markdown 文档 buffer，而不是源码 buffer。

## 已做过的检测

创建了临时 Rust 项目：

```text
/private/tmp/codex-nvim-hover-test
```

检测结果：

```text
n  K      Hover documentation
i  <C-K>  Hover documentation
```

`K` 打开 hover 后：

```text
after_K_same_win true
after_K_ft rust
float_ft markdown.hover
float_has_K_map false
after_second_K_float_count 0
```

含义：

- 当前窗口仍是 Rust 文件
- hover 只是右下角浮窗
- hover buffer 没有 noice 的 `K` 映射
- 再按一次 `K` 可以关闭 hover
