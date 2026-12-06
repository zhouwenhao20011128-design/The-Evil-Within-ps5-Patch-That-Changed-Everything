# version-3.5

**The Evil Within 1.06 · CUSA00203 / CUSA01190 · 16 options**

## English

- **Distance Blur & Screen Dirt Off** reduces distant depth-of-field blur, matched screen dirt and title grain. It smooths the ragged ink edges in matched title, model viewer and pause-menu textures. Enable it to turn off SSAO in gameplay and menu backgrounds. This removed the reported outline speckling in the tested PS5 scene. Contact shadows and menu tones can look different.
- **SMAA + Native FXAA** uses center-only sampling in the late FXAA pass across the resolution presets while SMAA is active. The Chapter 5 puzzle area keeps its native FXAA fallback.
- **Color & Lighting** uses stock point-light levels, volumetric lighting and global bloom. It softens the oil-lamp wick, selected flames and the riverside bulb's glare.
- The option guide lists each preset's internal scene and output dimensions, the requirements for each mode, the 36-emitter audio limit and the current haystack tuning.

Fully close the game, replace the matching XML in `/data/user/patches/xml_orbis/`, keep `!_settings.xml`, refresh NeoEnabler, and relaunch. From 3.2.1, reselect **Distance Blur & Screen Dirt Off**. Each ZIP includes the matching public 3.2.1 XML in `rollback/`. [Installation and option guide][guide-en]

Both regional XMLs passed offline validation. Asset-specific changes in CUSA01190 apply when the corresponding resource matches the verified fingerprint.

## 简体中文

- **Distance Blur & Screen Dirt Off** 减轻远景景深模糊、已覆盖的屏幕油污和标题颗粒，平滑匹配的标题、模型鉴赏和暂停菜单墨迹边沿。启用后，游玩和菜单背景均关闭 SSAO。PS5 受测场景中紧贴物体轮廓的颗粒由此消失，接触阴影和菜单明暗可能随之变化。
- **SMAA + Native FXAA** 在 SMAA 生效时，让各分辨率档的后段 FXAA 使用中心采样。第五章谜题区沿用原生 FXAA 回退。
- **Color & Lighting** 采用原版点光强度、体积光和全局泛光，同时柔化油灯灯芯、选定火焰和河边小灯泡的眩光。
- 选项指南列出了每档的内部渲染与输出尺寸、模式要求、36 个活跃发声体筛选上限，以及当前草垛参数。

彻底退出游戏，将对应地区的 XML 覆盖到 `/data/user/patches/xml_orbis/`，保留 `!_settings.xml`，刷新 NeoEnabler 后重启。从 3.2.1 升级时，重新勾选 **Distance Blur & Screen Dirt Off**。每区 ZIP 的 `rollback/` 目录附有对应的公开版 3.2.1 XML。 [安装与完整选项说明][guide-zh]

双区 XML 通过离线验证。港版资源匹配已核对的指纹时，才会应用相应的资源改动。

[guide-en]: https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/blob/version-3.5/README.md#english
[guide-zh]: https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/blob/version-3.5/README.md#简体中文
