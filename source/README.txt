Version-2.1 source excerpts / 2.1 补丁汇编

Current: audio-fix-and-improve.S includes the expanded cutscene startup matcher.
color-lighting.S and softer-bloom.S form the combined color/light option;
native scene contrast is preserved. ui-1620p.S is the new resolution UI helper.
blood-flicker-extended.S and smaa-fxaa-fallback.S retain their 2.0 logic.

adaptive-colors-mild.S and audio-playback-r01.S are historical reference files.
Historical validation folders describe their own builds. Current source identities
and payload checks are in validation/version-2.1/. XML contains the final addresses
and relocated bytes. These excerpts are not a standalone build system.

当前源码对应过场声音扩展、综合色彩/泛光、1620p UI；血液与 SMAA 逻辑沿用 2.0。
旧色彩及 audio-playback-r01.S 仅为历史参考。以 version-2.1 校验记录和 XML
中的最终地址及字节为准；这些汇编片段不是一键构建工具。
