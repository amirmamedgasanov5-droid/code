package com.liquidglass.demo

import android.content.Context
import android.graphics.Canvas
import android.graphics.LinearGradient
import android.graphics.Paint
import android.graphics.RadialGradient
import android.graphics.Shader
import android.view.View

/** Colourful iOS-style wallpaper (gradient + large soft blobs) that the glass refracts. */
class WallpaperView(context: Context) : View(context) {
    var dark: Boolean = false
        set(v) { field = v; invalidate() }

    private val paint = Paint(Paint.ANTI_ALIAS_FLAG)

    private class Blob(val x: Float, val y: Float, val r: Float, val light: Int, val dark: Int)

    private val blobs = listOf(
        Blob(0.15f, 0.12f, 0.55f, 0xFF6FA2FF.toInt(), 0xFF2D5BFF.toInt()),
        Blob(0.90f, 0.28f, 0.50f, 0xFFFF8FC0.toInt(), 0xFFB03BFF.toInt()),
        Blob(0.20f, 0.55f, 0.50f, 0xFFFFD36B.toInt(), 0xFFFF4D79.toInt()),
        Blob(0.85f, 0.72f, 0.55f, 0xFF86EBC8.toInt(), 0xFF00A8E8.toInt()),
        Blob(0.35f, 0.95f, 0.55f, 0xFFB79CFF.toInt(), 0xFF6A3BFF.toInt()),
    )

    override fun onDraw(canvas: Canvas) {
        val w = width.toFloat(); val h = height.toFloat()
        paint.shader = LinearGradient(
            0f, 0f, w, h,
            if (dark) intArrayOf(0xFF080B24.toInt(), 0xFF1A0A30.toInt()) else intArrayOf(0xFFC8DEFF.toInt(), 0xFFFFDDEE.toInt()),
            null, Shader.TileMode.CLAMP,
        )
        canvas.drawRect(0f, 0f, w, h, paint)
        val s = maxOf(w, h)
        for (b in blobs) {
            val c = if (dark) b.dark else b.light
            paint.shader = RadialGradient(
                b.x * w, b.y * h, b.r * s * 0.6f,
                intArrayOf(c, (c and 0x00FFFFFF) or (0x00 shl 24)), floatArrayOf(0f, 1f), Shader.TileMode.CLAMP,
            )
            canvas.drawCircle(b.x * w, b.y * h, b.r * s * 0.6f, paint)
        }
        paint.shader = null
    }
}
