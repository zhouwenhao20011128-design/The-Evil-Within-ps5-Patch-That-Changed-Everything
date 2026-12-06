Patch source excerpts / 补丁源码节选

version-3.5/ contains the all-resolution late FXAA adjustment, screen-dirt
and menu-mask helpers, and title grain adjustment. The native SSAO flag
write is documented in validation/version-3.5/distribution.json and carried
by the regional XMLs.

version-3.2/ contains the haystack 0.7 matcher and loader hooks, plus the
late FXAA adjustment. Its build uses TEW_FXAA_1800P_ONLY. The regional XMLs
contain the linked patch addresses.

version-3.0-final/ contains the FSR 1 runtime excerpts, the haystack matcher
and loader hooks, and the local footstep and flame hooks. The FSR 1 vendor
headers and their license are in version-3.0-final/fsr1/vendor/. These are
source excerpts. The regional XMLs contain the linked patch addresses.

Version-2.5 excerpts

tew_lantern_lighting_r01.S and tew_fixture_lighting.S/.c tune the oil lamp,
candle emission, and selected bulb and corridor glow. The generated header
lists the matching fingerprints and replacement values. tew_soft_light_haze.S
contains the light haze changes grouped into Color & Lighting.
tew_bloodpool_surface.S corrects the half-soak blood surface for Audio FIX.
screen-grain-off.S, adaptive-colors-mild.S and audio-playback-r01.S are historical.
The XML contains the final addresses and bytes. These files are source excerpts.
