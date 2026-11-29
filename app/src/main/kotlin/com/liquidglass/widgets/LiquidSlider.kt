package com.liquidglass.widgets

import android.content.Context
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.RectF
import android.view.MotionEvent
import com.liquidglass.core.GlassStyle
import com.liquidglass.core.GlassView
import com.liquidglass.core.Spring
import com.liquidglass.core.SpringClock
import com.liquidglass.core.dp
import com.liquidglass.core.lerp
import kotlin.math.abs
import kotlin.math.min

/**
 * iOS 26 slider: thin track with a tinted fill and a glass capsule thumb that is solid at rest
 * and becomes refracting glass while dragged. The thumb bends the track beneath it.
 */
class LiquidSlider(context: Context) : GlassView(context) {

    companion object { const val PAD_DP = 16f }

    /** 0..1 */
    var value: Float = 0.5f
        private set
    var onValueChange: ((Float) -> Unit)? = null
    var accent: Int = Color.rgb(0, 122, 255)

    private var knobStyle = GlassStyle.lens(false)
    override fun onDarkChanged(dark: Boolean) { knobStyle = GlassStyle.lens(dark) }

    private val clock = SpringClock(this)
    private val pos = clock.add(Spring(0.5f, 0.07f, 1f).apply { epsilon = 0.0003f })
    private val press = clock.add(Spring(0f, 0.26f, 0.66f))
    private val touchLight = clock.add(Spring(0f, 0.22f, 1f))

    private val paint = Paint(Paint.ANTI_ALIAS_FLAG)
    private val track = RectF()
    private val knob = RectF()
    private val pad get() = dp(PAD_DP)
    private val knobW get() = dp(40f)

    fun setValue(v: Float, animated: Boolean = true) {
        value = v.coerceIn(0f, 1f)
        pos.target = value
        if (!animated) pos.snap(value)
        clock.kick()
    }

    override fun onMeasure(w: Int, h: Int) {
        val width = MeasureSpec.getSize(w).let { if (it == 0) dp(260) else it }
        setMeasuredDimension(width, (dp(44f) + 2 * pad).toInt())
    }

    private fun geometry() {
        val tH = dp(6f)
        track.set(pad + dp(2f), height / 2f - tH / 2f, width - pad - dp(2f), height / 2f + tH / 2f)
        val v = min(1f, abs(pos.velocity) / 2.5f)
        val scale = lerp(1f, 1.45f, press.value)
        val kw = knobW * scale * (1f + 0.20f * v)
        val kh = dp(24f) * scale * (1f - 0.08f * v)
        val travel = track.width() - knobW
        val cx = track.left + knobW / 2f + travel * pos.value
        knob.set(cx - kw / 2f, track.centerY() - kh / 2f, cx + kw / 2f, track.centerY() + kh / 2f)
    }

    private var grab = 0f

    private fun setFromX(x: Float) {
        val travel = track.width() - knobW
        value = ((x - grab - track.left - knobW / 2f) / travel).coerceIn(0f, 1f)
        pos.target = value
        onValueChange?.invoke(value)
    }

    private var touchX = Float.NaN
    private var touchY = Float.NaN

    override fun onTouchEvent(e: MotionEvent): Boolean {
        geometry()
        when (e.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                if (!RectF(0f, pad, width.toFloat(), height - pad).contains(e.x, e.y)) return false
                parent?.requestDisallowInterceptTouchEvent(true)
                touchX = e.x; touchY = e.y
                val onKnob = RectF(knob).apply { inset(-dp(10f), -dp(10f)) }.contains(e.x, e.y)
                if (onKnob) {
                    grab = e.x - knob.centerX()
                    pos.response = 0.07f
                } else {
                    // tap on the track: glide there with a soft spring, then follow the finger tightly
                    grab = 0f
                    pos.response = 0.24f
                }
                press.target = 1f; touchLight.target = 1f
                setFromX(e.x); clock.kick(); return true
            }
            MotionEvent.ACTION_MOVE -> {
                touchX = e.x; touchY = e.y
                pos.response = 0.07f
                setFromX(e.x); clock.kick(); return true
            }
            MotionEvent.ACTION_UP, MotionEvent.ACTION_CANCEL -> {
                touchX = Float.NaN
                press.target = 0f; touchLight.target = 0f
                clock.kick(); return true
            }
        }
        return super.onTouchEvent(e)
    }

    private fun drawTrack(c: Canvas) {
        paint.color = if (dark) Color.argb(110, 120, 120, 128) else Color.argb(80, 120, 120, 128)
        c.drawRoundRect(track, track.height() / 2f, track.height() / 2f, paint)
        paint.color = accent
        val fillRight = track.left + knobW / 2f + (track.width() - knobW) * pos.value
        c.drawRoundRect(track.left, track.top, fillRight, track.bottom, track.height() / 2f, track.height() / 2f, paint)
    }

    override fun onDraw(canvas: Canvas) {
        geometry()
        drawTrack(canvas)
        val pr = press.value.coerceIn(0f, 1f)
        val tintA = lerp(0.97f, 0.03f, (pr * 1.15f).coerceIn(0f, 1f))
        val style = knobStyle.copy(tint = Color.argb((tintA * 255).toInt(), 255, 255, 255))
        drawGlass(
            canvas, 0, knob, knob.height() / 2f, style,
            press = pr, refraction = pr, highlight = 0.25f + 0.75f * pr,
            touchX = touchX, touchY = touchY, touchAmt = touchLight.value,
            underlay = { c -> drawTrack(c) },
        )
    }
}
