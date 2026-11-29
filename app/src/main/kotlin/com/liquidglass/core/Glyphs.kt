package com.liquidglass.core

import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.Path
import android.graphics.RectF
import kotlin.math.PI
import kotlin.math.cos
import kotlin.math.sin
import kotlin.math.tanh

/** SF-Symbols-style glyphs drawn on a 24x24 grid; `filled` gives the ".fill" variant used by selected tabs. */
enum class Glyph { HOME, SEARCH, HEART, USER, GRID, GEAR, STAR, CHEVRON_LEFT, ELLIPSIS, PLUS }

object Glyphs {
    private val paint = Paint(Paint.ANTI_ALIAS_FLAG)
    private val cache = HashMap<Glyph, Path>()

    private fun path(g: Glyph): Path = cache.getOrPut(g) {
        val p = Path()
        when (g) {
            Glyph.HOME -> {
                p.moveTo(12f, 3.1f); p.lineTo(21.4f, 11.2f); p.lineTo(19.5f, 11.2f)
                p.lineTo(19.5f, 19.4f); p.quadTo(19.5f, 21f, 17.9f, 21f); p.lineTo(14.6f, 21f)
                p.lineTo(14.6f, 15.2f); p.lineTo(9.4f, 15.2f); p.lineTo(9.4f, 21f); p.lineTo(6.1f, 21f)
                p.quadTo(4.5f, 21f, 4.5f, 19.4f); p.lineTo(4.5f, 11.2f); p.lineTo(2.6f, 11.2f); p.close()
            }
            Glyph.SEARCH -> {
                p.addCircle(10.4f, 10.4f, 6.6f, Path.Direction.CW)
                p.moveTo(15.4f, 15.4f); p.lineTo(20.6f, 20.6f)
            }
            Glyph.HEART -> {
                p.moveTo(12f, 20.6f)
                p.cubicTo(5f, 15.6f, 2.5f, 12.1f, 2.5f, 8.6f)
                p.cubicTo(2.5f, 5.8f, 4.6f, 3.8f, 7.2f, 3.8f)
                p.cubicTo(9.2f, 3.8f, 11f, 4.9f, 12f, 6.7f)
                p.cubicTo(13f, 4.9f, 14.8f, 3.8f, 16.8f, 3.8f)
                p.cubicTo(19.4f, 3.8f, 21.5f, 5.8f, 21.5f, 8.6f)
                p.cubicTo(21.5f, 12.1f, 19f, 15.6f, 12f, 20.6f); p.close()
            }
            Glyph.USER -> {
                p.addCircle(12f, 7.6f, 4f, Path.Direction.CW)
                p.moveTo(4.5f, 19.4f); p.cubicTo(4.5f, 16f, 7.6f, 14.1f, 12f, 14.1f)
                p.cubicTo(16.4f, 14.1f, 19.5f, 16f, 19.5f, 19.4f)
                p.cubicTo(19.5f, 20.3f, 18.9f, 21f, 18f, 21f); p.lineTo(6f, 21f)
                p.cubicTo(5.1f, 21f, 4.5f, 20.3f, 4.5f, 19.4f); p.close()
            }
            Glyph.GRID -> {
                val r = RectF()
                for (ix in 0..1) for (iy in 0..1) {
                    val l = 3.4f + ix * 9.1f; val t = 3.4f + iy * 9.1f
                    r.set(l, t, l + 7.7f, t + 7.7f); p.addRoundRect(r, 2.3f, 2.3f, Path.Direction.CW)
                }
            }
            Glyph.GEAR -> {
                p.fillType = Path.FillType.EVEN_ODD
                val n = 360
                for (i in 0..n) {
                    val a = (i / n.toFloat()) * 2f * PI.toFloat()
                    val sq = (tanh(3.2 * sin(8.0 * a)) / tanh(3.2)).toFloat()
                    val rr = 8.3f + 1.45f * sq
                    val x = 12f + rr * cos(a); val y = 12f + rr * sin(a)
                    if (i == 0) p.moveTo(x, y) else p.lineTo(x, y)
                }
                p.close()
                p.addCircle(12f, 12f, 3.3f, Path.Direction.CW)
            }
            Glyph.STAR -> {
                val pts = 10
                for (i in 0 until pts) {
                    val a = (-90.0 + i * 36.0) * PI / 180.0
                    val rr = if (i % 2 == 0) 9.9f else 4.4f
                    val x = 12f + rr * cos(a).toFloat(); val y = 12.7f + rr * sin(a).toFloat()
                    if (i == 0) p.moveTo(x, y) else p.lineTo(x, y)
                }
                p.close()
            }
            Glyph.CHEVRON_LEFT -> { p.moveTo(15f, 5f); p.lineTo(8f, 12f); p.lineTo(15f, 19f) }
            Glyph.ELLIPSIS -> {
                p.addCircle(5.2f, 12f, 1.9f, Path.Direction.CW)
                p.addCircle(12f, 12f, 1.9f, Path.Direction.CW)
                p.addCircle(18.8f, 12f, 1.9f, Path.Direction.CW)
            }
            Glyph.PLUS -> { p.moveTo(12f, 4.5f); p.lineTo(12f, 19.5f); p.moveTo(4.5f, 12f); p.lineTo(19.5f, 12f) }
        }
        p
    }

    private fun isStrokeOnly(g: Glyph) = g == Glyph.SEARCH || g == Glyph.CHEVRON_LEFT || g == Glyph.PLUS

    /** Draws [g] centred at (cx, cy) with the given side length in px. */
    fun draw(
        c: Canvas, g: Glyph, cx: Float, cy: Float, size: Float, color: Int,
        filled: Boolean = false, weight: Float = 1f,
    ) {
        val s = size / 24f
        c.save()
        c.translate(cx - size / 2f, cy - size / 2f)
        c.scale(s, s)
        paint.color = color
        paint.strokeCap = Paint.Cap.ROUND
        paint.strokeJoin = Paint.Join.ROUND
        val solidOnly = g == Glyph.ELLIPSIS
        if (isStrokeOnly(g)) {
            paint.style = Paint.Style.STROKE
            paint.strokeWidth = (if (filled) 2.9f else 2.1f) * weight
            if (g == Glyph.CHEVRON_LEFT) paint.strokeWidth = 2.6f * weight
            c.drawPath(path(g), paint)
        } else if (filled || solidOnly) {
            paint.style = Paint.Style.FILL_AND_STROKE
            paint.strokeWidth = 0.9f
            c.drawPath(path(g), paint)
        } else {
            paint.style = Paint.Style.STROKE
            paint.strokeWidth = 1.9f * weight
            c.drawPath(path(g), paint)
        }
        c.restore()
    }
}
