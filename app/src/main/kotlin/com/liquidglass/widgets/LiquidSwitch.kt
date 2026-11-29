package com.liquidglass.widgets

import android.content.Context
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.RectF
import android.view.HapticFeedbackConstants
import android.view.MotionEvent
import android.view.ViewConfiguration
import com.liquidglass.core.GlassStyle
import com.liquidglass.core.GlassView
import com.liquidglass.core.Spring
import com.liquidglass.core.SpringClock
import com.liquidglass.core.dp
import com.liquidglass.core.lerp
import com.liquidglass.core.lerpColor
import kotlin.math.abs
import kotlin.math.min
import kotlin.math.roundToInt

/**
 * iOS 26 toggle. The track is a flat colour; the knob is a *glass* capsule that is solid white
 * at rest and turns into transparent, refracting glass (and swells past the track) while touched.
 * The track colour is drawn into the refracted image so the knob really bends it.
 */
class LiquidSwitch(context: Context) : GlassView(context) {

    companion object { const val PAD_DP = 16f }

    var checked: Boolean = false
        private set
    var onCheckedChange: ((Boolean) -> Unit)? = null
    var onColor: Int = Color.rgb(52, 199, 89)

    private var knobStyle = GlassStyle.lens(false)
    override fun onDarkChanged(dark: Boolean) { knobStyle = GlassStyle.lens(dark) }

    private val clock = SpringClock(this)
    private val pos = clock.add(Spring(0f, 0.30f, 0.74f))
    private val press = clock.add(Spring(0f, 0.26f, 0.66f))
    private val touchLight = clock.add(Spring(0f, 0.22f, 1f))

    private val trackPaint = Paint(Paint.ANTI_ALIAS_FLAG)
    private val track = RectF()
    private val knob = RectF()
    private val pad get() = dp(PAD_DP)
    private val tw get() = dp(64f)
    private val th get() = dp(28f)

    fun setChecked(v: Boolean, animated: Boolean = true) {
        checked = v
        pos.target = if (v) 1f else 0f
        if (!animated) pos.snap(pos.target)
        clock.kick()
    }

    override fun onMeasure(w: Int, h: Int) {
        setMeasuredDimension((tw + 2 * pad).toInt(), (th + 2 * pad).toInt())
    }

    private fun trackColor(): Int {
        val off = if (dark) Color.argb(110, 120, 120, 128) else Color.argb(84, 120, 120, 128)
        return lerpColor(off, onColor, (pos.value * 1.4f).coerceIn(0f, 1f))
    }

    private fun geometry() {
        track.set(pad, height / 2f - th / 2f, pad + tw, height / 2f + th / 2f)
        val v = min(1f, abs(pos.velocity) / 5f)
        val scale = lerp(1f, 1.4f, press.value)
        val kw = dp(40f) * scale * (1f + 0.18f * v)
        val kh = dp(24f) * scale * (1f - 0.08f * v)
        val c0 = track.left + dp(2f) + dp(40f) / 2f
        val c1 = track.right - dp(2f) - dp(40f) / 2f
        val cx = lerp(c0, c1, pos.value)
        knob.set(cx - kw / 2f, track.centerY() - kh / 2f, cx + kw / 2f, track.centerY() + kh / 2f)
    }

    private var downX = 0f
    private var startPos = 0f
    private var dragging = false
    private var touchX = Float.NaN
    private var touchY = Float.NaN
    private val slop = ViewConfiguration.get(context).scaledTouchSlop

    override fun onTouchEvent(e: MotionEvent): Boolean {
        geometry()
        when (e.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                val hit = RectF(track).apply { inset(-dp(8f), -dp(8f)) }.contains(e.x, e.y)
                if (!hit) return false
                parent?.requestDisallowInterceptTouchEvent(true)
                downX = e.x; startPos = pos.value; dragging = false
                touchX = e.x; touchY = e.y
                press.target = 1f; touchLight.target = 1f
                clock.kick(); return true
            }
            MotionEvent.ACTION_MOVE -> {
                touchX = e.x; touchY = e.y
                if (!dragging && abs(e.x - downX) > slop) dragging = true
                if (dragging) {
                    pos.response = 0.12f; pos.damping = 1f
                    val travel = tw - dp(4f) - dp(40f)
                    pos.target = (startPos + (e.x - downX) / travel).coerceIn(0f, 1f)
                }
                clock.kick(); return true
            }
            MotionEvent.ACTION_UP, MotionEvent.ACTION_CANCEL -> {
                val up = e.actionMasked == MotionEvent.ACTION_UP
                val newState = when {
                    dragging -> pos.target.roundToInt() == 1
                    up -> !checked
                    else -> checked
                }
                pos.response = 0.30f; pos.damping = 0.74f
                dragging = false; touchX = Float.NaN
                press.target = 0f; touchLight.target = 0f
                if (newState != checked) {
                    checked = newState
                    performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK)
                    onCheckedChange?.invoke(newState)
                }
                pos.target = if (checked) 1f else 0f
                clock.kick(); return true
            }
        }
        return super.onTouchEvent(e)
    }

    private fun drawTrack(c: Canvas) {
        trackPaint.color = trackColor()
        c.drawRoundRect(track, track.height() / 2f, track.height() / 2f, trackPaint)
    }

    override fun onDraw(canvas: Canvas) {
        geometry()
        drawTrack(canvas)
        val pr = press.value.coerceIn(0f, 1f)
        // solid white at rest -> clear refracting glass while touched
        val tintA = lerp(0.97f, 0.03f, (pr * 1.15f).coerceIn(0f, 1f))
        val style = knobStyle.copy(
            tint = Color.argb((tintA * 255).toInt(), 255, 255, 255),
            shadowAlpha = knobStyle.shadowAlpha * lerp(0.7f, 1.2f, pr),
        )
        drawGlass(
            canvas, 0, knob, knob.height() / 2f, style,
            press = pr, refraction = pr, highlight = 0.25f + 0.75f * pr,
            touchX = touchX, touchY = touchY, touchAmt = touchLight.value,
            underlay = { c -> drawTrack(c) },
        )
    }
}
