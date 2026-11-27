# The Evil Within PS5 Patch — That Changed Everything

One patch collection for **The Evil Within, PS4 edition, CUSA00203 and CUSA01190 (Hong Kong), update 01.06**. Developed primarily on PS5 Pro with NeoEnabler.

一份通用补丁内容，支持 **《恶灵附身》PS4 版 CUSA00203 与港版 CUSA01190，更新版本均为 01.06**。主要在 PS5 Pro / NeoEnabler 环境中开发与测试。

**Current release / 当前版本：`tew-0106-unified-r01`**

- **[Universal XML / 通用 XML](TheEvilWithin_01.06.xml)**
- **Ready to install / 按编号直接安装：[CUSA00203.xml](CUSA00203.xml) · [CUSA01190.xml](CUSA01190.xml)**
- **[Complete ZIP / 完整压缩包](https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/raw/refs/heads/main/downloads/tew-0106-unified-r01.zip)**
- [English guide](#english-guide) · [中文使用说明](#中文使用说明)

The three root XML files are **byte-for-byte identical**, with both title IDs declared and one set of 13 options. They are alternative filenames for the same content. **The revised `Skip Intro Logo` is now confirmed working by the user on console.** This feedback does not certify a separate CUSA01190 playthrough; the Hong Kong port has passed offline compatibility checks.

根目录三份 XML **内容完全相同**：声明两个游戏编号，共用一套 13 个选项。它们只是同一内容的不同文件名。**用户现已确认修订版 `Skip Intro Logo` 实机可用。** 此反馈不等于港版全流程验证；港版目前已完成本地兼容性核对。

## English guide

### Compatibility

| Item | Requirement / evidence |
| --- | --- |
| Game | The Evil Within, PS4 edition |
| Title IDs | CUSA00203 and CUSA01190 only |
| Update | 01.06 / 1.06; install the matching regional update first |
| Reference setup | PS5 Pro, firmware 13.20, NeoEnabler 0.7.0 |
| CUSA00203 | User-tested visual/audio improvements and revised intro skip |
| CUSA01190 | Supplied 01.06 executable and targeted main-game assets verified offline; console playthrough pending |
| Other builds / DLC | Not certified by this release |

The Hong Kong executable has the same eight SELF segment payloads, program headers and relative relocations as the reference; only 39 container bytes differ. Three targeted blood shader bodies, 84 LUT occurrences (40 unique mip payload chains), and the Chapter 5 puzzle map also match. This is why the same patch writes can be shared. Renaming files for additional, unverified regions is not sufficient.

Use a working [NeoEnabler](https://github.com/gasb07/NeoEnabler) and compatible PS4 XML patch environment. This package does not install that environment. Pro, 8 GiB and 120 Hz requirements remain encoded in XML. The setup above is a record of testing, not a claim that every other setup is incompatible.

### Install the unified content

**NeoEnabler reads patches from the installed game's title-ID filename. A universal XML placed under an arbitrary filename will not automatically appear for both games.**

1. Confirm the installed title ID and version: CUSA00203 or CUSA01190, **01.06**.
2. Fully close the game and back up the existing regional XML, if present.
3. Download the ZIP and use the matching ready-named XML, or download the universal XML and rename it:

   | Installed game | Required console destination |
   | --- | --- |
   | CUSA00203 | `/data/user/patches/xml_orbis/CUSA00203.xml` |
   | CUSA01190 | `/data/user/patches/xml_orbis/CUSA01190.xml` |

   If both games are installed, place an identical copy at each destination. When downloading from GitHub, use **Raw / Download raw file**, not a saved HTML page.
4. Refresh the game's patch list in NeoEnabler. Choose at most **one resolution** and **one FPS option**, plus the independent features you want.
5. `Skip Intro Logo` may now be enabled normally. It remains optional; this update does not automatically change your selected options.
6. Apply settings, keep NeoEnabler running for launch requirements, and launch from a fully closed state. Repeat this after changing XML or options.

Existing selections are preserved when replacing the XML under the **same regional filename**: option names and setting hashes are unchanged. Moving from CUSA00203 to CUSA01190 requires selecting options again, because the filename participates in the setting hash.

No eboot replacement, PKG repackaging or save editing is required. Save conversion between regions is outside scope. Do not combine old LAB entries or duplicate resolution/FPS patches with this collection.

### Options

| Name | Effect / requirement |
| --- | --- |
| `1440p + UI Fix` | 2560×1440 rendering with weapon-wheel, HUD and crossbow corrections; Pro mode |
| `1800p + UI Fix` | 3200×1800 rendering with the same UI corrections; Pro mode |
| `4K + UI Fix` | 3840×2160 rendering with the same UI corrections; Pro + 8 GiB |
| `40 FPS (60/120 FPS Off)` | 40 FPS target using 120 Hz output; keep both other FPS options off |
| `60 FPS Unlock` | Allows gameplay up to 60 FPS; scene-dependent performance |
| `120 FPS Unlock` | Allows gameplay above 60 FPS, up to 120 FPS; requires 120 Hz output |
| `Motion Blur Off` | Disables camera and object motion blur together |
| `Distance Blur Off` | Disables the depth-of-field/bokeh path responsible for reported distant softness |
| `SMAA Anti-Aliasing` | SMAA with the accepted Chapter 5 puzzle-area switch back to FXAA |
| `Blood Flicker Fix` | Accepted M / full-color-lighting fix for reported PS5 Pro blood flicker |
| `Adaptive Colors - Mild` | Milder adaptive chroma adjustment in recognized main-game LUTs |
| `Audio Playback - Test` | Positively reported streamed-audio startup improvement; still experimental |
| `Skip Intro Logo` | Skips the startup Tango logo request while preserving setup and wait logic; **r02 user-confirmed working** |

Select no resolution or FPS option to leave that part of the game unpatched by this collection. Resolution labels describe rendering modes; the game's letterboxing still applies.

### Important behavior and known limits

- **40 FPS / 120 Hz:** 40 FPS uses three refresh intervals at 120 Hz. Verify actual display input frequency; at 60 Hz the same pacing can produce about 20 FPS. The option does not enable or guarantee VRR. Neither 4K/40 nor any unlocked FPS setting guarantees sustained performance in every scene.
- **SMAA:** the retained fix fully selects FXAA within the accepted puzzle-area coordinates. This is not MSAA. It is a coordinate check, not a universal chapter detector; other maps with matching coordinates may also trigger it.
- **UI:** the accepted weapon, HUD and bolt fixes are retained. The reported missing key icon/count when opening the weapon wheel remains deferred and is not fixed by this release.
- **Blood / colors:** the blood fix preserves the accepted M shader behavior. Adaptive Colors is optional, not native HDR, and does not change HDMI RGB range or bit depth. Very dark materials, clipped detail and all banding are not guaranteed to be corrected. DLC/unrecognized LUTs may remain unchanged.
- **Audio:** the candidate received major-improvement feedback, including immediate running-onset sound. It pairs eligible first blocks of non-looping streamed audio with a PLAY command and retains earlier bounded guard/prefetch logic. This is not the old 24-to-47 voice-limit experiment. All cutscenes, pickups, footsteps and synchronization are not proven fixed; resident playback and Bink audio are not changed by the new pairing mechanism.
- **Intro:** the current r02 `Skip Intro Logo` has a successful user report. The old r01 `Skip Intro Videos` caused a startup-cover stall and remains withdrawn. Necessary loading, static prompts and button confirmation can still remain.
- The former maximum-effects experiment is excluded following a reported performance drop to around 20 FPS.

### Fallback and troubleshooting

| File / symptom | Action |
| --- | --- |
| [Without intro](fallback/without-intro/CUSA00203.xml) / [Hong Kong name](fallback/without-intro/CUSA01190.xml) | 12 options, keeps visual/audio patches and omits intro skip |
| [Visual only](fallback/visual-only/CUSA00203.xml) / [Hong Kong name](fallback/visual-only/CUSA01190.xml) | 11 options, omits audio and intro skip |
| Options missing | Check the regional filename, 01.06 update, install path and XML content; refresh the list |
| Startup problem | Disable intro skip and fully restart, or use the without-intro fallback |
| Audio regression | Disable Audio Playback - Test and fully restart, or use visual-only |
| 4K unavailable | Check Pro / 8 GiB support; do not bypass unavailable requirements |
| Duplicate options after synchronization | Recheck selections; do not enable duplicate resolution/FPS or withdrawn LAB entries |

Install only one variant per regional destination, then fully restart. Do not merge fallback and full versions. No repeated chapter reloads or diagnostic recordings are needed simply to use this package.

### Validation and files

The preceding release/port checks covered **2,048 legal full-package selections**, write conflicts, native parser requirements, target executable and resource compatibility. This consolidation changes the title-ID list and intro status note only; all patch writes remain identical. New native parser checks confirm both title IDs, 13 options per installed filename, retained setting hashes and 01.06 gating. Fallbacks are checked as well.

The original audio candidate has 418 local instruction cases; the revised intro has 18 modeled local scenarios. These are not full-console emulation or a full playthrough. Frozen reports retain their original status; later console feedback is recorded in [public-status.json](validation/public-status.json).

`TheEvilWithin_01.06.xml` is the canonical combined content. The two regional XML files are identical installation copies. `validation/` contains retained research checks and the regional/unified packaging reports; `source/` contains selected assembly for review, not a standalone end-to-end rebuild system. No game PKG, complete executable, extracted game assets or raw console recordings are distributed.

Run `shasum -a 256 -c SHA256SUMS.txt` from the extracted package or repository to verify its files.

## 中文使用说明

### 兼容范围

支持 **CUSA00203、港版 CUSA01190，均需 01.06 更新**。参考环境为 PS5 Pro / 13.20 / NeoEnabler 0.7.0。CUSA00203 已有画质、声音改善及修订版片头跳过的用户反馈；港版已通过本地兼容核对，尚不等于实机全流程验证。其他区域、更新版本与 DLC 未获本项目认证。

港版程序的全部 8 个 SELF 段载荷、程序段布局及相对重定位与参考版一致，只有容器中的 39 个字节不同。3 种目标血液着色器、84 处调色表（40 份唯一 mip 载荷）和第五章密室地图也匹配。因此这两个版本可以共用同一套补丁写入，不能把这个结论推广为任意区域改名即可使用。

需要已有可运行的 [NeoEnabler](https://github.com/gasb07/NeoEnabler) 和 PS4 XML 补丁环境；本包不负责安装该环境。Pro、8 GiB、120 Hz 要求已写入 XML。

### 安装方法

**通用 XML 可以声明两个编号，但主机仍按游戏编号寻找文件；把通用名称直接放进去，不会自动给两个游戏加载。**

1. 确认游戏编号为 CUSA00203 或 CUSA01190，并已安装对应区域的 **01.06 更新**。
2. 完全关闭游戏，备份主机已有 XML。
3. 下载完整 ZIP，选择里面已命名的文件；或下载通用 XML 后改名，复制到：

   | 游戏编号 | 主机目标路径 |
   | --- | --- |
   | CUSA00203 | `/data/user/patches/xml_orbis/CUSA00203.xml` |
   | CUSA01190 | `/data/user/patches/xml_orbis/CUSA01190.xml` |

   两个游戏都安装时，在两个路径各放一份完全相同的内容即可。GitHub 下载请用 **Raw / Download raw file**，不要保存成 HTML 网页。
4. 刷新 NeoEnabler 中对应游戏的列表。**分辨率最多选一个，帧率最多选一个**，其余独立功能按喜好勾选。
5. **`Skip Intro Logo` 已获实机成功反馈，可以正常勾选。** 它仍为可选功能，此次合并不会擅自改变勾选状态。
6. 应用设置，保持 NeoEnabler 运行，再从完全关闭状态启动游戏。更换 XML 或选项后也需完全退出重启。

沿用相同区域文件名升级时，13 个选项的名称及设置标识都不变，原有勾选可保留；从 00203 转到 01190 时，由于文件名参与标识计算，需要重新选择。

不需要替换 eboot、重打游戏 PKG 或编辑存档；跨区域存档迁移不在本包范围内。不要叠加旧 LAB 实验或重复分辨率/帧率补丁。

### 全部选项

| 英文名称 | 功能与要求 |
| --- | --- |
| `1440p + UI Fix` | 2560×1440，含武器轮盘、HUD、弩箭 UI 修复；需要 Pro |
| `1800p + UI Fix` | 3200×1800，含相同 UI 修复；需要 Pro |
| `4K + UI Fix` | 3840×2160，含相同 UI 修复；需要 Pro + 8 GiB |
| `40 FPS (60/120 FPS Off)` | 40 帧目标，需实际 120 Hz；不能同时开启其他帧率项 |
| `60 FPS Unlock` | 允许最高 60 帧，实际帧数依场景负载变化 |
| `120 FPS Unlock` | 允许超过 60 帧、最高 120 帧；需 120 Hz，不代表锁定 120 帧 |
| `Motion Blur Off` | 合并关闭相机和物体动态模糊 |
| `Distance Blur Off` | 关闭此前确认造成远景模糊的景深/bokeh 路径 |
| `SMAA Anti-Aliasing` | SMAA，包含第五章密室区域自动切回 FXAA 的已接受方案 |
| `Blood Flicker Fix` | 保留完整颜色光照的 M 方案，修复已报告的 Pro 血液闪烁 |
| `Adaptive Colors - Mild` | 较温和的自适应色彩调整，作用于已识别的本篇调色表 |
| `Audio Playback - Test` | 已有明显改善反馈的流式声音启动修复，仍为实验性 |
| `Skip Intro Logo` | 跳过启动 Tango 标志播放请求，保留初始化和等待逻辑；**r02 已确认实机可用** |

没有勾选分辨率或帧率项时，本包不改变相应行为。分辨率是渲染模式标签，游戏原有黑边仍需考虑。

### 功能边界与回退

- **40 帧与 120 Hz：** 每帧占三个刷新间隔，需要核实显示器实际收到 120 Hz；60 Hz 下同样节奏可能只有约 20 帧。补丁不负责开启 VRR，也不保证所有场景稳住 4K/40。
- **抗锯齿：** 是 SMAA，不是 MSAA。密室方案在指定坐标范围完整切回 FXAA；它不是通用章节检测器，其他场景相同坐标也可能触发。
- **UI：** 保留已接受的轮盘、HUD、弩箭修复；此前武器栏钥匙图标/数量缺失问题继续搁置，本次没有修复。
- **色彩：** 不是原生 HDR，不改变 HDMI RGB 范围或位深；不能保证恢复所有死黑细节、暗血材质或消除全部断层。DLC/未识别调色表可能不变。
- **声音：** 已有跑步起始声音恢复和整体明显改善反馈，但不是所有脚步、拾取、过场及同步问题的完整保证。核心新增机制是把符合条件的非循环流式声音首块数据与 PLAY 指令一起提交，保留之前有限等待/预取逻辑；不是旧的 24→47 声源实验，也不改变 Bink 音轨等所有路径。
- **片头：** 当前 r02 `Skip Intro Logo` 已实测可用；曾卡封面的旧 r01 `Skip Intro Videos` 继续撤回。必要加载、静态提示和按键确认仍可能保留。
- 造成约 20 帧性能下降的“全特效拉满”实验没有收入本包。

需要回退时，可选 [不含片头版](fallback/without-intro/CUSA00203.xml) / [港版文件名](fallback/without-intro/CUSA01190.xml)（12 项），或 [纯画质版](fallback/visual-only/CUSA00203.xml) / [港版文件名](fallback/visual-only/CUSA01190.xml)（11 项）。每个区域只安装一种版本，覆盖到该区域原路径，不合并，然后完全退出重启。

看不到选项时，核对编号文件名、01.06 更新、路径及下载内容并刷新列表；声音退步时可单独关闭声音项；启动异常可关闭片头项。4K 不可用时检查 Pro/8 GiB 支持，不要绕过管理器限制。自动同步后若出现重复项，重新核对勾选。正常使用不需要反复读档或提交诊断录像。

### 验证与文件

此前整合/港版检查已覆盖 **2,048 种合法完整选项组合**、写入冲突、原生解析、程序与资源兼容。本次仅修改游戏编号列表和片头状态说明，所有补丁指令不变；新的原生解析检查确认两个编号、每个区域 13 个选项、设置标识保留及 01.06 版本限制，回退文件也已检查。

声音补丁保留 418 个本地指令用例记录，片头修订保留 18 个模型用例记录。这些不是完整主机模拟或通关测试。冻结报告继续保留生成时的状态，后续实机反馈见 [public-status.json](validation/public-status.json)。

`TheEvilWithin_01.06.xml` 为通用主文件，两个编号 XML 为内容完全相同的安装副本；`validation/` 保存研究与适配/整合报告，`source/` 为部分审阅用汇编源码，并非完整一键构建系统。不发布游戏 PKG、完整程序、提取的游戏素材或原始录像。

可在解压目录或仓库目录运行 `shasum -a 256 -c SHA256SUMS.txt` 校验文件。

## Credits / 致谢

- [gasb07 / NeoEnabler](https://github.com/gasb07/NeoEnabler): upstream resolution/frame-rate foundations and manager integration / 分辨率、帧率基础及管理器集成。
- [Upstream issue #46](https://github.com/gasb07/NeoEnabler/issues/46): community observations / 社区反馈。
- Maintainer: console testing and iterative development, with AI-assisted analysis and tools / 维护者持续实机测试与开发，配合 AI 辅助分析及工具。

Existing author credits are retained. See [LICENSE](LICENSE) and [NOTICE](NOTICE). This is an unofficial community patch / 保留已有作者署名，许可证与来源见上述文件；本项目为非官方社区补丁。
