package com.liquidglass.widgets

import android.content.Context
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.RectF
import android.graphics.Typeface
import android.view.HapticFeedbackConstants
import android.view.MotionEvent
import android.view.ViewConfiguration
import com.liquidglass.core.GlassStyle
import com.liquidglass.core.GlassView
import com.liquidglass.core.Spring
import com.liquidglass.core.SpringClock
import com.liquidglass.core.dp
import com.liquidglass.core.lerpColor
import com.liquidglass.core.sp
import kotlin.math.abs
import kotlin.math.max
import kotlin.math.min
import kotlin.math.roundToInt
import com.liquidglass.core.lerp

/**
 * iOS 26 segmented picker: a recessed glass track with a glass thumb that slides on a spring,
 * inflates while touched and can be dragged between the segments.
 */
class LiquidSegmentedControl(context: Context) : GlassView(context) {

    companion object { const val PAD_DP = 16f }

    var items: List<String> = emptyList()
        set(v) { field = v; pos.snap(selectedIndex.toFloat()); invalidate() }
    var selectedIndex: Int = 0
        private set
    var onSelected: ((Int) -> Unit)? = null

    private var trackStyle = GlassStyle.track(false)
    private var thumbStyle = GlassStyle.lens(false)
    override fun onDarkChanged(dark: Boolean) {
        trackStyle = GlassStyle.track(dark); thumbStyle = GlassStyle.lens(dark)
    }

    private val clock = SpringClock(this)
    private val pos = clock.add(Spring(0f, 0.40f, 0.72f))
    private val press = clock.add(Spring(0f, 0.28f, 0.62f))
    private val touchLight = clock.add(Spring(0f, 0.22f, 1f))

    private val track = RectF()
    private val thumb = RectF()
    private val textPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        typeface = Typeface.create("sans-serif-medium", Typeface.NORMAL)
        textAlign = Paint.Align.CENTER
        textSize = sp(15f)
    }
    private val pad get() = dp(PAD_DP)

    fun select(index: Int, animated: Boolean = true) {
        selectedIndex = index.coerceIn(0, max(items.size - 1, 0))
        pos.target = selectedIndex.toFloat()
        if (!animated) pos.snap(pos.target)
        clock.kick()
    }

    override fun onMeasure(w: Int, h: Int) {
        val width = MeasureSpec.getSize(w).let { if (it == 0) dp(280) else it }
        setMeasuredDimension(width, (dp(40f) + 2 * pad).toInt())
    }

    private var inset = 0f
    private var segW = 0f
    private fun geometry() {
        inset = dp(3f)
        track.set(pad, pad, width - pad, height - pad)
        segW = (track.width() - 2 * inset) / max(items.size, 1)
    }

    private fun thumbRect(posIdx: Float, @Suppress("UNUSED_PARAMETER") unused: Float) {
        val l = track.left + inset + posIdx * segW
        thumb.set(l, track.top + inset, l + segW, track.bottom - inset)
    }

    private var dragging = false
    private var onThumb = false
    private var downX = 0f
    private var grab = 0f
    private var touchX = Float.NaN
    private var touchY = Float.NaN
    private val slop = ViewConfiguration.get(context).scaledTouchSlop

    override fun onTouchEvent(e: MotionEvent): Boolean {
        geometry()
        when (e.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                if (items.isEmpty() || !track.contains(e.x, e.y)) return false
                parent?.requestDisallowInterceptTouchEvent(true)
                thumbRect(pos.value, 0f)
                onThumb = thumb.contains(e.x, e.y)
                downX = e.x; dragging = false
                grab = e.x - (thumb.left + segW / 2f)
                touchX = e.x; touchY = e.y
                if (onThumb) press.target = 1f
                touchLight.target = 1f
                clock.kick(); return true
            }
            MotionEvent.ACTION_MOVE -> {
                touchX = e.x; touchY = e.y
                if (onThumb && !dragging && abs(e.x - downX) > slop) dragging = true
                if (dragging) {
                    pos.response = 0.14f; pos.damping = 1f
                    val centre = e.x - grab
                    pos.target = ((centre - track.left - inset - segW / 2f) / segW).coerceIn(0f, (items.size - 1).toFloat())
                }
                clock.kick(); return true
            }
            MotionEvent.ACTION_UP, MotionEvent.ACTION_CANCEL -> {
                val up = e.actionMasked == MotionEvent.ACTION_UP
                var idx = -1
                if (dragging) idx = pos.target.roundToInt()
                else if (up) idx = ((e.x - track.left - inset) / segW).toInt().coerceIn(0, items.size - 1)
                pos.response = 0.34f; pos.damping = 0.74f
                press.target = 0f; touchLight.target = 0f; touchX = Float.NaN
                dragging = false; onThumb = false
                if (idx >= 0) {
                    val changed = idx != selectedIndex
                    selectedIndex = idx; pos.target = idx.toFloat()
                    if (changed) { performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK); onSelected?.invoke(idx) }
                } else pos.target = selectedIndex.toFloat()
                clock.kick(); return true
            }
        }
        return super.onTouchEvent(e)
    }

    private val primary get() = if (dark) Color.argb(240, 255, 255, 255) else Color.argb(240, 0, 0, 0)
    private val secondary get() = if (dark) Color.argb(170, 235, 235, 245) else Color.argb(170, 60, 60, 67)

    private fun drawLabels(canvas: Canvas) {
        val cy = track.centerY() - (textPaint.ascent() + textPaint.descent()) / 2f
        for (i in items.indices) {
            val cx = track.left + inset + segW * (i + 0.5f)
            val close = (1f - abs(pos.value - i)).coerceIn(0f, 1f)
            textPaint.color = lerpColor(secondary, primary, close)
            canvas.drawText(items[i], cx, cy, textPaint)
        }
    }

    override fun onDraw(canvas: Canvas) {
        geometry()
        if (items.isEmpty()) return
        drawGlass(canvas, 0, track, track.height() / 2f, trackStyle)

        val v = min(1f, abs(pos.velocity) / 6f)
        val pv = max(press.value, v * 0.9f).coerceIn(0f, 1f)
        val scale = lerp(1f, 1.32f, press.value)
        val l = track.left + inset + pos.value * segW
        val cx = l + segW / 2f
        val tw = segW * scale * (1f + 0.22f * v)
        val th = (track.height() - 2 * inset) * scale * (1f - 0.10f * v)
        thumb.set(cx - tw / 2f, track.centerY() - th / 2f, cx + tw / 2f, track.centerY() + th / 2f)

        drawLabels(canvas)
        val rest = if (dark) Color.argb(60, 255, 255, 255) else Color.argb(120, 255, 255, 255)
        drawGlass(
            canvas, 1, thumb, thumb.height() / 2f,
            thumbStyle.copy(tint = lerpColor(rest, thumbStyle.tint, pv)),
            press = pv, refraction = pv, highlight = 0.35f + 0.65f * pv,
            touchX = touchX, touchY = touchY, touchAmt = touchLight.value,
            underlay = { c -> painter(0).drawLast(c); drawLabels(c) },
        )
    }
}
