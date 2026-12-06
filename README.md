# The Evil Within — PS5 Patch

[English](#english) · [简体中文](#简体中文)

## English

A community patch collection for the PS4 edition of *The Evil Within* on PS5 Pro with NeoEnabler. It includes resolution and HUD options, 40/60/120 FPS options, and picture, audio and startup fixes.

### Compatibility and downloads

**Game update 1.06** · **version-3.5** · **16 options**

Download the XML that matches your game ID. The release page also has ZIP packages and checksums. [CUSA00203.xml] · [CUSA01190.xml (Hong Kong)] · [GitHub Release]

Reference setup used for development and testing was PS5 Pro firmware 13.20 with NeoEnabler 0.7.0.

### Installation

1. Confirm the game ID and update version, then fully close the game.
2. In NeoEnabler's File Manager, copy the matching XML to `/data/user/patches/xml_orbis/`. Keep its filename and replace the existing XML for that ID.
3. Refresh the game list and enable the options you want. Choose **at most one resolution and one frame-rate option**. Reselect a resolution if you were using a removed Full Height profile. Turn off in-game letterboxing for fullscreen play.
4. Launch the game. Fully close and relaunch it after changing the XML or any option.

Keep `!_settings.xml` when replacing the XML. When upgrading from 3.2.1, reselect the renamed **Distance Blur & Screen Dirt Off** option. Each ZIP includes the matching public 3.2.1 XML in `rollback/`.

### Resolution options

The main scene size is the internal render size. Game output is the frame size after composition. The four UI Fix profiles use the game's compositor to scale the scene vertically to the listed output and include HUD and weapon-wheel fixes.

| NeoEnabler option | Main scene | Game output | Required mode |
| --- | ---: | ---: | --- |
| `1440p + UI Fix` | 2560×1024 | 2560×1440 | Pro |
| `1620p + UI Fix` | 2880×1152 | 2880×1620 | Pro · experimental |
| `1800p + UI Fix` | 3200×1280 | 3200×1800 | Pro |
| `4K + UI Fix` | 3840×1536 | 3840×2160 | Pro + 8 GiB |
| `FSR 1 Ultra Quality - 2954x1662 to 4K (Test)` | 2954×1662 | 3840×2160 | Pro + 8 GiB · experimental |

FSR Ultra Quality is the only FSR preset in this release. It adds EASU upscaling and RCAS sharpening and includes 4K HUD mapping. Keep in-game letterboxing off for this option. [AMD FSR 1]

### Frame rate and other options

| NeoEnabler option | What it does |
| --- | --- |
| `40 FPS (60/120 FPS Off)` | Targets 40 FPS. Requires 120 Hz output. |
| `60 FPS Unlock` | Allows up to 60 FPS. Actual frame rate varies by scene. |
| `120 FPS Unlock` | Allows up to 120 FPS. Requires 120 Hz output. |
| `Motion Blur Off` | Disables camera and object motion blur. |
| `Distance Blur & Screen Dirt Off` | Reduces distant depth-of-field blur, matched screen dirt, menu ink and title grain. Disables SSAO in gameplay and menu backgrounds to reduce the outline speckling seen in PS5 testing. Contact shadows and menu tones may look different. |
| `SMAA + Native FXAA` | Uses center-only sampling in the late FXAA pass across the resolution presets while SMAA is active. The Chapter 5 puzzle area keeps the native FXAA fallback. |
| `Blood Flicker Fix - Extended` | Reduces flicker on supported bloodstains and streaks. |
| `Color & Lighting` | Softens the oil-lamp wick, selected flames and the riverside bulb's glare. Uses stock point-light levels, volumetric lighting and global bloom. |
| `Audio FIX and improve` | Improves sound startup and footsteps on selected Chapter 3 stains. Raises the active sound-emitter selection limit to 36. |
| `Skip Intro Logo` | Skips the Tango logo at startup. |
| `Haystack Fire Performance (Test)` | Revision 0.7 lowers ignition smoke from 12 to 6, sparks from 100 to 40, ground fire from 150 to 75, and secondary flare particles from 200 to 50. Both flares are smaller. Burnout smoke drops from 10 to 4 and sparks from 125 to 50. Retains the firelight shadow optimization. |

Both regional XMLs passed offline checks. PS5 testing of the SSAO-off build removed the reported speckling along object edges in the tested scene. Frame rate still depends on the scene and preset. In CUSA01190, asset-specific changes such as menu masks, title grain and haystack tuning apply when the corresponding resource matches the verified fingerprint. [Release notes][GitHub Release]

Unofficial community patches. Thanks to the NeoEnabler contributors and the players who reported and tested issues. [NeoEnabler] · [Issue #46] · [License](LICENSE) · [Credits](NOTICE)

## 简体中文

《恶灵附身》PS4 版的社区补丁合集，供在 PS5 Pro 上使用 NeoEnabler 的玩家安装。包含高分辨率与界面修复、40／60／120 帧选项、画面与声音修复，以及跳过启动标志。

### 兼容版本与下载

**游戏更新 1.06** · **version-3.5** · **16 个选项**

按游戏编号下载对应的 XML。发布页也提供 ZIP 安装包和校验清单。 [CUSA00203.xml] · [CUSA01190.xml 港版] · [GitHub 发布页][GitHub Release]

开发和测试所用环境为 PS5 Pro 13.20 固件及 NeoEnabler 0.7.0。

### 安装

1. 确认游戏编号与更新版本，然后完全退出游戏。
2. 在 NeoEnabler 的 File Manager 中，将对应 XML 复制到 `/data/user/patches/xml_orbis/`。保留文件名，覆盖同编号的旧 XML。
3. 刷新游戏列表，按需勾选。**分辨率和帧率各最多选一项**。如果之前使用已移除的 Full Height 档，请重新选择分辨率。全屏游玩时关闭游戏内黑边。
4. 启动游戏。更换 XML 或调整选项后，都要完全退出并重新启动游戏。

升级时覆盖 XML，并保留 `!_settings.xml` 以继承原有勾选。从公开版 3.2.1 升级，需要重新勾选改名后的 **Distance Blur & Screen Dirt Off**。每区 ZIP 的 `rollback/` 目录附有对应的公开版 3.2.1 XML。

### 分辨率选项

主场景尺寸是游戏内部渲染尺寸，游戏输出是合成后的画面尺寸。四个 UI Fix 档使用游戏原有合成，将主场景纵向放大到表中所列的输出尺寸，并包含 HUD 和武器轮盘修复。

| NeoEnabler 选项 | 主场景 | 游戏输出 | 所需模式 |
| --- | ---: | ---: | --- |
| `1440p + UI Fix` | 2560×1024 | 2560×1440 | Pro |
| `1620p + UI Fix` | 2880×1152 | 2880×1620 | Pro · 实验档 |
| `1800p + UI Fix` | 3200×1280 | 3200×1800 | Pro |
| `4K + UI Fix` | 3840×1536 | 3840×2160 | Pro + 8 GiB |
| `FSR 1 Ultra Quality - 2954x1662 to 4K (Test)` | 2954×1662 | 3840×2160 | Pro + 8 GiB · 实验档 |

本版 FSR 只提供超高质量档，使用 EASU 放大、RCAS 锐化和 4K HUD 映射。启用此档时关闭游戏内黑边。 [AMD FSR 1]

### 帧率与其他选项

| NeoEnabler 选项 | 功能 |
| --- | --- |
| `40 FPS (60/120 FPS Off)` | 以 40 帧为目标。需实际 120 Hz 输出。 |
| `60 FPS Unlock` | 最高允许 60 帧，实际帧率随场景变化。 |
| `120 FPS Unlock` | 最高允许 120 帧，需实际 120 Hz 输出。 |
| `Motion Blur Off` | 关闭镜头和物体动态模糊。 |
| `Distance Blur & Screen Dirt Off` | 减轻远景景深模糊，处理已覆盖的屏幕污迹、菜单墨迹和标题颗粒。游玩和菜单均关闭 SSAO，减轻 PS5 实测中紧贴物体轮廓的颗粒。接触阴影和菜单明暗可能随之变化。 |
| `SMAA + Native FXAA` | SMAA 生效时，各分辨率档的后段 FXAA 使用中心采样。第五章谜题区沿用原生 FXAA 回退。 |
| `Blood Flicker Fix - Extended` | 减轻已覆盖的血迹和血丝闪烁。 |
| `Color & Lighting` | 柔化油灯灯芯、选定火焰和河边小灯泡的眩光。采用原版点光强度、体积光和全局泛光。 |
| `Audio FIX and improve` | 改善声音起播和第三章部分血迹的脚步声，活跃发声体筛选上限为 36。 |
| `Skip Intro Logo` | 跳过启动时的 Tango 标志。 |
| `Haystack Fire Performance (Test)` | 0.7 将点火烟雾从 12 降到 6、火星从 100 降到 40、贴地火从 150 降到 75、副光晕粒子从 200 降到 50。主副光晕均缩小，燃尽烟雾从 10 降到 4、余火星从 125 降到 50。沿用火光投影优化。 |

双区 XML 通过离线检查。PS5 测试中，关闭 SSAO 后，受测场景里紧贴物体轮廓的颗粒消失。实际帧率随场景和所选档位而变。港版的菜单遮罩、标题颗粒及草垛等资源改动在匹配已核对的指纹时应用。 [更新说明][GitHub Release]

本项目为非官方社区补丁。感谢 NeoEnabler 的贡献者，以及参与反馈和测试的玩家。 [NeoEnabler] · [Issue #46] · [许可证](LICENSE) · [致谢](NOTICE)

[CUSA00203.xml]: https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/releases/download/version-3.5/CUSA00203.xml
[CUSA01190.xml (Hong Kong)]: https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/releases/download/version-3.5/CUSA01190.xml
[CUSA01190.xml 港版]: https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/releases/download/version-3.5/CUSA01190.xml
[GitHub Release]: https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/releases/tag/version-3.5
[AMD FSR 1]: https://gpuopen.com/fidelityfx-superresolution/
[NeoEnabler]: https://github.com/gasb07/NeoEnabler
[Issue #46]: https://github.com/gasb07/NeoEnabler/issues/46
