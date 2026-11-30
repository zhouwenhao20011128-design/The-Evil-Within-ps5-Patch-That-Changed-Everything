# version-2.5

**The Evil Within 1.06 · CUSA00203 / CUSA01190 · 14 patch options**

## English

- **Color & Lighting 1.10** combines color grading, softer highlights and bloom, gentler light shafts and fog, and local light adjustments in one option. The oil lamp's emissive texture is reduced to about 62.5% and its local glow to about 60%. Six candle emission textures and six selected bulb and corridor light effects are reduced to about 75%. These lamp-specific changes leave the surrounding point-light intensity in place.
- **SMAA + Native FXAA** replaces the old SMAA-only option. The combination passed repeat tests at the Chapter 8 Ruvik recorder and along the Chapter 1 rain route on CUSA00203. The Chapter 5 FXAA fallback is retained.
- **Distance Blur Off - Late Composite** removes distance blur during final composition while the game still prepares the textures it needs.
- **Audio FIX and improve** supports up to 47 selected sounds and keeps the existing sound startup protection. It also corrects the conflicting surface type on the half-soak blood material so matching copies use the native blood-pool footstep path.
- **Screen Grain Off** has been removed. Resolution and HUD fixes, frame-rate options, motion blur removal, the extended blood flicker fix, and intro skip remain available.

Download the XML for your game ID. Fully close the game, replace the matching XML in `/data/user/patches/xml_orbis/`, refresh NeoEnabler, and relaunch. Choose at most one resolution and one frame-rate option. If the old SMAA option reappears after syncing, leave it off.

The two regional packages passed offline validation. The trial lamp tuning and the Chapter 3 blood-pool footsteps still need gameplay confirmation. [Installation and options guide](https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/blob/version-2.5/README.md#english)

## 简体中文

- **Color & Lighting 1.10** 将色彩、高光、泛光、光束、受光雾气和局部灯光柔化合为一项。油灯自发光调至约 62.5%，近处光晕调至约 60%。六款蜡烛发光贴图和六套电灯泡、走廊灯的选定光效调至约 75%。这些灯具专用调整保留了照亮周围的点光源强度。
- **SMAA + Native FXAA** 替代旧的单独 SMAA。该组合在 CUSA00203 上通过了第八章鲁维克录音机和第一章雨天路线复测，保留第五章的 FXAA 回退。
- **Distance Blur Off - Late Composite** 在最终合成时去除远景模糊，保留游戏原有的纹理准备流程。
- **Audio FIX and improve** 将声音筛选上限设为 47，保留已有的声音启动保护。同时修正特定半浸血迹的冲突材质类型，让内容相同的血迹走原生血泊脚步声路径。
- 移除 **Screen Grain Off**。保留分辨率与界面适配、帧率、动态模糊关闭、扩展血迹闪烁修正和跳过片头。

完全退出游戏，将对应编号的 XML 覆盖到 `/data/user/patches/xml_orbis/`，刷新 NeoEnabler 后重启。分辨率和帧率各最多勾选一项。若同步后旧的单独 SMAA 再次出现，请保持关闭。

两个区域包均已通过离线检查。灯具试调效果和第三章血泊脚步声仍待实机确认。 [安装与选项说明](https://github.com/zhouwenhao20011128-design/The-Evil-Within-ps5-Patch-That-Changed-Everything/blob/version-2.5/README.md#简体中文)
