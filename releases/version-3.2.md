# version-3.2

**The Evil Within 1.06 · CUSA00203 / CUSA01190 · 17 options**

## English

- **1800p - Late FXAA Sampling (Test)** is a separate, default-off option. Enable it with `1800p + UI Fix` and `SMAA + Native FXAA`. It uses center sampling in the late FXAA pass only when SMAA is active. The Chapter 5 puzzle area keeps native FXAA. `SMAA + Native FXAA` remains the standard anti-aliasing option.
- **Haystack Fire Performance 0.7** reduces ignition smoke from 12 to 6, sparks from 100 to 40, ground fire from 150 to 75, and secondary flare particles from 200 to 50. Both flares are smaller. Burnout smoke drops from 10 to 4 and sparks from 125 to 50. The core flame, firelight illumination, and existing shadow optimization are retained.

Fully close the game, replace the matching XML in `/data/user/patches/xml_orbis/`, refresh NeoEnabler, and relaunch. Choose at most one resolution and one frame-rate option. Each ZIP includes the matching 3.0 Final XML in `rollback/`.

Both regions passed offline checks. PS5 image and performance testing for the late FXAA and haystack changes is pending. CUSA01190 haystack tuning requires a match to the verified CUSA00203 asset fingerprint. [Installation and full option guide][guide-en]

## 简体中文

- **1800p - Late FXAA Sampling (Test)** 是独立试验项，默认关闭。需同时启用 `1800p + UI Fix` 和 `SMAA + Native FXAA`。仅在 SMAA 生效时让后段 FXAA 使用中心采样，第五章密室区沿用原生 FXAA。正式抗锯齿选项仍是 `SMAA + Native FXAA`。
- **草垛优化 0.7** 将点火烟雾从 12 降到 6、火星从 100 降到 40、贴地火从 150 降到 75、副光晕粒子从 200 降到 50。主副光晕均缩小，燃尽烟雾从 10 降到 4、余火星从 125 降到 50。保留主火焰、火光照明和原有投影优化。

完全退出游戏，将对应地区的 XML 覆盖到 `/data/user/patches/xml_orbis/`，刷新 NeoEnabler 后重启。分辨率和帧率各最多选一项。每区 ZIP 的 `rollback/` 目录附有对应的 3.0 Final XML。

双区通过离线验证。后段 FXAA 和草垛调整的画面与帧率待 PS5 实测。港版草垛资源匹配美版已核对的指纹时才会应用调整。 [安装与完整选项说明][guide-zh]

[guide-en]: https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/blob/version-3.2/README.md#english
[guide-zh]: https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/blob/version-3.2/README.md#简体中文
