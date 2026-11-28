# chezmoi dotfiles

这个仓库使用 [chezmoi](https://www.chezmoi.io/) 管理 Linux 和 macOS 的个人配置。命令行配置在 `~/.config`，macOS 应用的偏好在 `macos/`。

日常怎么改、怎么分发到别的机器，见 [使用说明.md](使用说明.md)。

## 仓库结构

```text
private_dot_config/       # 目标路径：~/.config
├── btop/                 # Linux/macOS 都适合共享
├── kitty/                # 通过 kitty.conf.tmpl 区分系统
├── nvim/                 # Neovim 配置
├── starship.toml.tmpl    # Starship，IP 段按系统分开
├── yazi/                 # Yazi 26 的个人覆盖层，插件由 ya pkg 安装
├── dust/                 # dust 的 reverse = true
├── hypr/ waybar/ ...      # Linux/Hyprland 专用
└── ...
dot_zshrc.tmpl            # shell，Homebrew 和 OrbStack 只在 macOS
dot_gitconfig.tmpl        # Git 用户、代理和 gh credential helper
private_dot_dsh/          # DeepSeek Harness 的界面偏好，不含凭据
Brewfile                  # macOS 包；chezmoi 不会把它复制到家目录
macos/                    # macOS 应用偏好；不会复制到家目录
```

`private_dot_config` 看起来像一层包裹，但它正是 chezmoi 的路径编码：

- `dot_` 表示文件名以 `.` 开头；
- `private_` 表示目标文件或目录不开放 group/world 权限；
- `executable_` 表示目标文件可执行；
- `symlink_` 表示目标是符号链接；
- `.tmpl` 表示按模板渲染。

因此这里不能简单地把 `btop`、`nvim` 等直接放到仓库根目录，否则它们会被映射到 `~/btop`、`~/nvim`，而不是 `~/.config/btop`、`~/.config/nvim`。现在的结构已经是同步 `~/.config` 的正确、清晰结构；`README.md`、`使用说明.md` 和 Git 文件会被 `.chezmoiignore.tmpl` 排除，不会安装到家目录。

## 哪些配置值得同步

### 建议共享

`btop`、`kitty`、`nvim`、`starship.toml`、`yazi`、`dust`、`zsh`、`git`：这些配置以这台 Mac 的现用文件为共用版本。路径相关内容写成模板，使用 `.chezmoi.homeDir`，不要写死 `/home/ice` 或 `/Users/ice`。Yazi 只保留个人覆盖，打开文件沿用 26.9 的内置规则：Linux 用 `xdg-open`，macOS 用 `open`。

### 按系统同步

Linux/Hyprland 专用：`hypr`、`waybar`、`swaync`、`nwg-displays`、`rofi`、`wlogout`、`swappy`、`wallust`，以及当前 Linux 版的 `cava`。非 Linux 上会被忽略。

macOS 专用：`Brewfile` 里的 cask，包括 Kitty、Tinycast、Atoll、DeepSeek Harness、OrbStack、Zen。`g s` 进入 OrbStack 的 Yazi 键只在 macOS 生效。DeepSeek Harness 只同步 `profiles/desktop` 的界面和模型偏好；凭据、会话和缓存不进仓库。

Tinycast、Atoll、IINA、Snapzy、BLEUnlock、Transmission、LocalSend 的偏好，以及鼠须管的三个 `*.custom.yaml`，以这台 Mac 为基准放在 `macos/`。应用脚本只在 Darwin 上把这些键合并进当前用户的设置，不覆盖剪贴板历史、窗口位置和本机设备号。Arch 不会安装这批文件。细节和重新导出的命令在 `macos/README.md`。

不建议同步：`github-copilot`，它可能包含登录凭据或 token，仓库已明确忽略；同理，不要加入 `~/.config/gh/hosts.yml`、SSH 私钥、云服务凭据和缓存目录。

`dust` 已加入，内容是 `reverse = true`。`fastfetch`、`lazygit`、`neovide` 仍留给 Arch 上已有的配置；这台 Mac 的 fastfetch 别名指向 Homebrew 自带 preset。

## 包

`Brewfile` 是 macOS 的安装清单。`run_onchange_before_install-packages.sh.tmpl` 在 Darwin 上执行 `brew bundle --no-upgrade`，缺的才装，不卸载已有的包。装完后，`run_onchange_after_darwin-app-prefs.sh.tmpl` 再写入上面的应用偏好。Arch 上同一批命令行工具走 `sudo pacman -S --needed`；`gh` 对应 `github-cli`，`sevenzip` 对应 `7zip`，另外补上 `kitty`。cask 和应用偏好都不会进 Arch。

Yazi 的 `eza-preview`、`smart-enter`、`ouch` 和两个 Catppuccin flavor 随仓库分发。`ya pkg install` 在 macOS 上会因为 `yazi-rs/plugins` 里的符号链接路径过长而失败，所以安装脚本只检查这些文件在不在。改 `package.toml` 之后，在 Linux 上运行 `ya pkg install`，再把新的插件目录拷回仓库。Linux 上还需要 `eza` 和 `ouch`，这两项已经在包清单里。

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
