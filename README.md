# The Evil Within — PS5 Patch

**version-2.1 · CUSA00203 / CUSA01190 · Game update 1.06 · 14 options**

《恶灵附身》PS4 版画质与声音补丁，主要在 PS5 Pro + NeoEnabler 环境开发。
Visual and audio patches for the PS4 edition, developed primarily on PS5 Pro with NeoEnabler.

**[下载 / Download version-2.1](https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/releases/tag/version-2.1)**

XML：[CUSA00203](https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/releases/download/version-2.1/CUSA00203.xml) · [CUSA01190 港版 / Hong Kong](https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/releases/download/version-2.1/CUSA01190.xml)

## 中文

### 安装

1. 确认游戏编号为 **CUSA00203 或 CUSA01190**、更新版本为 **1.06**，并已安装可用的 NeoEnabler。
2. 完全退出游戏，用 File Manager 将对应 XML **覆盖**到 `/data/user/patches/xml_orbis/`。保留文件名，直接替换整个文件。
3. 刷新补丁列表，按需勾选。**分辨率和帧率各最多选一项**；从 2.0 升级请重新勾选 **Color & Lighting**。
4. 启动游戏。以后更改补丁也需完全退出并重启，无需替换游戏文件。

### 相比 2.0

新增 **1620p＋UI**；色彩增强与高光、泛光柔化合并为 **Color & Lighting**；声音启动保护扩展到更多同类过场音轨，包括新游戏开场。声音筛选上限仍为 **47**。[完整更新说明](releases/version-2.1.md)

40 帧模式需要实际 **120 Hz** 输出；帧率解锁不保证稳帧。1620p 仍属实验档位，声音及血液改善也未覆盖全流程验证。本次不包含性能实验。

## English

### Install

1. Use **CUSA00203 or CUSA01190, update 1.06**, with a working NeoEnabler setup.
2. Fully close the game. Use File Manager to **replace** the matching XML in `/data/user/patches/xml_orbis/`. Keep its filename and replace the whole file.
3. Refresh the list. Choose at most **one resolution and one FPS option**. When upgrading from 2.0, enable **Color & Lighting** again if wanted.
4. Launch the game. Fully restart after any patch change; no game-file replacement is needed.

### Changes from 2.0

Adds **1620p + UI**; combines richer colors, softer highlights and reduced bloom in **Color & Lighting**; extends audio startup protection to more matching cutscene tracks, including the new-game opening. The sound-selection limit remains **47**. [Full release notes](releases/version-2.1.md)

40 FPS requires actual **120 Hz** output. Unlocks do not guarantee stable FPS. 1620p remains experimental; audio and blood improvements are not verified across the whole game. Performance experiments are not included.

## 选项 / Options

| Option | 功能 / Effect |
| --- | --- |
| `1440p / 1620p / 1800p / 4K + UI Fix` | 提高输出分辨率并修复 UI；需 Pro，4K 另需 8 GiB / Higher output resolution with UI fixes; Pro required, plus 8 GiB for 4K. |
| `40 FPS (60/120 FPS Off)` | 40 帧目标，需 120 Hz / 40 FPS target; needs 120 Hz. |
| `60 FPS Unlock` / `120 FPS Unlock` | 解锁帧率；120 档需 120 Hz / Unlock FPS; the 120 mode needs 120 Hz. |
| `Motion Blur Off` | 关闭动态模糊 / Disable motion blur. |
| `Distance Blur Off` | 消除远景景深模糊 / Remove distant depth-of-field blur. |
| `SMAA Anti-Aliasing` | 改善锯齿，第五章密室自动切换 FXAA / Smoother edges; automatic FXAA in the Chapter 5 puzzle area. |
| `Blood Flicker Fix - Extended` | 减少血液闪烁，含扩展血迹类型 / Reduce blood flicker with extra blood-streak coverage. |
| `Color & Lighting` | 增强色彩、柔化炫光，保留场景原始对比度 / Richer colors and softer glare; native scene contrast. |
| `Audio FIX and improve` | 改善音效及过场声音启动，47 项声音筛选上限 / Improve SFX and cutscene startup; 47-sound selection limit. |
| `Skip Intro Logo` | 跳过启动 Tango 标志 / Skip the startup Tango logo. |

仅支持上述游戏编号和版本；不要叠加旧实验 XML。 / Only the listed game IDs and update are supported; do not stack older experimental XMLs.

Thanks to [gasb07 / NeoEnabler](https://github.com/gasb07/NeoEnabler) and the [issue #46 community](https://github.com/gasb07/NeoEnabler/issues/46). 非官方社区补丁 / Unofficial community patch. [LICENSE](LICENSE) · [NOTICE](NOTICE)
