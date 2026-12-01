# version-3.0-final

**The Evil Within 1.06 · CUSA00203 / CUSA01190 · 16 options**

## English

- All 16 options have concise bilingual descriptions in NeoEnabler. The guide lists each resolution's internal scene size and game output, including the four legacy UI Fix profiles.
- **FSR 1 Ultra Quality** renders at **2954×1662** and outputs **3840×2160** through EASU and RCAS. It requires Pro and 8 GiB. The three standalone 1080p, 1368p and 1440p Full Height profiles are retired.
- **Haystack Fire Performance 0.6** reduces ignition smoke from 30 to 12 and sparks from 200 to 100. Ground fire drops from 400 to 150. The haystack's dynamic firelight uses the existing cast-shadow optimization.
- **Audio FIX and improve** selects up to **36** active sounds and improves footsteps on selected Chapter 3 stains. **Color & Lighting** softens the oil lamp wick, selected flames and the riverside bulb.

Fully close the game, replace the matching XML in `/data/user/patches/xml_orbis/`, refresh NeoEnabler, then relaunch. An additive XML import retains retired options. Select at most one resolution and one frame-rate option. Each ZIP includes the last public version-2.5 XML for rollback.

Both regional packages passed offline checks. FSR performance and the latest haystack tuning await PS5 gameplay tests. The CUSA01190 haystack adjustment requires a matching asset fingerprint. [Installation and full option guide][guide-en]

## 简体中文

- NeoEnabler 的 **16 个选项**均附中英短注。使用说明列出了每个分辨率档的主场景和游戏输出尺寸，包括四个旧 UI Fix 档。
- **FSR 1 超高质量**以 **2954×1662** 渲染，经 EASU 放大和 RCAS 锐化至 **3840×2160**，需要 Pro 和 8 GiB。移除 1080p、1368p、1440p 三个独立 Full Height 档。
- **草垛优化 0.6** 将点火主烟雾从 30 减到 12，火星从 200 减到 100，贴地火焰从 400 减到 150，并采用草垛动态火光的投影优化。
- **音频修复**的声音筛选上限为 **36 路**，改善第三章部分血迹的脚步声。**色彩与灯光**柔化油灯灯芯、选定火焰和河边小灯泡。

完全退出游戏，将对应地区的 XML 覆盖到 `/data/user/patches/xml_orbis/`，刷新 NeoEnabler 后重启。合并导入会保留已移除的档位。分辨率和帧率各最多选一项。ZIP 内的 rollback 目录包含上一公开版 version-2.5 的 XML。

双区离线验证通过。FSR 性能与草垛最新调整待 PS5 实机验证，港版草垛资源需匹配已核对的指纹才会应用。 [安装与完整选项说明][guide-zh]

[guide-en]: https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/blob/version-3.0-final/README.md#english
[guide-zh]: https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/blob/version-3.0-final/README.md#简体中文
