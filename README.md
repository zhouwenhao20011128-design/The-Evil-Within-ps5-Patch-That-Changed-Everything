# The Evil Within — PS5 Patch

[English](#english) · [简体中文](#简体中文)

## English

A community patch collection for the PS4 edition of *The Evil Within* on PS5 Pro with NeoEnabler. It includes higher resolutions with HUD fixes, 40/60/120 FPS options, picture and audio fixes, and an optional intro-logo skip.

### Compatibility and downloads

**Game update 1.06** · **version-2.2** · **15 options**

Download the XML that matches your game ID. The release page also has ZIP packages and checksums. [CUSA00203.xml] · [CUSA01190.xml (Hong Kong)] · [GitHub Release]

Reference setup used for development and testing was PS5 Pro firmware 13.20 with NeoEnabler 0.7.0.

### Installation

1. Confirm the game ID and update version, then fully close the game.
2. In NeoEnabler's File Manager, copy the matching XML to `/data/user/patches/xml_orbis/`. Keep its filename and replace the existing XML for that ID.
3. Refresh the game list and enable the options you want. Choose **at most one resolution and one frame-rate option**.
4. Launch the game. Fully close and relaunch it after changing the XML or any option.

### Patch options

| NeoEnabler option | What it does |
| --- | --- |
| `1440p + UI Fix` | 2560×1440 with HUD and weapon-wheel fixes. Requires Pro mode. |
| `1620p + UI Fix` | 2880×1620 with UI fixes. Requires Pro mode. Experimental. |
| `1800p + UI Fix` | 3200×1800 with UI fixes. Requires Pro mode. |
| `4K + UI Fix` | 3840×2160 with UI fixes. Requires Pro and 8 GiB modes. |
| `40 FPS (60/120 FPS Off)` | Targets 40 FPS. Requires 120 Hz output. |
| `60 FPS Unlock` | Raises the frame-rate ceiling to 60 FPS. |
| `120 FPS Unlock` | Raises the frame-rate ceiling to 120 FPS. Requires 120 Hz output. |
| `Motion Blur Off` | Disables camera and object motion blur. |
| `Distance Blur Off` | Removes distant depth-of-field blur. |
| `SMAA Anti-Aliasing` | Smooths edges and switches to FXAA in the Chapter 5 puzzle area. |
| `Blood Flicker Fix - Extended` | Reduces blood flicker, including on additional bloodstain types. |
| `Color & Lighting` | Enriches color and softens bloom and harsh highlights while preserving scene contrast. |
| `Audio FIX and improve` | Improves sound effects and in-engine cutscene audio startup. Raises the sound-selection limit to 47. |
| `Skip Intro Logo` | Skips the Tango logo at startup. |
| `Screen Grain Off` | Removes post-processing grain and lens-dirt overlays, including those intentionally added to scenes. |

Frame rates vary by scene. Both regional XMLs passed offline checks. Some scenes and DLC still need console verification. [Release notes][GitHub Release]

Unofficial community patches. Thanks to the NeoEnabler contributors and the players who reported and tested issues. [NeoEnabler] · [Issue #46] · [License](LICENSE) · [Credits](NOTICE)

## 简体中文

《恶灵附身》PS4 版的社区补丁合集，供在 PS5 Pro 上使用 NeoEnabler 的玩家安装。包含高分辨率与界面修复、40／60／120 帧选项、画面与声音修复，以及跳过启动标志。

### 兼容版本与下载

**游戏更新 1.06** · **version-2.2** · **15 个选项**

按游戏编号下载对应的 XML。发布页也提供 ZIP 安装包和校验清单。 [CUSA00203.xml] · [CUSA01190.xml 港版] · [GitHub 发布页][GitHub Release]

开发和测试所用环境为 PS5 Pro 13.20 固件及 NeoEnabler 0.7.0。

### 安装

1. 确认游戏编号与更新版本，然后完全退出游戏。
2. 在 NeoEnabler 的 File Manager 中，将对应 XML 复制到 `/data/user/patches/xml_orbis/`。保留文件名，覆盖同编号的旧 XML。
3. 刷新游戏列表，按需勾选。**分辨率和帧率各最多选一项**。
4. 启动游戏。更换 XML 或调整选项后，都要完全退出并重新启动游戏。

### 补丁选项

| NeoEnabler 选项 | 功能 |
| --- | --- |
| `1440p + UI Fix` | 2560×1440，含 HUD 和武器轮盘修复。需 Pro 模式。 |
| `1620p + UI Fix` | 2880×1620，含 UI 修复。需 Pro 模式，仍为实验档位。 |
| `1800p + UI Fix` | 3200×1800，含 UI 修复。需 Pro 模式。 |
| `4K + UI Fix` | 3840×2160，含 UI 修复。需 Pro 和 8 GiB 模式。 |
| `40 FPS (60/120 FPS Off)` | 以 40 帧为目标。需实际 120 Hz 输出。 |
| `60 FPS Unlock` | 将帧率上限提高到 60 帧。 |
| `120 FPS Unlock` | 将帧率上限提高到 120 帧。需实际 120 Hz 输出。 |
| `Motion Blur Off` | 关闭镜头和物体动态模糊。 |
| `Distance Blur Off` | 去除远景景深模糊。 |
| `SMAA Anti-Aliasing` | 改善锯齿，在第五章密室区域自动切换为 FXAA。 |
| `Blood Flicker Fix - Extended` | 减少血迹闪烁，覆盖更多血迹类型。 |
| `Color & Lighting` | 增强色彩，压低泛光和刺眼高光，保留场景对比度。 |
| `Audio FIX and improve` | 改善音效及游戏内过场的声音启动，将声音筛选上限提高到 47 项。 |
| `Skip Intro Logo` | 跳过启动时的 Tango 标志。 |
| `Screen Grain Off` | 去除后处理的屏幕颗粒与镜头污渍，包括场景刻意添加的同类效果。 |

实际帧率随场景负载变化。两区 XML 均通过本地检查，部分场景和 DLC 仍待实机验证。 [更新说明][GitHub Release]

本项目为非官方社区补丁。感谢 NeoEnabler 的贡献者，以及参与反馈和测试的玩家。 [NeoEnabler] · [Issue #46] · [许可证](LICENSE) · [致谢](NOTICE)

[CUSA00203.xml]: https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/releases/download/version-2.2/CUSA00203.xml
[CUSA01190.xml (Hong Kong)]: https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/releases/download/version-2.2/CUSA01190.xml
[CUSA01190.xml 港版]: https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/releases/download/version-2.2/CUSA01190.xml
[GitHub Release]: https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/releases/tag/version-2.2
[NeoEnabler]: https://github.com/gasb07/NeoEnabler
[Issue #46]: https://github.com/gasb07/NeoEnabler/issues/46
