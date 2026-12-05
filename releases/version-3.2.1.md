# version-3.2.1

**The Evil Within 1.06 · CUSA00203 / CUSA01190 · 16 options**

## English

- **SMAA + Native FXAA** now applies the late FXAA adjustment through the existing checkbox. At `1800p + UI Fix` (3200×1280 scene), late FXAA uses center sampling only while SMAA is active. Other profiles and the Chapter 5 puzzle-area fallback use standard native FXAA sampling. This release retires the separate `1800p - Late FXAA Sampling (Test)` option.
- **Haystack Fire Performance 0.7** uses the 3.2 tuning. Ignition smoke drops from 12 to 6, sparks from 100 to 40, ground fire from 150 to 75, and secondary flare particles from 200 to 50. Both flares are smaller. Burnout smoke drops from 10 to 4 and sparks from 125 to 50. The core flame, firelight illumination, and shadow optimization are retained.

Fully close the game, replace the matching XML in `/data/user/patches/xml_orbis/`, keep `!_settings.xml`, refresh NeoEnabler, and relaunch. An additive import from 3.2 keeps the retired trial option. Each ZIP includes the matching 3.2 XML in `rollback/`.

Both regions passed offline checks. PS5 image and performance testing of the 1800p sampling and haystack tuning is pending. CUSA01190 haystack tuning requires a match to the verified CUSA00203 asset fingerprint. [Installation and full option guide][guide-en]

## 简体中文

- **SMAA + Native FXAA** 现已合并后段 FXAA 调整，勾选原有选项即可。在 `1800p + UI Fix`（主场景 3200×1280）下，仅当 SMAA 生效时，后段 FXAA 使用中心采样。其他分辨率档和第五章密室回退路径均沿用原生 FXAA 采样。本版移除了独立的 `1800p - Late FXAA Sampling (Test)` 选项。
- **草垛优化 0.7** 沿用 3.2 的设置。点火烟雾从 12 降到 6、火星从 100 降到 40、贴地火从 150 降到 75、副光晕粒子从 200 降到 50。主副光晕均缩小，燃尽烟雾从 10 降到 4、余火星从 125 降到 50。保留主火焰、火光照明和投影优化。

完全退出游戏，将对应地区的 XML 覆盖到 `/data/user/patches/xml_orbis/`，保留 `!_settings.xml`，刷新 NeoEnabler 后重启。从 3.2 合并导入会保留已移除的试验项。每区 ZIP 的 `rollback/` 目录附有对应的 3.2 XML。

双区通过离线验证。1800p 采样和草垛调整的画面与帧率待 PS5 实测。港版草垛资源匹配美版已核对的指纹时才会应用调整。 [安装与完整选项说明][guide-zh]

[guide-en]: https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/blob/version-3.2.1/README.md#english
[guide-zh]: https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/blob/version-3.2.1/README.md#简体中文
