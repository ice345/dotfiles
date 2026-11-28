# macOS 应用偏好

这些文件只在 macOS 上由 `run_onchange_after_darwin-app-prefs.sh.tmpl` 应用。`.chezmoiignore.tmpl` 忽略整个 `macos/`，所以它们不会被复制到家目录，Arch 也不会收到 `~/Library`。

偏好写入走 `defaults import`，并且只覆盖清单里的键。剪贴板历史、窗口位置、Sparkle 的检查时间、本机设备号会留在原处。

| 文件 | 内容 |
| --- | --- |
| `preferences/com.abueammar.tinycast.plist` | 功能开关、快捷键、模型、Command Code 连接定义 |
| `preferences/com.Ebullioscopic.Atoll.plist` | 刘海、歌词、HUD、快捷键、功能开关 |
| `preferences/com.colliderli.iina.plist` | 插件开关、音量和控制条位置 |
| `preferences/com.trongduong.snapzy.plist` | 截图和历史记录设置。导出目录写成 `__HOME__/Pictures/Snapzy` |
| `preferences/jp.sone.BLEUnlock.plist` | 解锁行为。不包含手机的设备号 |
| `preferences/org.m0k.transmission.plist` | 端口和速度限制 |
| `preferences/org.localsend.localsendApp.plist` | 端口、HTTPS、颜色、发送模式 |
| `rime/*.custom.yaml` | 鼠须管的个人补丁 |

在这台机器上改完设置后，重新导出：

```sh
python3 macos/export-preferences.py
```

不进仓库的内容：Atoll 和 Tinycast 的剪贴板或聊天记录，Atoll 开发版里的 Spotify token，LocalSend 的私钥和接收历史，Snapzy 的 security-scoped bookmark，Tinycast 已下载的扩展包，Rime 的词库、`.git` 和 `.gram`。词库仍是单独的 [rome](https://github.com/Orion-zhen/rome.git)。这台机器上 `rome.schema.yaml` 还有一行本地改动：`ascii_punct` 的 `reset` 为 `0`。
