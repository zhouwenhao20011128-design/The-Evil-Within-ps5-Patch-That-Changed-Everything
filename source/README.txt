Source excerpts for review / 用于审阅的补丁汇编

Current version-2.0 files:
- audio-fix-and-improve.S: generated integrated audio source. The separate native
  24-to-47 selection-limit write is recorded in validation/audio-improve-r01/spec.json.
- blood-flicker-extended.S: six-fingerprint dispatcher; the appended table and emitted
  bytes are recorded in validation/blood-streak-r01/spec.json.
- adaptive-colors-mild.S and smaa-fxaa-fallback.S: unchanged accepted visual logic.
- audio-playback-r01.S: historical candidate, not the current audio payload.

These are review excerpts, not a standalone end-to-end rebuild system. Actual addresses,
relocated fragments, data tables and writes are documented in XML and validation specs.
Do not assemble one file and inject it blindly. Historical reports describe their old builds.

2.0 当前音频源码为 audio-fix-and-improve.S，血液为 blood-flicker-extended.S。
47 上限的原生代码修改、指纹表与最终重定位以对应 validation 规格/XML 为准。
色彩、SMAA 源码保留；audio-playback-r01.S 仅为历史参考。这不是完整一键构建系统，
不能直接单独组装后注入。历史验证目录只描述对应旧版。
