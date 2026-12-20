# AIDE · Atlanage UI

Windows x64 编辑器，基于 Atlanage 和 AUI3。支持源码编辑、界面设计、编译和断点调试。

## 启动

从 [Releases](https://github.com/wc772/AtlanageUI/releases/latest) 下载 `AIDE-Windows-x64.zip`。解压后双击 `启动IDE.cmd`。按 `Ctrl+Shift+O` 打开 `AtlanageUI\起步项目`，切到 `main.at`，按 `F5` 运行。

`AtlanageUI\Atlanage UI.exe` 接受项目目录、源码或媒体文件路径。无参数时打开空工作区，恢复上次的模式、布局和外观。`--snapshot` 使用起步项目生成离线截图。

编译器、标准库和运行时随包提供。保留目录结构。在发布包目录运行 `.\启动IDE.cmd --test` 执行无窗口自检。

## 项目

选择「创建项目」并指定目录。目录名即项目名。非空目录需要确认。入口、清单或首页重名时取消创建。

```text
项目目录/
  main.at          入口
  app.json         项目名、入口、版本、输出路径和子系统
  页面/首页.at      窗口和控件
  组件/
  资源/
  build/           编译产物
```

单击「项目结构」折叠或展开文件树。目录变化自动刷新，外部写入不覆盖编辑中的内容。右键删除文件或子目录，确认后移至项目内的 `.Atlanage回收`。保存失败时取消移动。

IDE 模式下，新文件默认无后缀，保存在所选目录或当前文件目录。未打开项目时使用当前工作目录。

## 编辑与调试

| 快捷键 | 操作 |
| --- | --- |
| `Ctrl+O` / `Ctrl+Shift+O` | 打开文件 / 项目 |
| `Ctrl+N` | 新建文件 |
| `Ctrl+S` / `Ctrl+Shift+S` | IDE 模式下保存当前文件 / 另存为 |
| `Ctrl+Space` | 显示补全，`Tab` 接受，`Esc` 取消 |
| `Ctrl+Z` / `Ctrl+Y` | 空闲时撤销 / 重做 |
| `Shift+滚轮` | 横向滚动 |
| `F1` | 学习指南 |
| `F7` / `Ctrl+B` | 编译 |
| `F5` | 运行当前源码，断点暂停时继续 |
| `F9` / 单击行号 | 切换断点 |
| `Shift+F5` / `Ctrl+Z` | 终止编译或运行 |

`F5` 以当前 `.at` 或无后缀源码为入口。运行项目时先选中 `main.at` 或清单指定的入口。切换标签不影响已启动的任务。

调试使用临时源码副本，支持入口文件和通过独立一行 `引用.文件("./相对路径.at");` 静态引用的项目文件。程序在断点语句执行前暂停。运行中添加的断点下次生效。

编译前、切换项目和正常退出时自动保存。磁盘版本有变化时，恢复副本写入 `%LOCALAPPDATA%\AtlanageUI`。编译成功后才替换正式产物。

## 界面设计

「设置 → IDE 模式」和「返回设计器」切换工作台，保留未保存的内容。选择「更方便的创建」将画布移至中央。拖动控件调整位置，拖动右下角手柄缩放，双击灰色参数补入声明。

选中页面空白处，双击「图标」选择 ICO 或 PNG。窗口通过 `图形.设定图标("资源/app.ico");` 加载图标，分发时保留资源文件。相对路径优先从程序目录查找，默认的 `build` 目录还会向上查找项目根目录。

「设置」控制编辑器背景、玻璃材质和动效。「＋ 控件」向项目添加玻璃卡片、按钮或开关，并补入 `标准库/AUI3/液态玻璃.at` 引用。

## 预览 AIDE

打开本仓库的源码目录，选中 `main.at`。设计器默认运行已安装的 AIDE，显示起步项目。点击画面即可操作。支持鼠标、拖动、滚轮、快捷键和中文输入。按 `Esc` 或点击画面外部，键盘焦点回到编辑器。

「编译预览」保存项目，编译并运行当前源码。编译失败或取消时保留上一帧。点击「停止」结束预览，点击「内置」恢复随包版本。切换文件或项目时结束预览。旧版入口仅支持静态画面。

预览中的编辑和设置只在本次运行中有效。文件管理、外部窗口和再次编译请在外层操作。普通 AUI3 项目仍可直接拖动控件，引用页优先显示未保存的内容。

## 媒体预览

图片和视频使用只读标签。空格播放或暂停，左右方向键跳转 5 秒。播放速度为 0.5、1、1.25、1.5、2、5、10 或 15 倍。预览每边上限 4096 像素，视频最高 30 帧/秒。切换标签时停止播放。

常用图片由 AUI3 加载。视频和其他图片格式依赖 `ffprobe.exe`、`ffmpeg.exe`，音频播放依赖 `ffplay.exe`。工具放在程序目录或 `PATH` 中。

## 从源码构建

将[编译器发布包](https://github.com/wc772/atlanage/releases/latest)解压到独立目录，在其中新建 `AtlanageUI`。交互预览需要同版的 `atl_aui3.obj` 和 `标准库/AUI3`。复制本项目的 `.at`、`AtlanageUI.json`、PNG 图片及 `窗口`、`页面`、`起步项目` 到 `AtlanageUI`。在 `AT-V2.exe` 所在目录执行：

```powershell
.\AT-V2.exe -exe AtlanageUI/main.at atl_aui3.obj -gui '-out=AtlanageUI/Atlanage UI.exe'
Copy-Item .\atl_aui3_backends.dll .\AtlanageUI\
& '.\AtlanageUI\Atlanage UI.exe'
```

## 测试

`--windows` 检查窗口与浮窗，`--ide` 检查文件和断点，`--build` 检查构建与调试，`--workspace` 检查项目、终端和媒体预览。视频路径可省略。`--preview-test` 检查运行预览，`--memory` 测量连续重绘和重复解析的私有内存增量。

```powershell
.\AT-V2.exe -exe AtlanageUI/自检.at atl_aui3.obj -cui '-out=AtlanageUI/suite.exe'
.\AtlanageUI\suite.exe --windows
.\AtlanageUI\suite.exe --ide
.\AtlanageUI\suite.exe --build
.\AtlanageUI\suite.exe --preview-test
.\AtlanageUI\suite.exe --memory
.\AtlanageUI\suite.exe --workspace 'D:\示例视频.mp4'
```
