package com.liquidglass.widgets

import android.content.Context
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.RectF
import android.graphics.Typeface
import android.view.HapticFeedbackConstants
import android.view.MotionEvent
import com.liquidglass.core.Glyph
import com.liquidglass.core.Glyphs
import com.liquidglass.core.GlassStyle
import com.liquidglass.core.GlassView
import com.liquidglass.core.Spring
import com.liquidglass.core.SpringClock
import com.liquidglass.core.dp
import com.liquidglass.core.sp

/**
 * `.buttonStyle(.glass)` / `.glassProminent`.
 *
 * Content is text and/or one-or-more glyphs. With several glyphs the button becomes a grouped
 * glass capsule (like the trailing actions of an iOS 26 navigation bar) and reports which segment
 * was tapped. Under the finger the glass inflates on a spring and the interactive light follows.
 */
class LiquidGlassButton(context: Context) : GlassView(context) {

    enum class Kind { REGULAR, PROMINENT }

    companion object { const val PAD_DP = 14f }

    var text: String? = null
        set(v) { field = v; requestLayout(); invalidate() }
    var glyphs: List<Glyph> = emptyList()
        set(v) { field = v; requestLayout(); invalidate() }
    var kind: Kind = Kind.REGULAR
        set(v) { field = v; updateStyle(); invalidate() }
    var accent: Int = Color.rgb(0, 122, 255)
        set(v) { field = v; updateStyle(); invalidate() }
    /** Called with the tapped segment index (0 for text buttons). */
    var onClick: ((Int) -> Unit)? = null

    private var style = GlassStyle.regular(false)
    private fun updateStyle() {
        style = if (kind == Kind.PROMINENT) GlassStyle.prominent(accent, dark) else GlassStyle.regular(dark)
    }
    override fun onDarkChanged(dark: Boolean) = updateStyle()

    private val clock = SpringClock(this)
    private val press = clock.add(Spring(0f, 0.30f, 0.58f))
    private val touchLight = clock.add(Spring(0f, 0.22f, 1f))
    private val rect = RectF()
    private val textPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        typeface = Typeface.create("sans-serif-medium", Typeface.NORMAL)
        textAlign = Paint.Align.CENTER
        textSize = sp(17f)
    }
    private var touchX = Float.NaN
    private var touchY = Float.NaN
    private var down = false
    private var pressedSeg = 0

    private val pad get() = dp(PAD_DP)
    private val h get() = dp(44f)
    private fun contentWidth(): Float {
        val t = text
        return when {
            glyphs.size > 1 -> glyphs.size * dp(44f)
            glyphs.size == 1 && t == null -> dp(44f)
            else -> (t?.let { textPaint.measureText(it) } ?: 0f) + (if (glyphs.isNotEmpty()) dp(26f) else 0f) + dp(36f)
        }
    }

    override fun onMeasure(w: Int, hh: Int) {
        setMeasuredDimension((contentWidth() + 2 * pad).toInt(), (h + 2 * pad).toInt())
    }

    private fun base(inflate: Float) {
        rect.set(pad - inflate, pad - inflate, width - pad + inflate, height - pad + inflate)
    }

    override fun onTouchEvent(e: MotionEvent): Boolean {
        base(0f)
        val hit = rect.contains(e.x, e.y)
        when (e.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                if (!hit) return false
                parent?.requestDisallowInterceptTouchEvent(true)
                down = true; touchX = e.x; touchY = e.y
                pressedSeg = segmentAt(e.x)
                press.target = 1f; touchLight.target = 1f
                clock.kick(); return true
            }
            MotionEvent.ACTION_MOVE -> {
                touchX = e.x; touchY = e.y
                press.target = if (hit) 1f else 0f
                clock.kick(); return true
            }
            MotionEvent.ACTION_UP, MotionEvent.ACTION_CANCEL -> {
                val fire = e.actionMasked == MotionEvent.ACTION_UP && down && hit
                down = false; touchX = Float.NaN
                press.target = 0f; touchLight.target = 0f
                clock.kick()
                if (fire) {
                    performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK)
                    onClick?.invoke(pressedSeg)
                }
                return true
            }
        }
        return super.onTouchEvent(e)
    }

    private fun segmentAt(x: Float): Int {
        if (glyphs.size <= 1) return 0
        return ((x - pad) / ((width - 2 * pad) / glyphs.size)).toInt().coerceIn(0, glyphs.size - 1)
    }

    override fun onDraw(canvas: Canvas) {
        val pr = press.value
        base(h * 0.07f * pr)
        drawGlass(
            canvas, 0, rect, rect.height() / 2f, style,
            press = pr, refraction = 0.7f + 0.3f * pr, highlight = 0.8f + 0.2f * pr,
            touchX = touchX, touchY = touchY, touchAmt = touchLight.value,
        )
        val ink = when {
            kind == Kind.PROMINENT -> Color.WHITE
            dark -> Color.argb(235, 255, 255, 255)
            else -> Color.argb(235, 0, 0, 0)
        }
        val s = 1f - 0.04f * pr
        val cy = rect.centerY()
        val t = text
        if (t != null) {
            textPaint.color = ink
            val total = textPaint.measureText(t) + (if (glyphs.isNotEmpty()) dp(26f) else 0f)
            var x = rect.centerX() - total / 2f
            if (glyphs.isNotEmpty()) {
                Glyphs.draw(canvas, glyphs[0], x + dp(10f), cy, dp(20f) * s, ink)
                x += dp(26f)
            }
            canvas.drawText(t, x + textPaint.measureText(t) / 2f, cy - (textPaint.ascent() + textPaint.descent()) / 2f, textPaint)
        } else if (glyphs.isNotEmpty()) {
            val seg = rect.width() / glyphs.size
            for (i in glyphs.indices) {
                Glyphs.draw(canvas, glyphs[i], rect.left + seg * (i + 0.5f), cy, dp(21f) * s, ink)
            }
        }
    }
}
