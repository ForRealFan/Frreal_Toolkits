# Media_ScrapingTools (多平台音视频自动化抓取工具包)

> **一个源于真实生活痛点、面向跨设备同步与剪辑工作流的轻量级媒体抓取工具集。**  
> *A lightweight media scraping toolkit born from real-world needs, built for cross-device synchronization and video editing workflows.*

---

## 💡 开发初心与背景故事 / Origin & Motivation

这个工具包的诞生源于一次非常具体的生活场景：最初为了帮姐姐的学生下载教学与观影视频，我在远程协助另一台电脑执行抓取脚本时，深刻体会到了**环境配置碎片化**、**命令行参数繁琐**以及**跨设备脚本同步困难**的痛点。

与其每次在不同电脑上重复配置环境、手敲长串指令，不如将这些高频需求封装成标准化、可复用的自动化工具包（Toolkit），并借助 GitHub 实现云端版本管理与多端同步。这也是我从零开始搭建个人开源工程体系的第一次实践。

---

## 📂 目录结构 / Directory Structure

```text
Media_ScrapingTools/
├── scripts/               # 核心自动化批处理脚本 (Core Windows Batch Scripts)
│   ├── grab_hub.bat       # 【推荐入口】多模式交互调度中枢 (All-in-one Interactive Hub)
│   ├── grab_1080p.bat     # 常规 1080P H.264 剪辑流畅版 (1080p MP4 optimized for NLE editing)
│   ├── grab_4k.bat        # 4K 最高原画封装版 (4K best quality MP4 container)
│   └── grab_auth.bat      # Cookie 鉴权限制内容版 (Auth-required media via cookies)
├── bin/                   # 外部依赖二进制程序存放处 (External Binaries - Ignored by Git)
└── downloads/             # 媒体输出目录 (Output Directory - Ignored by Git)
```

---

## ⚙️ 环境依赖与前置要求 / Prerequisites & Dependencies

在新的工作环境部署本工具包时，请确保满足以下条件：

1. **Python 运行环境 (Python Environment)**：
   - 建议宿主机安装 **Python 3.10+** 并勾选 `Add Python to PATH`（环境变量）。
   - *经验备注*：部分轻量版 `yt-dlp.exe` 启动器或源码调用依赖系统底层 Python 解释器；提前配置好全局 Python 环境可避免在干净电脑上出现运行报错。
2. **核心二进制组件 (Core Binaries)**：
   请自行下载以下开源组件并放入 `bin/` 目录：
   - **`yt-dlp.exe`**：核心媒体流解析引擎（Core media extractor）。
   - **`ffmpeg.exe`**：音视频分离流无损混流与封装工具（Audio/Video muxer）。
   - **`deno.exe`** *(推荐 / Recommended)*：JavaScript 运行时环境，用于解析网页端动态签名参数，避免抓取高画质长视频时触发 `HTTP 403` 验证拦截。

---

## 🚀 快速使用 / Quick Start (Windows)

1. 进入 `scripts/` 目录，根据需求双击对应的 `.bat` 脚本：
   - **日常剪辑素材**：运行 `grab_1080p.bat`（锁定 `avc1` H.264 编码 + M4A 音频，确保导入剪映 / Premiere / DaVinci Resolve 时间轴丝滑不卡顿）。
   - **超高画质原片**：运行 `grab_4k.bat`（自动拉取最高分辨率流并强制封装为 `.mp4`）。
   - **登录受限内容**：使用浏览器插件（如 *Get cookies.txt LOCALLY*）导出 Netscape 格式的 `cookies.txt` 放入 `bin/` 目录，随后运行 `grab_auth.bat`。
2. 在弹出的终端窗口中粘贴视频链接并按回车，成品将自动保存至 `downloads/` 目录。

---

## 🗺️ 未来演进与跨平台备忘录 / Future Roadmap & macOS Migration Notes

考虑到个人主力工作环境计划于**明年秋季迁移至 macOS**，本工具包的后续迭代规划如下：

- - [x] **Phase 1 - Windows 交互优化 (Completed in v1.1)**：已整合统一交互菜单入口 `grab_hub.bat`，支持 1080P / 4K / Cookie 鉴权模式无缝切换。
- [ ] **Phase 2 - macOS 跨平台适配 (Shell Scripts)**：
  - 新增 `scripts_mac/` 目录，编写对应的 `.sh`（Zsh/Bash）自动化脚本替代 Windows 专属的 `.bat` 文件。
  - 利用 macOS 原生包管理器 **Homebrew**（`brew install yt-dlp ffmpeg deno python`）替代手动放置 `bin/*.exe` 的依赖管理方式，实现环境一键初始化。
- [ ] **Phase 3 - 字幕与元数据自动化**：增加双语字幕自动提取（`.srt`）与按日期/频道自动归档目录的功能，进一步服务于多语言音视频素材整理与剪辑工作流。