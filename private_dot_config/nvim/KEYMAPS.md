# Neovim Keymaps

说明：

- `<leader>` 当前是空格键，也就是 `Space`。
- 这份文档记录当前配置中最常用、最需要记住的快捷键。
- LazyVim 默认还有更多快捷键，可以按 `<leader>?` 查看当前 buffer 可用键位。

## 最常用

| 快捷键 | 模式 | 作用 |
| --- | --- | --- |
| `<leader><space>` | Normal | 查找项目文件，Root Dir |
| `<leader>ff` | Normal | 查找项目文件，Root Dir |
| `<leader>/` | Normal | 全项目文本搜索，Root Dir |
| `<leader>sw` | Normal/Visual | 搜索当前光标单词或选中文本，Root Dir |
| `<leader>e` | Normal | 打开 Snacks Explorer，Root Dir |
| `<leader>fy` | Normal | 打开 Yazi |
| `<leader>fo` | Normal | 用 Oil 打开当前文件所在目录 |
| `-` | Normal | 用 Oil 打开当前文件所在目录 |
| `<CR>` | Markdown Normal | 打开光标所在 Markdown 链接 |
| `gf` | Markdown Normal | 打开光标所在 Markdown 链接 |
| `<leader>gg` | Normal | 打开 LazyGit |
| `<leader>uF` | Normal | 手动切换 Focus 聚焦布局；默认关闭 |
| `]h` | Normal | 跳到下一个 Git hunk |
| `[h` | Normal | 跳到上一个 Git hunk |
| `<leader>ghp` | Normal | 预览当前 Git hunk |
| `K` | Normal | 显示 hover 文档；第二次按可聚焦 hover 窗口 |
| `<C-k>` | Insert | 手动显示或隐藏 hover 文档 |
| `<Tab>` | Insert | 补全菜单出现时选下一个；无补全菜单时跳到下一个 snippet 参数 |
| `<S-Tab>` | Insert | 补全菜单出现时选上一个；无补全菜单时跳到上一个 snippet 参数 |

## 文件、查找、搜索

| 快捷键 | 模式 | 作用 |
| --- | --- | --- |
| `<leader><space>` | Normal | Find Files，Root Dir |
| `<leader>ff` | Normal | Find Files，Root Dir |
| `<leader>fF` | Normal | Find Files，当前 cwd |
| `<leader>fg` | Normal | Git files |
| `<leader>fr` | Normal | 最近文件 |
| `<leader>fb` | Normal | Buffers |
| `<leader>fc` | Normal | 查找 Neovim 配置文件 |
| `<leader>fp` | Normal | Projects |
| `<leader>/` | Normal | Grep，Root Dir |
| `<leader>sg` | Normal | Grep，Root Dir |
| `<leader>sG` | Normal | Grep，当前 cwd |
| `<leader>sw` | Normal/Visual | 搜索当前单词或选中文本，Root Dir |
| `<leader>sW` | Normal/Visual | 搜索当前单词或选中文本，当前 cwd |
| `<leader>sb` | Normal | 搜索当前 buffer lines |
| `<leader>sk` | Normal | 搜索 keymaps |
| `<leader>sm` | Normal | 搜索 marks |

### `<leader>sw` 怎么用

`<leader>sw` 是 Snacks/LazyVim 提供的“搜索当前单词或选中文本”。

Normal 模式：

1. 把光标放在一个单词上，比如 `iter`。
2. 按 `<leader>sw`，也就是 `Space s w`。
3. Snacks 会自动拿光标下的 `iter` 作为搜索词，在 Root Dir 里搜索。

Visual 模式：

1. 用 `v` 或 `V` 选中一段文本。
2. 按 `<leader>sw`。
3. Snacks 会搜索你选中的文本。

`<leader>sw` 和 `<leader>/` 的区别：

- `<leader>/`：你自己输入搜索词。
- `<leader>sw`：自动使用当前光标下的 word 或 visual selection。

`<leader>sw` 和 `<leader>sW` 的区别：

- `<leader>sw`：在项目 Root Dir 搜索。
- `<leader>sW`：在当前 cwd 搜索。

## 不带 Leader 的常用键

这些键不需要先按 `<leader>`。有些是 Vim/LazyVim 默认，有些是当前配置自定义。

### 文件和链接

| 快捷键 | 模式 | 作用 |
| --- | --- | --- |
| `gf` | Markdown Normal | 打开光标所在 Markdown 链接 |
| `gx` | Normal/Visual | 用系统程序打开光标下的路径或 URL |
| `-` | Normal | Oil 打开当前文件所在目录 |
| `<CR>` | Markdown Normal | 打开光标所在 Markdown 链接 |

说明：

- Markdown 链接，例如 `[Git 心智模型](./01_git_mental_model.md)`，推荐用 `<CR>` 或 `gf`。
- 普通 URL 或系统路径，例如 `https://example.com`，可以用 `gx`。
- `gf` 在 Markdown 中被当前配置增强为“打开 Markdown 链接”；代码文件中不受这个 Markdown 专属映射影响。

### LSP 和代码跳转

| 快捷键 | 模式 | 作用 |
| --- | --- | --- |
| `K` | Normal | Hover 文档；第二次按可聚焦 hover 窗口 |
| `<C-k>` | Insert | 手动显示或隐藏 hover 文档 |
| `gp` | Normal | Lspsaga peek definition |
| `gi` | Normal | Lspsaga finder implementations |
| `gr` | Normal | Lspsaga finder references |
| `gO` | Normal | Document symbols |
| `grr` | Normal | LSP references，Neovim/LazyVim 默认 |
| `gri` | Normal | LSP implementation，Neovim/LazyVim 默认 |
| `grt` | Normal | LSP type definition，Neovim/LazyVim 默认 |
| `gra` | Normal/Visual | LSP code action，Neovim/LazyVim 默认 |
| `grn` | Normal | LSP rename，Neovim/LazyVim 默认 |
| `grx` | Normal | Run code lens，Neovim/LazyVim 默认 |

说明：

- `gr` 是代码引用查找，不是 Markdown 链接跳转。
- 如果 `gr` 显示 `No results found for lsp_references`，一般是当前光标处没有 LSP symbol，或者当前语言服务没有返回引用。
- Markdown 链接跳转用 `<CR>` 或 `gf`。

### 搜索和选择

| 快捷键 | 模式 | 作用 |
| --- | --- | --- |
| `s` | Normal/Visual | Flash 快速跳转 |
| `S` | Normal/Visual | Flash Treesitter |
| `R` | Visual/Select | Treesitter Search |
| `<C-Space>` | Normal/Visual | Treesitter incremental selection |
| `]n` | Visual | 选择下一个 Treesitter node |
| `[n` | Visual | 选择上一个 Treesitter node |
| `an` | Visual | 选择父级 node |
| `in` | Visual | 选择子级 node |

### Buffer、窗口和列表跳转

| 快捷键 | 模式 | 作用 |
| --- | --- | --- |
| `H` | Normal | 上一个 buffer |
| `L` | Normal | 下一个 buffer |
| `[b` | Normal | 上一个 buffer |
| `]b` | Normal | 下一个 buffer |
| `[B` | Normal | 向前移动 buffer |
| `]B` | Normal | 向后移动 buffer |
| `[q` | Normal | 上一个 Trouble/Quickfix item |
| `]q` | Normal | 下一个 Trouble/Quickfix item |
| `[d` | Normal | 上一个 diagnostic |
| `]d` | Normal | 下一个 diagnostic |
| `[D` | Normal | 当前 buffer 第一个 diagnostic |
| `]D` | Normal | 当前 buffer 最后一个 diagnostic |
| `<C-w>` | Normal | Window 操作前缀 |
| `<C-w>d` | Normal | 显示光标下 diagnostics |

### Git Hunk

| 快捷键 | 模式 | 作用 |
| --- | --- | --- |
| `]h` | Normal | 下一个 Git hunk |
| `[h` | Normal | 上一个 Git hunk |

说明：

- `]h` / `[h` 只在 Git 仓库里的文件中出现。
- 如果当前文件不是 Git 管理的文件，这两个键不会挂载。

### Markdown Table

| 快捷键 | 模式 | 作用 |
| --- | --- | --- |
| `]c` | Normal | 下一个 table cell |
| `[c` | Normal | 上一个 table cell |
| `]r` | Normal | 下一行 table row |
| `[r` | Normal | 上一行 table row |

### 注释

| 快捷键 | 模式 | 作用 |
| --- | --- | --- |
| `gcc` | Normal | Toggle 当前行注释 |
| `gc` | Normal/Visual | Toggle 注释 operator |

例子：

- `gcc`：注释或取消注释当前行。
- Visual 选中多行后按 `gc`：注释或取消注释选中区域。

### 剪贴板和删除

当前配置在 [init.lua](/Users/ice/.config/nvim/init.lua) 中强改了这些键。

| 快捷键 | 模式 | 作用 |
| --- | --- | --- |
| `y` | Normal/Visual | yank 到系统剪贴板 |
| `yy` | Normal | 当前行 yank 到系统剪贴板 |
| `p` | Normal/Visual | 从系统剪贴板 paste |
| `P` | Normal/Visual | 从系统剪贴板 paste before |
| `x` | Normal/Visual | 剪切到系统剪贴板 |
| `d` | Normal/Visual | 删除到黑洞寄存器，不污染剪贴板 |
| `c` | Normal/Visual | change 到黑洞寄存器，不污染剪贴板 |

注意：

- 这不是 Vim 默认行为。
- 好处是删除不会覆盖你复制的内容。
- 代价是 `d`/`c` 删除的内容不能用普通 `p` 粘回来。

### Terminal

| 快捷键 | 模式 | 作用 |
| --- | --- | --- |
| `<Esc>` | Terminal | 退出 terminal insert，回到 terminal normal |

## Explorer 和文件管理

| 快捷键 | 模式 | 作用 |
| --- | --- | --- |
| `<leader>e` | Normal | Snacks Explorer，Root Dir |
| `<leader>E` | Normal | Snacks Explorer，当前 cwd |
| `<leader>fe` | Normal | Snacks Explorer，Root Dir |
| `<leader>fE` | Normal | Snacks Explorer，当前 cwd |
| `<leader>fy` | Normal | 打开 Yazi |
| `<leader>fo` | Normal | Oil 打开当前文件所在目录 |
| `<leader>fO` | Normal | Oil 打开项目根目录 |
| `-` | Normal | Oil 打开当前文件所在目录 |
| `q` | Oil 窗口 | 关闭 Oil 窗口 |

推荐用法：

- 快速找文件：`<leader>ff`
- 树状浏览项目：`<leader>e`
- 可编辑目录、重命名、移动文件：`<leader>fo` 或 `-`
- 终端式文件管理：`<leader>fy`

## AI

| 快捷键 | 模式 | 作用 |
| --- | --- | --- |
| `<leader>ac` | Normal/Visual | 打开/切换 CodeCompanion Codex 对话 |
| `<leader>aC` | Normal/Visual | CodeCompanion actions |
| `<leader>aX` | Normal | 打开 Codex CLI |
| `<leader>ao` | Normal/Visual | 打开本地 Ollama Gemma 4 对话 |

CodeCompanion Codex 对话使用右侧垂直分栏，不覆盖当前代码窗口；长回答会在侧栏内滚动。

聊天窗口内：

- Insert mode 按 `<Enter>` 发送消息。
- Normal mode 按 `<Enter>` 或 `<C-s>` 发送消息。
- 按 `ga` 选择 Codex adapter 和 model。
- 按 `ga` 也可以选择本地 `Ollama Gemma 4` adapter 和模型。
- 发送后回到 Normal mode 是插件的设计，方便滚动查看回答；再次按 `i` 输入即可。

## Git

| 快捷键 | 模式 | 作用 |
| --- | --- | --- |
| `<leader>gg` | Normal | 打开 LazyGit |
| `<leader>gs` | Normal | Git status picker |
| `<leader>gd` | Normal | Git diff hunks picker |
| `<leader>gD` | Normal | Git diff against origin |
| `<leader>gS` | Normal | Git stash picker |
| `]h` | Normal | 跳到下一个 Git hunk |
| `[h` | Normal | 跳到上一个 Git hunk |
| `<leader>ghp` | Normal | 预览当前 hunk |
| `<leader>ghs` | Normal/Visual | Stage 当前 hunk 或选中范围 |
| `<leader>ghr` | Normal/Visual | Reset 当前 hunk 或选中范围 |
| `<leader>ghu` | Normal | Undo stage hunk |
| `<leader>ghb` | Normal | 显示当前行 blame |
| `<leader>ghd` | Normal | Diff 当前文件 |
| `<leader>ghD` | Normal | 当前文件和 HEAD 做 diff |
| `<leader>ght` | Normal | 显示或隐藏 deleted lines |

说明：

- `]h` / `[h` / `<leader>gh*` 是 `gitsigns.nvim` 的 buffer-local 键位，只在 Git 仓库里的文件中挂载。
- `<leader>gg` 需要系统安装外部命令 `lazygit`。
- 如果只想快速看当前文件哪里改了，用 `]h` / `[h` 跳转，用 `<leader>ghp` 预览。
- 如果想看全项目 Git 状态，用 `<leader>gg` 或 `<leader>gs`。

## Code、LSP、诊断

| 快捷键 | 模式 | 作用 |
| --- | --- | --- |
| `K` | Normal | 显示 hover 文档；第二次按可聚焦 hover 窗口 |
| `<C-k>` | Insert | 手动显示或隐藏 hover 文档 |
| `gp` | Normal | Lspsaga peek definition |
| `gi` | Normal | Lspsaga finder implementations |
| `gr` | Normal | Lspsaga finder references |
| `<leader>ca` | Normal | Code action |
| `<leader>cd` | Normal | Show line diagnostics |
| `<leader>cn` | Normal | Navbuddy 代码结构树 |
| `<leader>cR` | Normal | Rust clippy fix |
| `<leader>cP` | Normal | Prettier format current file |

## 补全和 snippet

| 快捷键 | 模式 | 作用 |
| --- | --- | --- |
| `<Tab>` | Insert | 补全菜单出现时选下一个；否则跳 snippet 下一个参数 |
| `<S-Tab>` | Insert | 补全菜单出现时选上一个；否则跳 snippet 上一个参数 |
| `<Enter>` | Insert | 接受当前补全项 |
| `<C-g>` | Insert | 显示补全窗口和文档 |
| `<C-d>` | Insert | 显示或隐藏补全文档 |
| `<C-e>` | Insert | 关闭补全窗口 |
| `<C-h>` | Insert | 切换补全窗口显示/隐藏 |

## Markdown、文档、Marks

| 快捷键 | 模式 | 作用 |
| --- | --- | --- |
| `<CR>` | Markdown Normal | 打开光标所在 Markdown 链接 |
| `gf` | Markdown Normal | 打开光标所在 Markdown 链接 |
| `<leader>mO` | Normal | 文档 Outline，适合 Markdown/Typst 目录 |
| `<leader>ml` | Normal | 当前 buffer marks |
| `<leader>mL` | Normal | 所有 marks |
| `<leader>md` | Normal | 删除所有 marks |
| `<leader>mD` | Normal | 删除指定 mark |
| `<leader>mn` | Normal | 下一个 mark |
| `<leader>mp` | Normal | 上一个 mark |
| `<leader>mF` | Visual | 格式化选中的 Markdown table |
| `<leader>mh` | Normal | Markdown 标题降级 |
| `<leader>mH` | Normal | Markdown 标题升级 |
| `<leader>mf` | Normal | Markdown table float preview |
| `<leader>mo` | Normal | Toggle Markdown table auto preview |
| `<leader>ms` | Normal | Markdown table status |
| `<leader>mq` | Normal | Toggle inline table viewport |
| `<leader>mj` | Normal | Markdown table preview 向下滚动 |
| `<leader>mk` | Normal | Markdown table preview 向上滚动 |
| `<leader>mgg` | Normal | Markdown table preview 滚动到顶部 |
| `<leader>mG` | Normal | Markdown table preview 滚动到底部 |

Markdown 链接跳转说明：

- 对 `[Git 心智模型](./01_git_mental_model.md)` 这种链接，把光标放在链接文字或括号路径上，按 `<CR>` 或 `gf`。
- 相对路径会按当前 Markdown 文件所在目录解析。
- 外部链接，例如 `https://example.com`，会交给系统打开。
- `gr` 不负责 Markdown 链接跳转，它是 LSP references。

## Typst

这些键只在 Typst 文件里生效。

| 快捷键 | 模式 | 作用 |
| --- | --- | --- |
| `<leader>ts` | Normal | Start Typst preview |
| `<leader>tq` | Normal | Stop Typst preview |
| `<leader>tn` | Normal | Typst preview next page |
| `<leader>tp` | Normal | Typst preview previous page |
| `<leader>tr` | Normal | Refresh Typst preview |
| `<leader>tgg` | Normal | Typst preview first page |
| `<leader>tG` | Normal | Typst preview last page |

## Debug

| 快捷键 | 模式 | 作用 |
| --- | --- | --- |
| `<F5>` | Normal | Debug start/continue |
| `<S-F5>` | Normal | Debug terminate |
| `<F9>` | Normal | Toggle breakpoint |
| `<F10>` | Normal | Step over |
| `<F11>` | Normal | Step into |
| `<S-F11>` | Normal | Step out |
| `<F12>` | Normal | Toggle DAP UI |

## 当前分组原则

- `<leader>a`：AI / Codex
- `<leader>c`：Code / LSP / format / diagnostics
- `<leader>f`：File / picker / file manager
- `<leader>e`：Explorer
- `<leader>s`：Search
- `<leader>m`：Markdown / document / marks
- `<leader>t`：Typst
- `<leader>d`：Debug，LazyVim/DAP 默认也有一套 `<leader>d*`
