# Liquid Glass for Android (native, no libraries)

A native Android recreation of Apple's iOS 26 **Liquid Glass** widgets. Pure framework `View`s +
AGSL (`RuntimeShader`) — no AndroidX, no Compose. Requires **Android 13 (API 33)+**.

## How the glass is made (`core/`)
| File | Role |
|---|---|
| `LiquidGlassShader.kt` | AGSL material: SDF rounded-rect, lens **refraction** at the rim, **chromatic dispersion**, interior magnification, saturation + tint, **specular rim** lit from top-left, inner glow, interactive **touch light** |
| `GlassPainter.kt` | records the backdrop into a `RenderNode`, applies `blur → shader` `RenderEffect`, draws the soft outside-only shadow |
| `GlassView.kt` / `BackdropLayout.kt` | base widget + live backdrop invalidation (scroll, animation) |
| `Spring.kt` | SwiftUI-style `response / dampingFraction` springs with velocity carry-over |
| `Glyphs.kt` | SF-Symbol-like vector glyphs (outline + `.fill`) |
| `GlassStyle.kt` | material presets (regular / lens / track / prominent, light + dark) |

## Widgets (`widgets/`, one file each)
`LiquidTabBar` · `LiquidSearchBubble` · `LiquidBottomBar` (bar + bubble + minimise-on-scroll) ·
`LiquidNavigationBar` (floating glass buttons, large→inline title) · `LiquidScrollEdge` (progressive blur) ·
`LiquidGlassButton` (regular / prominent / grouped) · `LiquidSegmentedControl` · `LiquidSwitch` · `LiquidSlider`

## Build
```
export ANDROID_HOME=/path/to/sdk
./gradlew assembleRelease     # app/build/outputs/apk/release/app-release.apk
```
Prebuilt: `dist/LiquidGlass-release.apk`.

## Honest limits
* Fonts: SF Pro is not redistributable, Roboto is used.
* Glass inside scrolling content refracts the wallpaper layer only, not sibling cards.
* Pixel-exact parity with Apple's private renderer is not possible; this follows its documented look and behaviour.
