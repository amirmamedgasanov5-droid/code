package com.liquidglass.core

import android.graphics.Color

/** All tunables of one glass material. Sizes are in dp, the painter converts them. */
data class GlassStyle(
    /** Gaussian sigma of the backdrop blur. */
    val blurDp: Float,
    /** Width of the refractive band along the edge. */
    val bevelDp: Float,
    /** Maximum sampling displacement at the very edge. */
    val refractDp: Float,
    /** Chromatic dispersion (0 = none). */
    val dispersion: Float,
    val saturation: Float,
    /** ARGB overlay colour of the material. */
    val tint: Int,
    /** Strength of the specular rim / inner glow. */
    val rim: Float,
    val rimWidthDp: Float,
    val shadowAlpha: Float,
    val shadowBlurDp: Float,
    val shadowOffsetDp: Float,
    val dark: Boolean,
) {
    companion object {
        /** "Regular" glass used by bars (tab bar, navigation bar buttons). */
        fun regular(dark: Boolean) = GlassStyle(
            blurDp = 5f, bevelDp = 22f, refractDp = 15f, dispersion = 0.05f,
            saturation = 1.75f,
            tint = if (dark) Color.argb(74, 30, 30, 36) else Color.argb(66, 255, 255, 255),
            rim = 1f, rimWidthDp = 1.35f,
            shadowAlpha = if (dark) 0.40f else 0.16f, shadowBlurDp = 22f, shadowOffsetDp = 8f,
            dark = dark,
        )

        /** The moving selection "lens" inside bars / segmented controls / knobs. */
        fun lens(dark: Boolean) = GlassStyle(
            blurDp = 1.6f, bevelDp = 20f, refractDp = 13f, dispersion = 0.07f,
            saturation = 1.35f,
            tint = if (dark) Color.argb(40, 255, 255, 255) else Color.argb(34, 232, 234, 246),
            rim = 1.15f, rimWidthDp = 1.4f,
            shadowAlpha = if (dark) 0.34f else 0.14f, shadowBlurDp = 14f, shadowOffsetDp = 5f,
            dark = dark,
        )

        /** Recessed track of segmented controls and sliders. */
        fun track(dark: Boolean) = GlassStyle(
            blurDp = 7f, bevelDp = 10f, refractDp = 4f, dispersion = 0.02f,
            saturation = 1.5f,
            tint = if (dark) Color.argb(80, 120, 120, 128) else Color.argb(46, 120, 120, 128),
            rim = 0.55f, rimWidthDp = 1.1f,
            shadowAlpha = 0f, shadowBlurDp = 1f, shadowOffsetDp = 0f,
            dark = dark,
        )

        /** Tinted ("prominent") glass for primary buttons. */
        fun prominent(accent: Int, dark: Boolean) = GlassStyle(
            blurDp = 6f, bevelDp = 18f, refractDp = 11f, dispersion = 0.05f,
            saturation = 1.6f,
            tint = Color.argb(205, Color.red(accent), Color.green(accent), Color.blue(accent)),
            rim = 1.1f, rimWidthDp = 1.3f,
            shadowAlpha = if (dark) 0.40f else 0.20f, shadowBlurDp = 18f, shadowOffsetDp = 6f,
            dark = dark,
        )
    }
}
