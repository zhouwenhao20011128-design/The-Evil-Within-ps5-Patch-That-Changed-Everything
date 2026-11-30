Version-2.2 source excerpts / 2.2 补丁汇编

Current: audio-fix-and-improve.S includes the expanded cutscene startup matcher.
color-lighting.S and softer-bloom.S implement the stronger highlight and bloom
reduction in Color & Lighting. ui-1620p.S is the resolution UI helper.
screen-grain-off.S clears the scoped grain and lens-dirt color contributions.
blood-flicker-extended.S and smaa-fxaa-fallback.S retain their 2.0 logic.

adaptive-colors-mild.S and audio-playback-r01.S are historical reference files.
Historical validation folders describe their own builds. Current visual changes
and payload checks are in validation/version-2.2/. XML contains the final addresses
and relocated bytes. These excerpts are not a standalone build system.

2.2 更新高光强度，并增加屏幕颗粒和镜头污渍关闭选项。此处也保留了过场声音、1620p UI、血液与 SMAA 的汇编。
旧色彩及 audio-playback-r01.S 仅为历史参考。以 version-2.2 校验记录和 XML
中的最终地址及字节为准；这些汇编片段不是一键构建工具。
