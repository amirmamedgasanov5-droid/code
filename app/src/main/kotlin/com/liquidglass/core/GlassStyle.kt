package com.liquidglass.core

import android.graphics.Color

/** Tunables of one glass material. Sizes in dp. See [LiquidGlassShader] for the physical meaning. */
data class GlassStyle(
    val blurDp: Float,
    /** Width of the curved bevel (the refractive rim). */
    val bevelDp: Float,
    /** Maximum sampling displacement at the rim produced by the refraction. */
    val amountDp: Float,
    /** Chromatic aberration (0 = none). */
    val chroma: Float,
    val saturation: Float,
    val tint: Int,
    val specular: Float,
    val shininess: Float,
    val fresnel: Float,
    val innerShadow: Float,
    val rimWidthDp: Float,
    val shadowAlpha: Float,
    val shadowBlurDp: Float,
    val shadowOffsetDp: Float,
    val dark: Boolean,
) {
    companion object {
        /** Regular glass of bars and buttons. */
        fun regular(dark: Boolean) = GlassStyle(
            blurDp = 5f, bevelDp = 20f, amountDp = 16f, chroma = 0f, saturation = 1.5f,
            tint = if (dark) Color.argb(80, 28, 28, 34) else Color.argb(54, 255, 255, 255),
            specular = 0.9f, shininess = 20f, fresnel = 0.5f, innerShadow = 0.6f, rimWidthDp = 5f,
            shadowAlpha = if (dark) 0.40f else 0.15f, shadowBlurDp = 22f, shadowOffsetDp = 8f, dark = dark,
        )

        /** Moving thumb / selection lens: clear glass, strong refraction + aberration when active. */
        fun lens(dark: Boolean) = GlassStyle(
            blurDp = 0f, bevelDp = 22f, amountDp = 18f, chroma = 0.25f, saturation = 1.2f,
            tint = if (dark) Color.argb(26, 255, 255, 255) else Color.argb(18, 255, 255, 255),
            specular = 1f, shininess = 20f, fresnel = 0.6f, innerShadow = 1f, rimWidthDp = 5f,
            shadowAlpha = if (dark) 0.34f else 0.16f, shadowBlurDp = 14f, shadowOffsetDp = 5f, dark = dark,
        )

        /** Recessed track of segmented controls. */
        fun track(dark: Boolean) = GlassStyle(
            blurDp = 4f, bevelDp = 10f, amountDp = 5f, chroma = 0f, saturation = 1.4f,
            tint = if (dark) Color.argb(84, 120, 120, 128) else Color.argb(44, 120, 120, 128),
            specular = 0.5f, shininess = 18f, fresnel = 0.35f, innerShadow = 0.5f, rimWidthDp = 4f,
            shadowAlpha = 0f, shadowBlurDp = 1f, shadowOffsetDp = 0f, dark = dark,
        )

        /** Tinted ("prominent") glass. */
        fun prominent(accent: Int, dark: Boolean) = GlassStyle(
            blurDp = 4f, bevelDp = 16f, amountDp = 11f, chroma = 0f, saturation = 1.5f,
            tint = Color.argb(214, Color.red(accent), Color.green(accent), Color.blue(accent)),
            specular = 1f, shininess = 20f, fresnel = 0.5f, innerShadow = 0.6f, rimWidthDp = 4.5f,
            shadowAlpha = if (dark) 0.40f else 0.22f, shadowBlurDp = 18f, shadowOffsetDp = 6f, dark = dark,
        )
    }
}
