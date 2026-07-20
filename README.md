# chezmoi dotfiles

这个仓库使用 [chezmoi](https://www.chezmoi.io/) 管理 Linux 和 macOS 的个人配置，当前主要同步 `~/.config`。

## 仓库结构

```text
private_dot_config/       # 目标路径：~/.config
├── btop/                 # Linux/macOS 都适合共享
├── kitty/                # 通过 kitty.conf.tmpl 区分系统
├── nvim/                 # Neovim 配置
├── starship.toml         # Starship 配置
├── yazi/                 # Yazi 配置，已包含 macOS/Linux opener
├── hypr/ waybar/ ...      # Linux/Hyprland 专用
└── ...
```

`private_dot_config` 看起来像一层包裹，但它正是 chezmoi 的路径编码：

- `dot_` 表示文件名以 `.` 开头；
- `private_` 表示目标文件或目录不开放 group/world 权限；
- `executable_` 表示目标文件可执行；
- `symlink_` 表示目标是符号链接；
- `.tmpl` 表示按模板渲染。

因此这里不能简单地把 `btop`、`nvim` 等直接放到仓库根目录，否则它们会被映射到 `~/btop`、`~/nvim`，而不是 `~/.config/btop`、`~/.config/nvim`。现在的结构已经是同步 `~/.config` 的正确、清晰结构；README 和 Git 文件会被 `.chezmoiignore.tmpl` 排除，不会安装到家目录。

## 哪些配置值得同步

### 建议共享

`btop`、`kitty`、`nvim`、`starship.toml`、`yazi`：这些配置主要是个人偏好，且可以在两个系统间复用。路径相关内容应写成模板，使用 `.chezmoi.homeDir`，不要写死 `/home/ice` 或 `/Users/ice`。

### 按系统同步

Linux/Hyprland 专用：`hypr`、`waybar`、`swaync`、`nwg-displays`、`rofi`、`wlogout`、`swappy`、`wallust`，以及当前 Linux 版的 `cava`。非 Linux 上会被忽略。

macOS 专用：你列出的 `sketchybar`、`raycast` 可以在确认内容后单独加入；它们通常包含 macOS 路径、插件状态或应用偏好，不建议把整个目录盲目加入。

不建议同步：`github-copilot`，它可能包含登录凭据或 token，仓库已明确忽略；同理，不要加入 `~/.config/gh/hosts.yml`、SSH 私钥、云服务凭据和缓存目录。

`dust`、`thefuck`、`fastfetch`、`lazygit`、`neovide` 是否加入取决于你是否真正改过配置。没有个人定制时，保留程序默认值通常更简单。

## 第一次使用

在已经有这套仓库的机器上，先查看变更：

```sh
chezmoi diff
```

确认无误后应用：

```sh
chezmoi apply -v
```

在新机器上（把地址替换成你的仓库地址）：

```sh
chezmoi init <仓库地址>
chezmoi diff
chezmoi apply -v
```

确认仓库可信并希望一步完成时，也可以使用：

```sh
chezmoi init --apply <仓库地址>
```

## 日常流程

编辑由 chezmoi 管理的文件：

```sh
chezmoi edit ~/.config/nvim/init.lua
chezmoi edit --apply ~/.config/kitty/kitty.conf
```

如果是在家目录中直接改了一个普通（非模板）配置，把改动收回 source state：

```sh
chezmoi re-add ~/.config/nvim/init.lua
```

新加入一个配置时，使用：

```sh
chezmoi add ~/.config/程序名
```

加入后先检查 `chezmoi diff`，尤其留意 token、绝对路径和缓存文件。模板文件不能用 `re-add` 自动更新；模板需要手动编辑 source state。

查看状态和映射：

```sh
chezmoi status
chezmoi managed
chezmoi source-path ~/.config/nvim/init.lua
chezmoi target-path private_dot_config/nvim/init.lua
chezmoi doctor
```

## Git 同步

chezmoi 管理 source state，Git 管理仓库历史。提交和推送可以这样做：

```sh
chezmoi git -- add .
chezmoi git -- commit -m "Update dotfiles"
chezmoi git -- push
```

另一台机器拉取并应用远端更新：

```sh
chezmoi update -v
```

推荐的安全习惯是：修改 → `chezmoi diff` → `chezmoi apply` → `chezmoi git -- commit` → `chezmoi git -- push`。

## 当前注意事项

- 先运行 `chezmoi diff` 再 apply；如果目标文件已被手动改过，chezmoi 可能提示是否覆盖。
- 配置中不要提交真实密码、API key、OAuth token 或私钥。需要同步秘密时，应先配置 age/GPG 或密码管理器。
- 这个仓库目前包含较多主题、图标和第三方 Yazi 插件文件，后续可以再精简；尤其不要把插件内部的 `.git` 元数据当作个人配置继续扩张。
