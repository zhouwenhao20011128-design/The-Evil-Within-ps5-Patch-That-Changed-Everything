# The Evil Within — PS5 Patch

**version-2.0 · CUSA00203 / CUSA01190 · Game update 1.06**

《恶灵附身》PS4 版画质与音效补丁，主要在 PS5 Pro + NeoEnabler 环境开发。
Visual and audio patches for the PS4 edition, developed primarily on PS5 Pro with NeoEnabler.

**[下载 version-2.0 / Download](https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/releases/tag/version-2.0)**

直接下载 XML / Direct XML: [CUSA00203](https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/releases/download/version-2.0/CUSA00203.xml) · [CUSA01190 港版 / Hong Kong](https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/releases/download/version-2.0/CUSA01190.xml)

## 中文

### 安装

1. 确认游戏是 **CUSA00203 或 CUSA01190，版本 1.06**，并已安装可用的 NeoEnabler。
2. 完全退出游戏，把对应编号的 XML 放入主机 **`/data/user/patches/xml_orbis/`**，覆盖旧文件。保持原文件名，两个版本不要合并。
3. 刷新补丁列表，选择想要的功能。**分辨率最多选一个，帧率最多选一个。**
4. 升级后按需重新勾选 **Audio FIX and improve** 和 **Blood Flicker Fix - Extended**，然后重新启动游戏。

直接使用 Release 中的 XML 即可，不需要替换游戏文件。更改补丁后请完全退出并重启游戏。

### 2.0 更新

- **声音：** 整合脚步、拾取、菜单等声音的启动改善，声音筛选上限提升至 **47**。
- **血液：** 保留原有血液修复，增加对其他同类血迹的处理。
- **保留：** 分辨率/UI、40 帧模式、60/120 帧解锁、清晰度、抗锯齿、色彩和跳过片头。

声音补丁不保证解决所有漏音；新增血液覆盖仍待实机确认，港版新增血液资源也尚未复核。40 帧模式需要显示器实际以 **120 Hz** 运行；帧率解锁不代表所有场景都能稳帧。

## English

### Install

1. Use **CUSA00203 or CUSA01190, game update 1.06**, with a working NeoEnabler setup.
2. Fully close the game. Copy the matching XML to **`/data/user/patches/xml_orbis/`**, replacing the old file. Keep its filename; do not merge the two regions.
3. Refresh the patch list. Choose at most **one resolution** and **one FPS option**, plus any independent features you want.
4. When upgrading, re-enable **Audio FIX and improve** and **Blood Flicker Fix - Extended** if wanted, then restart the game.

Use the XML from Release assets. No game-file replacement is needed. Fully restart after changing patches.

### What's new

- **Audio:** combined startup improvements for footsteps, pickups, menus and other eligible sounds; ranked-sound limit raised to **47**.
- **Blood:** keeps the original fix and adds coverage for related blood shaders.
- **Retained:** resolution/UI fixes, 40 FPS mode, 60/120 FPS unlocks, clarity, anti-aliasing, colors and intro skip.

Audio improvements do not guarantee every missing sound is fixed. New blood coverage is not yet console-confirmed, and its added Hong Kong resource fingerprints have not been rechecked. **40 FPS requires actual 120 Hz output.** FPS unlocks do not guarantee a stable frame rate in every scene.

## 选项 / Options

| Option | 功能 / Effect |
| --- | --- |
| `1440p / 1800p / 4K + UI Fix` | 更高分辨率及 UI 修复 / Higher resolution with UI fixes. Pro required; 4K also needs 8 GiB. |
| `40 FPS (60/120 FPS Off)` | 40 帧模式，需 120 Hz / 40 FPS mode; requires 120 Hz. |
| `60 FPS Unlock` / `120 FPS Unlock` | 解锁帧率 / Unlock frame rate. 120 FPS needs 120 Hz. |
| `Motion Blur Off` | 关闭动态模糊 / Disable motion blur. |
| `Distance Blur Off` | 改善远景清晰度 / Remove distant blur. |
| `SMAA Anti-Aliasing` | 改善锯齿，包含第五章密室处理 / SMAA with the Chapter 5 puzzle-area FXAA fallback. |
| `Blood Flicker Fix - Extended` | 血液闪烁修复与扩展覆盖 / Blood flicker fix with expanded coverage. |
| `Adaptive Colors - Mild` | 温和增强色彩 / Mild color enhancement. |
| `Audio FIX and improve` | 声音播放改善及 47 项上限 / Audio startup improvements and 47-sound selection limit. |
| `Skip Intro Logo` | 跳过启动标志动画 / Skip the startup logo animation. |

不要叠加旧实验补丁。不适用于未经核对的其他编号或更新版本。
Do not stack older experimental patches. Other game IDs and updates are not verified.

Thanks to [gasb07 / NeoEnabler](https://github.com/gasb07/NeoEnabler) and the [issue #46 community](https://github.com/gasb07/NeoEnabler/issues/46). 非官方社区补丁 / Unofficial community patch. [LICENSE](LICENSE) · [NOTICE](NOTICE)
