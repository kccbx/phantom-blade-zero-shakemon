# 开发与构建

`Shakemeng/Scripts/` 是游戏加载的 Lua 代码，`Shakemeng/Native/` 是 Windows 手柄输入模块的 C 源码。本仓库对应 v0.205 正式版。构建所需的运行时美术文件可从同版本玩家包取得。[下载玩家包](https://www.nexusmods.com/phantombladezero/mods/1742?tab=files)

## 构建玩家包

需要 Python 3.12、Git 和 Zig 0.14.1。将 Zig 加入 PATH，或通过环境变量 `ZIG` 指定可执行文件。将同版本玩家包解压到源码目录旁的 `player/`，其中的 `Shakemeng/Assets/` 提供六个运行时美术文件。

在源码目录运行以下 PowerShell 命令。如果使用 Git 克隆的仓库，跳过前两行。

```powershell
git init
git add -- Shakemeng/Scripts
python tools/build_preview.py --release --assets-dir "../player/Shakemeng/Assets"
```

安装包生成在 `dist/`。要逐字节重建已发布的 **v0.205**，在一个独立的源码副本中先运行 `Copy-Item -LiteralPath ../player/README.md -Destination ./README.md`，再执行上述构建命令。初版安装包内的首页文档与当前文档不同，完整 ZIP 的 SHA-256 包含这份文档。

**English.** Extract the matching player ZIP to a sibling folder named `player`. In a fresh source ZIP, run all three commands above. In a Git checkout, run the last one. For a byte-identical v0.205 rebuild, first copy the shipped `player/README.md` over the README in a disposable source copy.

正式玩家包 `Shakemeng-v0.205.zip` 的 SHA-256 为 `b1091987cc026bc1a8a8d3d4e4d5986e1d54907d39c452dbaac9263e957eb640`。[三语发行说明](release/RELEASE-NOTES.md)
