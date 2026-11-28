# The Evil Within PS5 Patch — That Changed Everything

**version-2.0** — complete NeoEnabler patch collections for **CUSA00203** and **CUSA01190 (Hong Kong)**, PS4 edition, **game update 01.06**. Developed primarily on PS5 Pro.

**version-2.0** — 《恶灵附身》PS4 版完整补丁合集，支持 **CUSA00203 和港版 CUSA01190，游戏均需 01.06 更新**。两个编号分别提供 XML，主要在 PS5 Pro 环境开发。

- **[Release / 下载页](https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/releases/tag/version-2.0)**
- **XML:** [CUSA00203.xml](https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/releases/download/version-2.0/CUSA00203.xml) · [CUSA01190.xml](https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/releases/download/version-2.0/CUSA01190.xml)
- **ZIP with guide and fallbacks / 含说明及回退：** [CUSA00203](downloads/tew-cusa00203-version-2.0.zip) · [CUSA01190](downloads/tew-cusa01190-version-2.0.zip)
- [English guide](#english-guide) · [中文使用说明](#中文使用说明)

Each XML contains **13 options** and declares only its own game ID. Download the matching filename; do not merge regional files. Version 2.0 is the collection version, not the required game update.

每份 XML 有 **13 项**，只声明对应编号。按编号下载，不要合并或互相改名。2.0 是补丁合集版本，游戏仍须为 01.06。

> **Upgrade:** replace the old XML, then explicitly enable **Audio FIX and improve** and **Blood Flicker Fix - Extended** if wanted. Both names/setting IDs changed; the other eleven retain theirs. New blood coverage and the expanded combined audio logic remain console-unverified; earlier successful feedback does not certify these additions.
>
> **升级：** 覆盖旧 XML 后，按需要重新勾选 **Audio FIX and improve** 与 **Blood Flicker Fix - Extended**。两项更名，设置标识也改变，其余 11 项保留原标识。新增血液覆盖和扩大后的整合音效逻辑仍待实机验证，前版成功反馈不代表本次新增部分已验证。

## English guide

### Changes in version-2.0

| Area | Change |
| --- | --- |
| Audio | Replaces `Audio Playback - Test` / `Test 2` with **Audio FIX and improve**: shared first-block readiness, broader short-SFX startup protection, menu/UI prefetch, first-block/PLAY pairing and the native **47** ranked-sound limit. |
| Blood | Replaces `Blood Flicker Fix` with **Blood Flicker Fix - Extended**: retains M behavior and adds exact wrapped-prepass/base-resource fingerprints. Final color and alpha remain unchanged. |
| Retained features | Resolution/UI, 40/60/120 FPS, motion/distance blur, SMAA with the Chapter 5 FXAA fallback, mild colors and the confirmed revised intro skip. |
| Downloads | Separate XMLs, current fallback variants, bilingual guides, checksums, source excerpts and validation records. |

### Compatibility

| Item | Requirement / evidence |
| --- | --- |
| Game | The Evil Within, PS4 edition; CUSA00203 or CUSA01190 |
| Update | **01.06 / 1.06**, matching the installed region |
| Reference setup | PS5 Pro, firmware 13.20, NeoEnabler 0.7.0; a recorded setup, not universal certification |
| CUSA00203 | Earlier visual fixes, Test 2 audio improvement and revised intro skip have user feedback; new additions have offline checks |
| CUSA01190 | Executable and earlier targeted resources verified offline; newly added blood resource fingerprints have not been rechecked for this region |
| Other regions / DLC | Not certified; renaming an XML does not port its addresses or resource guards |

Use an already working [NeoEnabler](https://github.com/gasb07/NeoEnabler) and compatible PS4 XML patch environment. Pro, 8 GiB and 120 Hz requirements remain encoded in XML. This repository does not install that environment.

The supplied Hong Kong 01.06 executable's eight SELF payload segments, program headers and relative relocations matched the reference. Earlier checks also matched three blood shader bodies, targeted LUTs and the Chapter 5 puzzle map. Its original PKGs are no longer at their previous local paths, so **the new blood fingerprints were not rechecked against Hong Kong resources**. Unmatched shader bodies remain unchanged; added coverage may not activate for an unmatched regional resource. The previously verified hooks remain the same. Offline compatibility is not a full console playthrough.

### Installation and upgrade

1. Confirm title ID and **01.06**. Fully close the game and back up the existing XML.
2. Download the matching XML from Release assets, or extract the regional ZIP. Keep its filename:

   | Installed game | Console destination |
   | --- | --- |
   | CUSA00203 | `/data/user/patches/xml_orbis/CUSA00203.xml` |
   | CUSA01190 | `/data/user/patches/xml_orbis/CUSA01190.xml` |

   **Replace** the old file; do not merge entries. When browsing XML on GitHub, use **Raw / Download raw file**, not Save Page as HTML. Do not upload the entire ZIP, validation or source folders to the patch directory.
3. Refresh NeoEnabler's list. Choose at most **one resolution** and **one FPS option**, plus independent features as desired.
4. Enable **Audio FIX and improve** and **Blood Flicker Fix - Extended** if wanted. Their new IDs start disabled. The other eleven selections retain their IDs under the same regional filename. Changing regions requires selecting options again.
5. Apply settings, keep NeoEnabler running for launch requirements, and launch from a fully closed state. Fully restart after changing XML or options.

No eboot replacement, PKG repackaging or save editing is required. Do not stack old LAB, separate voice-limit or duplicate FPS/resolution patches. Install one full/fallback variant per regional destination.

### All 13 options

| Name | Effect / requirement |
| --- | --- |
| `1440p + UI Fix` | 2560×1440 with weapon-wheel, HUD and crossbow corrections; Pro mode |
| `1800p + UI Fix` | 3200×1800 with the same UI corrections; Pro mode |
| `4K + UI Fix` | 3840×2160 with the same UI corrections; Pro + 8 GiB |
| `40 FPS (60/120 FPS Off)` | 40 FPS target with 120 Hz output; other FPS options off |
| `60 FPS Unlock` | Allows up to 60 FPS; scene-dependent performance |
| `120 FPS Unlock` | Allows above 60 FPS, up to 120 FPS; requires 120 Hz output |
| `Motion Blur Off` | Disables camera and object motion blur together |
| `Distance Blur Off` | Disables the depth-of-field/bokeh path responsible for reported distant softness |
| `SMAA Anti-Aliasing` | SMAA with the accepted Chapter 5 puzzle-area switch to FXAA |
| `Blood Flicker Fix - Extended` | Accepted M behavior plus guarded prepass coverage; added streak coverage is experimental |
| `Adaptive Colors - Mild` | Mild adaptive chroma adjustment in recognized main-game LUTs |
| `Audio FIX and improve` | Integrated startup handling and native 47 ranked-sound limit; not an all-audio-fault guarantee |
| `Skip Intro Logo` | Revised Tango-logo skip, preserving setup/wait logic; successful user report |

No resolution/FPS selection leaves that part unpatched. Rendering labels do not remove letterboxing. FPS unlocks are ceilings, not locked-performance promises.

### Audio behavior and limits

- Retains first streamed block/PLAY pairing and Test 2 readiness behavior. Test 2 received substantially clearer ordinary-footstep feedback; some blood-surface footsteps remained uncertain.
- Extends bounded first-block retries to eligible named, non-looping `sound/` resources, including shared paths used by menus, items, weapons, enemies, dialogue and in-engine cutscenes. The current first-block request is bounded; a long track is no longer excluded simply because its total size exceeds 128 KiB.
- Expands short-SFX startup protection to eligible resources up to 128 KiB, retaining progress, expiry, stop, pause and instance checks, plus earlier specific cutscene handling. It does not replay expired sounds or keep them alive indefinitely.
- Adds menu/UI sounds to scoped prefetch; it does not preload every sound in a level.
- Raises ranked selection from **24 to the native maximum of 47**, retaining the **48-entry scratch array**, priority selection and **96 channel-cost budget**. This does not guarantee 47 audible voices: distance, volume, channel costs and material rules still apply.

All voices share at most **two requested 1 ms sleeps per cached audio-update timestamp**, with at most two per call, before returning to native scheduling. Requested sleep is not an end-to-end latency guarantee. More selected sounds can increase decoding, mixing and I/O work.

This is a game-side startup improvement, not a replacement with the PC audio backend. Loops, mid-stream starvation, untriggered events, silent assets and independent Bink movie audio are not universally fixed. **The expanded integrated option has offline validation; a full-game cure has not been established.**

### Blood extension and other limits

The extension adds a wrapped blend/Z-bias prepass variant and base-resource fingerprints absent from old M. It preserves M's original prepass edits and original final-color/alpha instructions. Matching requires a completed read, exact size and full original-content fingerprint. It does not globally suppress transparent objects or particles.

The residual long streak was reported in Chapter 2 near the lantern. **A coverage gap was identified, but the streak's live shader identity was not captured. The new build is not yet a confirmed fix for that video.** Shared users of the added program may also change; omitting a prepass can affect surface detail. Base-resource runtime usage remains unconfirmed.

- **40 FPS:** uses three refresh intervals at 120 Hz. At 60 Hz, the same pacing can yield about 20 FPS. Check actual display input frequency. The patch does not enable/guarantee VRR or sustained 4K/40.
- **SMAA:** not MSAA. The accepted puzzle fallback selects FXAA inside a coordinate region; matching coordinates on other maps can also trigger it.
- **UI:** weapon/HUD/bolt fixes remain; the deferred missing key icon/count in the weapon wheel is not fixed here.
- **Colors:** optional SDR adjustment, not native HDR or an HDMI RGB-range/bit-depth change. Dark materials, clipped detail, banding and unknown/DLC LUTs are not universally corrected.
- **Intro:** the revised `Skip Intro Logo` has successful feedback. The withdrawn `Skip Intro Videos` that stalled at the cover is excluded. Loading, prompts and button confirmation may remain.
- The maximum-effects experiment that reduced performance to around 20 FPS remains excluded.

### Fallbacks and troubleshooting

| Variant / symptom | Action |
| --- | --- |
| Without intro | [CUSA00203](fallback/without-intro/CUSA00203.xml) · [CUSA01190](fallback/without-intro/CUSA01190.xml): 12 current options; omits intro skip |
| Visual only | [CUSA00203](fallback/visual-only/CUSA00203.xml) · [CUSA01190](fallback/visual-only/CUSA01190.xml): 11 current options; omits audio and intro skip |
| Original blood | [CUSA00203](fallback/original-blood/CUSA00203.xml) · [CUSA01190](fallback/original-blood/CUSA01190.xml): 13 options; original M plus **new 47-limit audio** |
| Blood regression | Use original-blood, re-enable `Blood Flicker Fix`, fully restart |
| Audio regression | Disable `Audio FIX and improve` and fully restart, or use visual-only |
| Missing options | Check title ID, 01.06, filename, destination, raw XML download and refreshed list |
| 4K unavailable | Check Pro / 8 GiB support; do not bypass manager requirements |
| Duplicate options | Replace the XML and recheck selections; do not stack stale experiments |

Install each fallback under the same regional destination, replacing the full XML. Do not merge variants. Normal play is enough for further observations; repeated chapter reloads or diagnostic recordings are not required. Older ZIPs retained under `downloads/` are historical, not the version-2.0 recommendation.

### Validation and files

- Audio: **1,124 local instruction cases**, plus selection-limit/budget checks. Modeled cache, scheduling and NGS behavior do not reproduce console audio output.
- Blood: **2,136 CPU executions**, **968 old-M equivalence checks**, shader-reader checks and a limited GPU mask/branch model, not GPU rendering simulation.
- Complete XMLs are byte-identical to the latest locally validated blood-extension packages. Each region passed **2,048 legal full-package selections**, write-window/conflict checks and native NeoEnabler parsing. Release packaging also checks fallback variants.
- See [current distribution checks](validation/version-2.0/distribution.json), [public status](validation/public-status.json) and [assembly notes](source/README.txt). Historical reports describe their own builds; they do not certify newer behavior.

ZIPs contain only their matching XML, guide, current fallbacks, checksums and validation. `source/` holds review excerpts, not a standalone end-to-end rebuild system. No game PKG, complete executable, extracted textures/audio or raw console recordings are distributed.

Run `shasum -a 256 -c SHA256SUMS.txt` from the repository or extracted ZIP. The Release's separate manifest verifies its two XMLs and two ZIPs; keep those four downloads together when checking it.

## 中文使用说明

### 2.0 更新内容与兼容

本版有完整 13 项，主要更新两项：**Audio FIX and improve** 整合声音启动处理并提升至 47 项筛选上限；**Blood Flicker Fix - Extended** 扩大 M 血液修复的指纹覆盖。其余 11 项内容保留，包括 **40 帧模式**。

支持 **CUSA00203、CUSA01190，均需对应区域 01.06 更新**。参考环境 PS5 Pro / 13.20 / NeoEnabler 0.7.0 不是所有环境兼容保证。其他编号不能仅靠重命名 XML 适配，DLC 未完整核验。

港版程序入口及此前目标资源已有离线匹配记录；新增血液资源指纹尚未复核，因为原港版安装包已不在之前路径。不匹配的程序保持不变，不能保证新增覆盖在港版触发，也不等于港版全流程认证。

### 安装与升级

1. 确认编号与 **01.06** 更新，完全关闭游戏，备份原 XML。
2. 从 Release 下载对应 XML 或解压对应 ZIP，保持文件名并覆盖到：

   | 编号 | 主机路径 |
   | --- | --- |
   | CUSA00203 | `/data/user/patches/xml_orbis/CUSA00203.xml` |
   | CUSA01190 | `/data/user/patches/xml_orbis/CUSA01190.xml` |

   覆盖文件，不合并新旧选项。GitHub 文件页面用 **Raw / Download raw file**，不要保存 HTML 网页；不要把整个 ZIP、validation 或 source 文件夹传入补丁目录。
3. 刷新列表，**分辨率最多一项，帧率最多一项**，其余独立功能按需勾选。
4. 需要新版声音与血液补丁时，重新勾选 **Audio FIX and improve**、**Blood Flicker Fix - Extended**。更名导致两项标识改变，默认未开启；同一区域其余 11 项保留原标识。跨区域需要重新勾选。
5. 应用设置，保持 NeoEnabler 运行，再从完全关闭状态启动游戏。改 XML 或选项后均需完全重启。

不需要替换 eboot、重打 PKG 或改存档。不叠加旧 LAB、单独声源上限或重复帧率/分辨率补丁。每个区域只安装一种完整/回退版本。

### 全部选项

| 英文名称 | 功能与要求 |
| --- | --- |
| `1440p + UI Fix` | 2560×1440，含轮盘、HUD、弩箭修复；需 Pro |
| `1800p + UI Fix` | 3200×1800，含相同 UI 修复；需 Pro |
| `4K + UI Fix` | 3840×2160，含相同 UI 修复；需 Pro + 8 GiB |
| `40 FPS (60/120 FPS Off)` | 40 帧目标，需实际 120 Hz；其他帧率项关闭 |
| `60 FPS Unlock` | 允许最高 60 帧，实际随负载变化 |
| `120 FPS Unlock` | 允许超过 60、最高 120 帧；需 120 Hz，不保证锁定 120 帧 |
| `Motion Blur Off` | 一并关闭相机和物体动态模糊 |
| `Distance Blur Off` | 关闭此前确认造成远景模糊的景深/bokeh 路径 |
| `SMAA Anti-Aliasing` | SMAA，包含密室指定区域自动切回 FXAA |
| `Blood Flicker Fix - Extended` | M 方案加新增指纹覆盖，新增部分仍属实验性 |
| `Adaptive Colors - Mild` | 已识别本篇调色表的温和自适应色彩调整 |
| `Audio FIX and improve` | 整合声音启动改善与 47 项筛选上限，不保证消除所有漏音 |
| `Skip Intro Logo` | 修订版 Tango 标志跳过，保留初始化/等待，已有成功反馈 |

不勾选分辨率或帧率项时，本包不改变该部分行为。渲染分辨率标签不表示去除原有黑边。

### 声音补丁改了什么

保留 Test 2 的首次流式数据与 PLAY 配对，以及首次数据就绪处理。用户确认 Test 2 普通脚步明显改善；部分血液地面脚步仍不确定。此次将有限重试扩展到符合条件的 `sound/` 非循环资源共用路径，包括菜单、拾取、武器、敌人、对白及引擎内过场，并将菜单/UI 加入有限预取。

短音效启动保护统一到不超过 128 KiB 的符合条件资源，保留进度、到期、停止、暂停和实例检查，以及此前特定过场策略。长音轨的首块等待不再仅因整轨超过 128 KiB 而被排除，但当前请求仍受限。不会强制重放过期声音、无限保活或预加载整关全部音效。

**47 是筛选上限，不是保证同时听到 47 个声音。** 原有 48 项暂存数组、优先级及 96 通道成本预算不变，距离、音量、多声道成本与素材规则仍起作用。更多声音可能增加解码、混音和 I/O 开销。

所有声音在同一缓存音频更新时间戳下，合计最多请求两次 1 ms 等待，每次调用也最多两次，用完回到原调度。请求睡眠量不是端到端延迟保证。循环声、中途断流、未触发事件、素材静音及独立 Bink 视频音轨并未全部修复，也没有把后端替换为 PC 版。**扩大后的完整整合方案仍以离线验证为主，不宣称所有声音问题已消失。**

### 血液扩展与其他边界

旧 M 未识别的一种同类 wrapped 预处理程序及本体资源指纹现已加入。只在完整读取、尺寸和原始程序整体指纹均匹配时处理，保留 M 原有修改与原始最终颜色/透明度，不全局关闭透明物体或粒子。

**确认了覆盖缺口，但没有捕获第二章条状血迹的实际绘制程序标识。** 不能宣称录像残留已修复。同程序的其他材质使用者可能受影响，省略预处理可能影响表面细节；本体指纹在 01.06 运行时是否仍加载也未确认。

- **40 帧：** 120 Hz 下每帧占三个刷新间隔；60 Hz 下可能只有约 20 帧。核实显示器实际输入频率。此项不负责开启 VRR，也不保证全场景稳住 4K/40。
- **抗锯齿：** 是 SMAA，不是 MSAA。回退按坐标范围切 FXAA，其他地图相同坐标也可能触发。
- **UI：** 保留轮盘/HUD/弩箭修复；之前搁置的钥匙图标/数量问题没有修复。
- **色彩：** 可选 SDR 调整，不是原生 HDR，不改变 HDMI RGB 范围或位深；不保证恢复所有死黑细节、暗血材质或消除断层，未知/DLC 调色表可能不变。
- **片头：** 当前 `Skip Intro Logo` 已有成功反馈；曾卡封面的旧 `Skip Intro Videos` 排除。必要加载、提示、按键确认可能保留。
- 曾导致约 20 帧的全特效实验继续排除。

### 回退与排查

| 版本/情况 | 操作 |
| --- | --- |
| 不含片头 | [00203](fallback/without-intro/CUSA00203.xml) · [01190](fallback/without-intro/CUSA01190.xml)：12 项，保留新版声音和血液 |
| 纯画质 | [00203](fallback/visual-only/CUSA00203.xml) · [01190](fallback/visual-only/CUSA01190.xml)：11 项，去掉声音和片头 |
| 原血液 | [00203](fallback/original-blood/CUSA00203.xml) · [01190](fallback/original-blood/CUSA01190.xml)：13 项，回到原 M，**仍保留新版 47 上限声音** |
| 血液退步 | 覆盖原血液文件，重新勾选 `Blood Flicker Fix`，完全重启 |
| 声音退步 | 关闭 `Audio FIX and improve` 并重启，或换纯画质版 |
| 看不到选项 | 核对编号、01.06、文件名、路径、原始 XML 下载内容，并刷新 |
| 4K 不可用 | 检查 Pro/8 GiB 支持，不绕过要求 |
| 重复选项 | 覆盖 XML 后核对勾选，不叠加旧实验 |

回退仍覆盖同一区域主机路径，不合并。正常游玩即可观察，不要求反复读档或录日志。`downloads/` 留存的旧 ZIP 是历史版本，不是 2.0 推荐下载。

### 验证与文件

音频有 **1,124 项本地指令用例**及筛选/成本预算检查；血液有 **2,136 次 CPU 执行**、**968 次旧 M 等价回归**、程序读取和有限 GPU 掩码/分支检查。它们不等于真实 GPU 渲染、主机声音输出或通关测试。

两份完整 XML 与最新本地验证包字节一致。每地区核对 **2,048 种合法完整组合**、写入窗口/冲突及原生解析，本次发布另检查全部回退。见 [发布校验](validation/version-2.0/distribution.json)、[状态记录](validation/public-status.json) 与 [源码说明](source/README.txt)。历史报告仅描述当时版本。

区域 ZIP 只含对应 XML、说明、回退、校验和和验证资料；`source/` 是审阅用汇编片段，并非完整一键构建系统。不发布游戏 PKG、完整程序、提取的贴图/声音或原始录像。

仓库或 ZIP 解压目录可运行 `shasum -a 256 -c SHA256SUMS.txt`。Release 单独提供的同名清单用于两个 XML 与两个 ZIP，校验时将这四个下载文件放在同一目录。

## Credits / 致谢

- [gasb07 / NeoEnabler](https://github.com/gasb07/NeoEnabler): resolution/frame-rate foundations and integration / 分辨率、帧率基础及管理器集成。
- [Upstream issue #46](https://github.com/gasb07/NeoEnabler/issues/46): community observations / 社区反馈。
- Maintainer: console testing and iterative development with AI-assisted analysis/tools / 维护者持续实机测试与开发，配合 AI 辅助分析及工具。

Existing author credits are retained. See [LICENSE](LICENSE) and [NOTICE](NOTICE). Unofficial community patch / 保留已有署名，许可证与来源见上述文件；本项目为非官方社区补丁。
