# The Evil Within PS5 Patch — That Changed Everything

A consolidated NeoEnabler patch collection for **The Evil Within, PS4 edition, CUSA00203 v01.06**, developed and tested primarily on a **PS5 Pro**. Higher-resolution rendering, corrected weapon UI, clearer distant scenery, SMAA with a puzzle-room fallback, a blood-flicker fix, adjustable presentation, and an experimental audio playback improvement.

面向 **《恶灵附身》PS4 版 CUSA00203 / 1.06** 的 NeoEnabler 整合补丁，主要在 **PS5 Pro** 上研究与测试。包含高分辨率、完整武器 UI 修复、远景清晰度改善、带密室回退的 SMAA、血液闪烁修复、色彩调整，以及实验性声音播放改善。

**[English guide](#english-guide) · [中文使用说明](#中文使用说明) · [Download XML / 下载 XML](CUSA00203.xml) · [Download ZIP / 下载压缩包](downloads/tew-cusa00203-0106-skip-intro-r02.zip)**

> **Current build: `tew-cusa00203-0106-skip-intro-r02`.** The existing 12 visual/audio options are preserved. The new **`Skip Intro Logo` has not yet been confirmed on console**; leave it off for your first launch. The previous `Skip Intro Videos` implementation caused a reported startup-cover stall and has been withdrawn.
>
> **当前版本：`tew-cusa00203-0106-skip-intro-r02`。** 原有 12 个画质与声音选项保持不变。新选项 **`Skip Intro Logo` 尚未得到主机成功反馈**，建议首次启动保持关闭。旧 `Skip Intro Videos` 曾收到卡在启动封面的反馈，已撤回。

## English guide

### 1. Compatibility and requirements

| Item | Supported target / requirement |
| --- | --- |
| Game | **The Evil Within — PS4 edition** |
| Title ID | **CUSA00203 only** |
| Game update | **01.06 / 1.06** |
| Reference test setup | PS5 Pro, firmware **13.20**, NeoEnabler **0.7.0** |
| Patch environment | A working NeoEnabler and compatible PS4 XML patch-loading setup; this repository does not install that environment |
| High-resolution modes | PS4 Pro mode; requirements are encoded in the XML |
| 4K rendering option | PS4 Pro mode **and 8 GiB mode** |
| 40 FPS / 120 FPS options | An actual **120 Hz output connection** and compatible display |

These addresses are tied to the analyzed CUSA00203 v01.06 executable. **Renaming this XML to CUSA00375 or another region does not port the patch.** Other game builds, firmware versions, base PS5 hardware and DLC are not certified by this project. The reference setup is a record of testing, not a claim that other setups cannot work.

NeoEnabler uses the selected options' requirements to request Pro mode, 8 GiB mode and 120 Hz at launch. Keep the manager running and follow its own compatibility guidance. See [NeoEnabler](https://github.com/gasb07/NeoEnabler) and the [reviewed upstream instructions](https://github.com/gasb07/NeoEnabler/blob/4714b587107dccfee071145446fe3b749c7ef92c/README.md#game-patches).

### 2. Which file should I use?

| File | Contents / purpose |
| --- | --- |
| **[CUSA00203.xml](CUSA00203.xml)** | Latest complete XML: 13 optional entries, including the revised experimental intro-logo skip |
| **[Complete ZIP](downloads/tew-cusa00203-0106-skip-intro-r02.zip)** | The same XML, local validation records, Chinese installation notes and the previous complete XML for rollback |
| [Without intro skip](fallback/without-intro/CUSA00203.xml) | The previous 12-option collection, including the positively reported audio candidate; no startup-skip entry |
| [Visual only](fallback/visual-only/CUSA00203.xml) | The 11-option visual collection, without the audio candidate or startup skip |

**Install one XML, not all three.** Every variant must be installed under the same target filename, `CUSA00203.xml`. Do not merge them or enable old LAB versions alongside this collection.

The root XML and the XML inside the ZIP are identical. All 12 previous option names, setting identifiers and patch payloads are unchanged in the current build. The revised intro option has a new identifier and is off unless you enable it.

### 3. Installation, step by step

1. **Check the game's title ID and update version:** CUSA00203, 01.06. Check the installed game, not just the filename of a downloaded package.
2. **Completely close the game.** Returning to the title menu or leaving it suspended does not start a new game process.
3. Download the [ZIP](downloads/tew-cusa00203-0106-skip-intro-r02.zip) and extract it, or open [CUSA00203.xml](CUSA00203.xml) and use GitHub's **Raw / Download raw file** control. Do not save GitHub's HTML page as an XML file.
4. Back up your existing console XML. Copy the selected `CUSA00203.xml` to:

   ```text
   /data/user/patches/xml_orbis/CUSA00203.xml
   ```

5. Use your working PS5 file manager or FTP setup to replace that file. The content should begin with an XML declaration and contain `<Patch>` and `<Metadata>` entries, not HTML.
6. In NeoEnabler's game patch list, open **The Evil Within / CUSA00203** and check that the option names below appear. If the list is stale, reload the panel. Keep NeoEnabler running for the launch requirements.
7. Select **at most one resolution** and **at most one frame-rate option**. Enable the individual visual features you want. You can keep `Audio Playback - Test` enabled if it is already helping your game. **Leave `Skip Intro Logo` off for the first launch.**
8. Save/apply the settings using your patch manager and launch the game from a fully closed state. Repeat this full close-and-launch cycle after changing the XML or patch selections.

For the 4K option, also set the PS5 output appropriately for your 4K display. Do not bypass an unavailable/greyed-out 8 GiB requirement. For 40 FPS and 120 FPS modes, check the display's information screen for **120 Hz**; a menu setting alone does not prove the game's active output mode.

### 4. Every option explained

| Exact option name | What it does | Selection / status |
| --- | --- | --- |
| `1440p + UI Fix` | Requests 2560×1440 rendering and includes the weapon wheel, health/ammo HUD and complete crossbow/bolt UI fixes | Choose one resolution; requires Pro mode |
| `1800p + UI Fix` | Requests 3200×1800 rendering with the same integrated UI corrections | Choose one resolution; requires Pro mode |
| `4K + UI Fix` | Requests 3840×2160 rendering with the same integrated UI corrections | Choose one resolution; requires Pro + 8 GiB |
| `40 FPS (60/120 FPS Off)` | Targets 40 FPS with 120 Hz output | Choose one frame-rate mode; do **not** also enable 60/120 FPS Unlock |
| `60 FPS Unlock` | Removes the 30 FPS gameplay cap for operation up to 60 FPS | Actual performance depends on the scene and resolution |
| `120 FPS Unlock` | Allows gameplay above 60 FPS, up to 120 FPS, and requests 120 Hz output | This is an unlock, not a promise of a locked 120 FPS |
| `Motion Blur Off` | Disables camera and object motion blur together | One combined option |
| `Distance Blur Off` | Disables the depth-of-field/bokeh blur responsible for the reported distant softness | Replaces the need for the earlier separate depth-of-field experiment |
| `SMAA Anti-Aliasing` | Uses SMAA and automatically switches to FXAA in the tested Chapter 5 puzzle-room area, returning to SMAA outside it | The accepted room fix is integrated; no second AA option is needed |
| `Blood Flicker Fix` | Applies the accepted **M / full-color-lighting** fix for reported PS5 Pro blood flickering | User reports successful repair in tested scenes; not an all-material/all-chapter guarantee |
| `Adaptive Colors - Mild` | Applies a milder adaptive chroma adjustment across the supported main-game color tables, retaining the colored-shadow adjustment | Optional appearance preference; not native HDR or a guaranteed PC color match |
| `Audio Playback - Test` | Improves eligible streamed audio startup by submitting the first data block and a PLAY command together; retains the earlier bounded guard/prefetch logic | Positive user feedback; still experimental |
| `Skip Intro Logo` | Cancels only the startup Tango logo playback request while keeping the original setup and subsequent wait logic | **Revised r02 candidate; console result unconfirmed** |

Resolution names describe the rendering mode. The game's letterboxing and presentation remain relevant; these labels do not imply every visible scene fills a 16:9 frame. Selecting no resolution or no FPS option leaves that part of the game's behavior unpatched by this collection.

#### 40 FPS, 120 Hz and VRR

**40 FPS is the game frame-rate target; 120 Hz is the display refresh rate.** The mode uses three refresh intervals per presented frame. The maintainer reported this mode working well, but it does not make every scene capable of sustaining 40 FPS at 4K.

An actual 120 Hz output path is essential for this mode: at 60 Hz, the same three-interval pacing would correspond to roughly 20 FPS. If the game is unexpectedly slow, check the active refresh rate before changing more patches.

The XML requests 120 Hz; **it does not enable or guarantee VRR**. VRR and refresh rate are separate settings. A 120 Hz indication is not evidence that VRR is active, nor that the game is rendering 120 FPS.

#### SMAA and the Chapter 5 puzzle room

The game uses **SMAA**, not MSAA, in this patch. Earlier attempts that disabled SMAA without restoring FXAA did not reliably resolve the room's blur/stretching. The retained version switches the AA selection fully back to FXAA within the accepted area's boundaries.

The region test is coordinate-based and is **not a universal chapter detector**. Other locations with matching coordinates may also trigger the fallback. The reported Chapter 5 result was successful; this is not a guarantee for every transition in the game.

#### Audio: what has actually improved?

The latest audio candidate received a report of **major improvement**, including sound being audible from the start of running and no new problems noticed during that reported play session. That feedback is encouraging, but it does not establish that every cutscene, pickup, footstep and synchronization issue has been solved throughout the game.

The new pairing applies to eligible first blocks of **non-looping streamed audio**. Later blocks, purely resident playback and Bink video audio are not changed by that mechanism. The retained earlier startup guard and prefetch have a narrower resource scope. This is **not** the old 24-to-47 voice-limit experiment, and it is not a proven fix for an audio memory leak.

No repeated chapter reloads or diagnostic log collection are required simply to use this release. If a new audio problem appears, disable only `Audio Playback - Test`, fully restart and continue using the visual options.

#### Colors and dark scenes

The current option is **`Adaptive Colors - Mild`**, not the earlier red/green-only experiments or a simple global “140% saturation” control. It targets recognized main-game LUTs; unrecognized and DLC LUTs can remain unchanged. It does not change HDMI RGB range, output bit depth, display HDR, or the game's SDR output into native HDR.

Very dark blood/materials, already-clipped shadow detail and all color banding are not guaranteed to be corrected. If the result is too colorful or unsuitable for your display, disable this option independently of the blood and clarity fixes.

### 5. Suggested way to choose settings

Keep a previously satisfactory resolution/FPS combination when updating; the existing options have not changed. For a new setup, select one resolution and one frame-rate mode based on your display and the performance you can sustain, then add the independent visual options you prefer.

For a 40 FPS configuration, select `40 FPS (60/120 FPS Off)` with the desired resolution and verify 120 Hz output. **4K + 40 FPS is a configurable combination, not a guaranteed locked-performance preset.** If demanding scenes miss the target, a lower rendering resolution may help; the game can also have bottlenecks that resolution changes do not solve.

The former “all effects at maximum” experiment is not included: it caused a reported severe performance loss, around 20 FPS. A powerful GPU alone did not make that preset practical.

### 6. Troubleshooting and rollback

| Symptom | What to do |
| --- | --- |
| Stuck at the startup cover after trying the old skip option | Disable `Skip Intro Videos`, close the game completely, and replace the old XML. That implementation is withdrawn. Use the [without-intro fallback](fallback/without-intro/CUSA00203.xml) to remove it entirely |
| The revised `Skip Intro Logo` also causes a startup problem | Disable it and start a new game process. Its console behavior is still unconfirmed; it is not necessary for any other feature |
| New options do not appear | Check CUSA00203/01.06, the exact install path, and whether the downloaded file is XML rather than a GitHub HTML page; reload the manager's list |
| 4K is unavailable or does not launch properly | Check NeoEnabler's Pro/8 GiB capability and launch requirements; use a lower resolution if 8 GiB is unavailable |
| 40 FPS behaves more like 20 FPS | Check that the active output is 120 Hz and both other FPS unlock options are off |
| Weapon/HUD proportions are wrong | Use one integrated `… + UI Fix` resolution entry; remove duplicate old resolution or standalone LAB UI entries |
| Colors are too strong | Disable `Adaptive Colors - Mild`; it is optional and independent of the other fixes |
| Audio regresses | Disable `Audio Playback - Test`, fully restart, or install the [visual-only XML](fallback/visual-only/CUSA00203.xml) |
| Old/duplicate entries return after patch synchronization | Recheck the game list after NeoEnabler's update/merge operation. Do not enable duplicate resolution/FPS entries or combine withdrawn LAB patches with this collection |

To roll back, completely close the game, copy the chosen fallback over the **same** `/data/user/patches/xml_orbis/CUSA00203.xml` path, then relaunch. Replacing the file cannot undo instructions already patched into a running process. This workflow does not require editing your save files or replacing the game PKG.

If reporting a problem, include the title ID, game version, NeoEnabler version, selected option names, resolution/FPS mode, active output refresh rate and a short description of the scene. Do not post game packages, executables, credentials or private system logs.

### 7. Validation, files and development notes

The latest packaging check covered **2,048 legal option combinations**, XML write conflicts, preservation of the previous 12 options, and parsing/merging with NeoEnabler's native code. The revised intro candidate has **18 local machine-code scenarios** across two load bases, including the original wait function with modeled video/input/render/sleep services. The audio candidate has **418 local instruction cases**.

**These are local checks, not full-console emulation or a complete playthrough.** In particular, the old intro hang was not reproduced locally and the new intro candidate has no console success report. Frozen reports can contain `runtime_validated: false` because they describe what was known when that package was built. Later audio feedback is summarized separately in [public-status.json](validation/public-status.json).

```text
CUSA00203.xml                  Latest complete installable patch
downloads/                    Versioned ZIP
fallback/without-intro/        Previous complete visual + audio XML
fallback/visual-only/          Visual-only XML
validation/                   Patch specifications and local validation records
source/                       Selected final assembly sources for inspection
SHA256SUMS.txt                 Checksums for the published files
LICENSE / NOTICE              License text and attribution
```

The assembly sources are review material, **not a standalone end-to-end rebuild system**. The XML and patch specifications contain the actual deployed writes and relocated audio fragments. No PKG, full game executable, game assets or raw console recordings are distributed.

To check downloaded files on a system with `shasum`, run from the repository directory:

```sh
shasum -a 256 -c SHA256SUMS.txt
```

### 8. Credits

- [gasb07 / NeoEnabler](https://github.com/gasb07/NeoEnabler): upstream resolution/frame-rate foundations and the patch manager integration.
- [The Evil Within upstream discussion](https://github.com/gasb07/NeoEnabler/issues/46): community reports that informed the investigation.
- Repository maintainer: iterative console testing, feedback and project development, with AI-assisted analysis and tooling. Existing authors remain credited inside the XML.

See [LICENSE](LICENSE) and [NOTICE](NOTICE) for the retained upstream license text and attribution. This is an unofficial community patch project, not a release from the game's developer or platform holder.

---

## 中文使用说明

### 1. 兼容范围与运行条件

| 项目 | 目标版本或要求 |
| --- | --- |
| 游戏 | **《恶灵附身》PS4 版** |
| 游戏编号 | **仅 CUSA00203** |
| 游戏更新 | **01.06 / 1.06** |
| 主要测试环境 | **PS5 Pro、13.20 系统、NeoEnabler 0.7.0** |
| 补丁环境 | 已正常运行的 NeoEnabler 和兼容的 PS4 XML 补丁加载环境；本仓库不负责安装该环境 |
| 高分辨率 | 需要 PS4 Pro 模式，XML 已声明对应要求 |
| 4K 渲染 | 需要 **PS4 Pro 模式 + 8 GiB 模式** |
| 40 FPS / 120 FPS 模式 | 需要兼容显示器和实际生效的 **120 Hz 输出链路** |

本补丁地址针对所分析的 CUSA00203 1.06 程序。**把文件改名为 CUSA00375 或其他区域编号，并不能完成移植。** 其他游戏版本、系统版本、普通 PS5 和 DLC 并未得到本项目的完整验证。这里列出的是测试环境，并不表示其他环境一定不能运行。

NeoEnabler 根据选中的补丁要求，在启动时申请 Pro、8 GiB 和 120 Hz 模式。请保持管理器运行，并以其兼容说明为准：[NeoEnabler 项目](https://github.com/gasb07/NeoEnabler)、[本次核对的上游使用说明](https://github.com/gasb07/NeoEnabler/blob/4714b587107dccfee071145446fe3b749c7ef92c/README.md#game-patches)。

### 2. 应该下载哪个文件？

| 文件 | 内容与用途 |
| --- | --- |
| **[CUSA00203.xml](CUSA00203.xml)** | 最新完整 XML，共 13 个可选项目，包含修订后的实验性片头跳过 |
| **[完整压缩包](downloads/tew-cusa00203-0106-skip-intro-r02.zip)** | 同一份 XML、本地验证资料、中文说明及上一版完整 XML 回退文件 |
| [不含片头跳过版](fallback/without-intro/CUSA00203.xml) | 原有 12 项，保留已有明显改善反馈的声音补丁，没有启动跳过选项 |
| [纯画质版](fallback/visual-only/CUSA00203.xml) | 11 项画质功能，不包含声音实验和片头跳过 |

**三种 XML 选择一种安装，不要一起合并。** 安装到主机时，文件名统一为 `CUSA00203.xml`。不要同时叠加旧 LAB 实验版、旧分辨率补丁或旧声音补丁。

仓库根目录 XML 与压缩包内的主 XML 完全一致。新版原样保留此前 12 个选项的名称、设置标识和补丁字节；片头修订版使用新标识，首次需要手动勾选。

### 3. 详细安装步骤

1. **确认主机实际安装的是 CUSA00203 / 01.06。** 仅检查下载包文件名是不够的。
2. **完全关闭游戏进程。** 回到游戏标题画面或保持后台挂起，都不等于重新启动进程。
3. 下载并解压 [ZIP](downloads/tew-cusa00203-0106-skip-intro-r02.zip)，或者打开 [CUSA00203.xml](CUSA00203.xml)，使用 GitHub 的 **Raw / Download raw file** 下载原始文件。不要把 GitHub 网页另存为 XML。
4. 备份主机上原有的 XML，然后把选定的文件覆盖到：

   ```text
   /data/user/patches/xml_orbis/CUSA00203.xml
   ```

5. 使用你已经可以正常使用的 PS5 文件管理器或 FTP 工具传输。文件内容应该是 XML，包含 `<Patch>`、`<Metadata>`，而不是 HTML 网页。
6. 在 NeoEnabler 的游戏补丁列表中打开 **The Evil Within / CUSA00203**，核对下方列出的英文选项是否出现。如果列表未刷新，重新加载管理页面。启动游戏时保持 NeoEnabler 运行。
7. **分辨率最多选一项，帧率最多选一项。** 再按需要开启其他画质选项。若声音补丁已对你有效，可以继续勾选 `Audio Playback - Test`。**首次启动建议关闭 `Skip Intro Logo`。**
8. 按管理器界面保存/应用选择，再从完全关闭的状态启动游戏。以后每次更换 XML 或修改选项，都应完全退出后重新启动。

使用 4K 时，也需要正确设置主机与显示器的 4K 输出。如果 8 GiB 条件未满足、选项不可用，不要强行绕过要求。使用 40 FPS 或 120 FPS 时，建议查看显示器信息页确认游戏运行期间确实是 **120 Hz**，不能只看主机菜单里的设置。

### 4. 全部选项说明

| 补丁英文名称 | 功能 | 选择规则与验证状态 |
| --- | --- | --- |
| `1440p + UI Fix` | 2560×1440 渲染，已合并武器圆盘、左上角血条/弹药及完整弩箭 UI 修复 | 分辨率三选一，需要 Pro 模式 |
| `1800p + UI Fix` | 3200×1800 渲染，包含对应 UI 修复 | 分辨率三选一，需要 Pro 模式 |
| `4K + UI Fix` | 3840×2160 渲染，包含对应 UI 修复 | 分辨率三选一，需要 Pro + 8 GiB |
| `40 FPS (60/120 FPS Off)` | 在 120 Hz 输出下，以 40 FPS 为目标 | 与 60/120 FPS 解锁互斥，不能同时勾选 |
| `60 FPS Unlock` | 解除原来的 30 FPS 限制，允许游戏最高运行到 60 FPS | 实际帧率取决于场景与负载 |
| `120 FPS Unlock` | 允许超过 60 FPS、最高至 120 FPS，并请求 120 Hz 输出 | 是解锁上限，不保证稳定 120 FPS |
| `Motion Blur Off` | 同时关闭镜头和物体动态模糊 | 已合并为一个选项 |
| `Distance Blur Off` | 关闭造成所报告远景发糊的景深/bokeh 模糊处理 | 不需要再叠加旧的独立景深实验项 |
| `SMAA Anti-Aliasing` | 使用 SMAA；在已测试的第五章密室区域自动切回 FXAA，离开范围后恢复 SMAA | 密室修复已合并，无需再开第二个 AA 选项 |
| `Blood Flicker Fix` | 使用已确认有效的 M / 完整色彩光照方案，改善 PS5 Pro 血迹闪烁 | 已有测试场景成功反馈，不等于全章节全部材质认证 |
| `Adaptive Colors - Mild` | 对支持的主游戏调色表进行较温和的整体色彩浓度调整，并保留彩色暗部调整 | 属于可选观感调整，不是原生 HDR，也不保证完全还原 PC 色彩 |
| `Audio Playback - Test` | 将符合条件的首块流式音频数据与播放命令一起提交，保留早期有限启动保护/预取 | 已收到明显改善反馈，仍保留实验标记 |
| `Skip Intro Logo` | 仅取消启动时 Tango 标志视频的播放请求，保留原初始化和后续等待逻辑 | **r02 修订候选，尚未得到主机成功反馈** |

分辨率名称表示渲染模式。游戏自身的黑边和呈现方式仍然存在，不能据此认为所有画面都会铺满 16:9。某组分辨率或帧率选项完全不选时，本补丁包不会改动该组对应行为。

#### 40 FPS、120 Hz 与 VRR 的区别

**40 FPS 是游戏帧率目标，120 Hz 是显示刷新率。** 此模式按每三个刷新周期呈现一帧。维护者已反馈这一模式好用，但不能据此保证 4K 下所有场景都稳定 40 FPS。

该模式必须有实际 120 Hz 输出：如果实际仍是 60 Hz，同样的三周期节奏会对应约 20 FPS。感觉异常缓慢时，先核实当前输出刷新率和是否错误叠加帧率选项。

XML 会请求 120 Hz，**不会替你启用 VRR，也不保证 VRR 生效**。两者是不同设置；显示器显示 120 Hz，不代表 VRR 已启动，也不代表游戏实际达到了 120 FPS。

#### SMAA 与第五章密室

这里使用的是 **SMAA，不是 MSAA**。早期仅关闭 SMAA、却没有重新开启 FXAA 的方案，未能可靠解决密室的模糊或拉伸；当前保留的是在原有范围内完整切回 FXAA 的版本。

区域判断依据坐标，**不是通用的章节识别器**，因此其他地图的相同坐标也可能触发回退。用户已报告第五章相关问题修复成功，但这不构成所有场景转换的保证。

#### 声音补丁目前改善到什么程度？

最新声音方案已收到**明显改善**的主机反馈：跑步开始就有声音，该次游玩暂时没有发现新问题。这是积极结果，但还不能宣称全游戏的所有过场、拾取、脚步与音画同步都已彻底修好。

新增配对机制处理符合条件的**非循环流式音频首块数据**。后续数据块、纯驻留播放和 Bink 视频音频不会由这一机制直接修改。保留下来的早期启动保护与预取，覆盖的资源范围更窄。本版**不是旧的 24→47 声音源上限实验**，也没有证明修复了所谓音频内存泄漏。

正常使用不要求反复读档或采集诊断日志。如出现新的声音退步，可以只关闭 `Audio Playback - Test`，完全重启后继续使用其他画质功能。

#### 色彩与暗部

当前是 **`Adaptive Colors - Mild`**，不是旧版只针对红绿的实验，也不是简单的“全局饱和度 140%”。它只处理能够识别的主游戏 LUT，未知或 DLC 调色表可能保持原样。它不会改变 HDMI RGB 范围、输出位深、显示器 HDR，也不会把游戏的 SDR 输出变成原生 HDR。

深色血池和材质过黑、已经丢失的暗部细节以及全部色彩断层，都不保证能靠它解决。如果观感过艳或不适合自己的显示器，可单独关闭此项，不影响血迹闪烁和清晰度修复。

### 5. 如何选择组合

升级时优先保留自己已经满意的分辨率与帧率组合，原有选项没有改动。首次使用则根据显示器和实际性能选择一个分辨率、一个帧率模式，再按偏好开启独立画质选项。

想使用 40 FPS，就勾选 `40 FPS (60/120 FPS Off)` 和所需分辨率，并确认 120 Hz 输出。**4K＋40 FPS 是可以选择的组合，不是保证稳帧的预设。** 如果复杂场景无法达到目标，降低渲染分辨率可能有帮助，但游戏也存在降低分辨率无法解决的瓶颈。

旧的“所有特效拉满”实验没有收入本包，因为测试中曾造成明显性能下降、约 20 FPS。PS5 Pro 的 GPU 性能并不意味着这个实验预设没有代价。

### 6. 常见问题与回退

| 问题 | 处理办法 |
| --- | --- |
| 开启旧片头补丁后卡在启动封面 | 关闭 `Skip Intro Videos`，完全退出并换掉旧 XML。该方案已撤回；可直接使用[不含片头跳过版](fallback/without-intro/CUSA00203.xml) |
| 新 `Skip Intro Logo` 仍造成启动问题 | 关闭该项并完全退出重启。新版尚未得到主机成功反馈；其他功能不依赖它 |
| 看不到新选项 | 核对 CUSA00203 / 01.06、安装路径和实际文件内容，确认没有误下载 GitHub HTML 网页；刷新补丁列表 |
| 4K 不可用或启动异常 | 检查 Pro / 8 GiB 支持与启动要求；8 GiB 不可用时选择较低分辨率 |
| 40 FPS 像只有 20 FPS | 确认实际输出为 120 Hz，且没有同时开启其他帧率选项 |
| 武器轮盘或 HUD 比例不对 | 只选一个包含 `+ UI Fix` 的分辨率，避免叠加旧分辨率或独立 LAB UI 补丁 |
| 色彩过艳 | 单独关闭 `Adaptive Colors - Mild` |
| 声音出现退步 | 关闭 `Audio Playback - Test` 后完全重启，或换成[纯画质 XML](fallback/visual-only/CUSA00203.xml) |
| 更新同步后又出现旧选项或重复项 | 检查 NeoEnabler 合并后的列表，不要启用重复分辨率/帧率项或已撤回的 LAB 实验 |

回退时，完全关闭游戏，用选定的回退文件覆盖**同一个** `/data/user/patches/xml_orbis/CUSA00203.xml` 路径，再重新启动。替换文件无法撤销仍在运行进程里已写入的指令。这一流程不需要修改存档或重新安装游戏 PKG。

反馈问题时，提供游戏编号、更新版本、NeoEnabler 版本、勾选的完整名称、分辨率/帧率、实际输出刷新率及简短场景描述即可。请不要上传游戏安装包、完整程序、凭据或私人系统日志。

### 7. 验证资料与文件结构

最新打包检查覆盖 **2,048 种合法选项组合**、XML 写入冲突、原有 12 项一致性，以及 NeoEnabler 原生解析/合并。新版片头候选执行了 **18 个本地机器码用例**，包含两种加载基址，以及使用视频/输入/渲染/休眠模型的原版等待函数。声音候选有 **418 个本地指令用例**。

**这些检查不等于完整主机模拟或全流程通关验证。** 旧片头卡死没有在本地复现，新版片头也尚无主机成功反馈。冻结报告中的 `runtime_validated: false` 描述的是当时构建阶段已知的信息；后续声音改善反馈另行概括在 [public-status.json](validation/public-status.json) 中。

- 根目录 `CUSA00203.xml`：最新可安装补丁。
- `downloads/`：带版本号的完整压缩包。
- `fallback/without-intro/`：保留声音改善方案、移除片头跳过的回退文件。
- `fallback/visual-only/`：不含声音和片头实验的纯画质文件。
- `validation/`：补丁规格和本地验证记录。
- `source/`：用于审阅的最终汇编源码片段，并非完整一键构建系统。
- `SHA256SUMS.txt`：发布文件校验值。
- `LICENSE`、`NOTICE`：许可证文本与来源说明。

实际部署的写入和声音重定位片段以 XML 与补丁规格为准。本仓库不提供 PKG、完整游戏程序、游戏素材或原始主机录像。

在提供 `shasum` 的系统中，可进入仓库目录执行校验：

```sh
shasum -a 256 -c SHA256SUMS.txt
```

### 8. 致谢

- [gasb07 / NeoEnabler](https://github.com/gasb07/NeoEnabler)：上游分辨率、帧率基础及补丁管理器集成。
- [《恶灵附身》上游讨论](https://github.com/gasb07/NeoEnabler/issues/46)：为调查提供方向的社区反馈。
- 仓库维护者：持续实机测试、反馈和项目开发，配合 AI 辅助分析及工具。XML 内保留已有作者署名。

许可证和来源说明见 [LICENSE](LICENSE) 与 [NOTICE](NOTICE)。这是非官方社区补丁项目，不是游戏开发商或平台方发布的官方更新。
