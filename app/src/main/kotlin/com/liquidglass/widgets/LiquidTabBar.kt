package com.liquidglass.widgets

import android.content.Context
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.RectF
import android.graphics.Typeface
import android.view.HapticFeedbackConstants
import android.view.MotionEvent
import android.view.VelocityTracker
import android.view.ViewConfiguration
import com.liquidglass.core.Glyph
import com.liquidglass.core.Glyphs
import com.liquidglass.core.GlassStyle
import com.liquidglass.core.GlassView
import com.liquidglass.core.Spring
import com.liquidglass.core.SpringClock
import com.liquidglass.core.dp
import com.liquidglass.core.lerp
import com.liquidglass.core.lerpColor
import com.liquidglass.core.sp
import kotlin.math.abs
import kotlin.math.max
import kotlin.math.min
import kotlin.math.roundToInt

class TabItem(val title: String, val glyph: Glyph)

/**
 * iOS 26 floating tab bar: a glass capsule with a moving glass "lens" under the selected tab.
 *
 *  - lens glides between tabs on a spring (overshoot + stretch proportional to its velocity)
 *  - touching the lens inflates it (stronger refraction, magnification, light), it can be dragged
 *    across the bar and snaps with fling projection on release
 *  - icons switch outline -> filled and cross-fade to the accent colour following the lens
 *  - [setMinimized] collapses the bar into a compact capsule (tabBarMinimizeBehavior)
 *
 * The view contains a [PAD_DP] shadow margin around the capsule.
 */
class LiquidTabBar(context: Context) : GlassView(context) {

    companion object {
        const val BAR_HEIGHT_DP = 64f
        const val PAD_DP = 26f
    }

    var items: List<TabItem> = emptyList()
        set(v) { field = v; needsSnap = true; invalidate() }

    var accent: Int = Color.rgb(0, 122, 255)
        set(v) { field = v; invalidate() }

    var onTabSelected: ((Int) -> Unit)? = null
    var onTabReselected: ((Int) -> Unit)? = null
    var onMinimizedChanged: ((Boolean) -> Unit)? = null

    var selectedIndex: Int = 0
        private set
    var isMinimized: Boolean = false
        private set

    private var bodyStyle = GlassStyle.regular(false)
    private var lensStyle = GlassStyle.lens(false)

    override fun onDarkChanged(dark: Boolean) {
        bodyStyle = GlassStyle.regular(dark)
        lensStyle = GlassStyle.lens(dark)
    }

    // ---- springs -----------------------------------------------------------------------------
    private val clock = SpringClock(this)
    private val lensX = clock.add(Spring(0f, 0.44f, 0.70f))
    private val minimize = clock.add(Spring(0f, 0.52f, 0.86f).apply { epsilon = 0.0015f })
    private val press = clock.add(Spring(0f, 0.26f, 0.66f))
    private val lensAlpha = clock.add(Spring(1f, 0.30f, 1f))
    private val touchLight = clock.add(Spring(0f, 0.22f, 1f))

    // ---- paints ------------------------------------------------------------------------------
    private val labelPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        typeface = Typeface.create("sans-serif-medium", Typeface.NORMAL)
        textAlign = Paint.Align.CENTER
        textSize = sp(10f)
    }

    // ---- geometry ----------------------------------------------------------------------------
    private val pad get() = dp(PAD_DP)
    private val barH get() = dp(BAR_HEIGHT_DP)
    private val full = RectF()
    private val bar = RectF()
    private val lens = RectF()
    private var itemW = 0f
    private var inset = 0f
    private var compactCx = 0f
    private var needsSnap = true
    private var lensVis = 0f

    private fun computeGeometry() {
        val p = minimize.value
        inset = dp(4f)
        full.set(pad, pad, width - pad, pad + barH)
        val n = max(items.size, 1)
        itemW = (full.width() - 2 * inset) / n
        val compactW = max(itemW + 2 * inset, barH)
        val w = lerp(full.width(), compactW, p)
        val h = lerp(full.height(), full.height() * 0.80f, p)
        bar.set(full.left, full.bottom - h, full.left + w, full.bottom)
        compactCx = bar.centerX()
    }

    private fun logicalCx(i: Int) = full.left + inset + itemW * (i + 0.5f)
    private fun displayCx(logical: Float) = lerp(logical, compactCx, minimize.value)
    private fun nearest(x: Float): Int =
        ((x - full.left - inset) / itemW - 0.5f).roundToInt().coerceIn(0, max(items.size - 1, 0))

    override fun onMeasure(w: Int, h: Int) {
        val width = MeasureSpec.getSize(w)
        setMeasuredDimension(width, (barH + 2 * pad).toInt())
    }

    override fun onSizeChanged(w: Int, h: Int, ow: Int, oh: Int) {
        super.onSizeChanged(w, h, ow, oh)
        needsSnap = true
    }

    // ---- public control ----------------------------------------------------------------------
    /** @param index tab index or -1 for "none" (e.g. while the search bubble is selected) */
    fun setSelected(index: Int, animated: Boolean = true) {
        selectedIndex = index
        computeGeometry()
        if (index < 0) {
            lensAlpha.target = 0f
        } else {
            lensAlpha.target = 1f
            lensX.target = logicalCx(index)
            if (!animated) { lensX.snap(lensX.target); lensAlpha.snap(1f) }
        }
        clock.kick()
    }

    fun setMinimized(minimized: Boolean, animated: Boolean = true) {
        if (isMinimized == minimized) return
        isMinimized = minimized
        minimize.target = if (minimized) 1f else 0f
        if (!animated) minimize.snap(minimize.target)
        onMinimizedChanged?.invoke(minimized)
        clock.kick()
    }

    // ---- touch -------------------------------------------------------------------------------
    private var downX = 0f
    private var grabDx = 0f
    private var dragging = false
    private var dragCandidate = false
    private var expandOnUp = false
    private var pressedIndex = -1
    private var touchX = Float.NaN
    private var touchY = Float.NaN
    private var vt: VelocityTracker? = null
    private val slop = ViewConfiguration.get(context).scaledTouchSlop

    override fun onTouchEvent(e: MotionEvent): Boolean {
        computeGeometry()
        when (e.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                if (items.isEmpty() || !bar.contains(e.x, e.y)) return false
                parent?.requestDisallowInterceptTouchEvent(true)
                vt?.recycle(); vt = VelocityTracker.obtain().also { it.addMovement(e) }
                downX = e.x; touchX = e.x; touchY = e.y
                dragging = false
                if (isMinimized) {
                    expandOnUp = true; dragCandidate = false; pressedIndex = -1
                    press.target = 1f
                } else {
                    expandOnUp = false
                    pressedIndex = nearest(e.x)
                    val lcx = displayCx(lensX.value)
                    dragCandidate = lensAlpha.target > 0.5f && abs(e.x - lcx) < itemW / 2f + dp(6f)
                    grabDx = e.x - lcx
                    if (dragCandidate) press.target = 1f
                }
                touchLight.target = 1f
                clock.kick()
                return true
            }
            MotionEvent.ACTION_MOVE -> {
                vt?.addMovement(e)
                touchX = e.x; touchY = e.y
                if (dragCandidate && !dragging && abs(e.x - downX) > slop) dragging = true
                if (dragging) {
                    lensX.response = 0.13f; lensX.damping = 1f
                    lensX.target = (e.x - grabDx).coerceIn(logicalCx(0), logicalCx(items.size - 1))
                } else if (!dragCandidate && pressedIndex >= 0 && nearest(e.x) != pressedIndex) {
                    pressedIndex = -1
                }
                clock.kick()
                return true
            }
            MotionEvent.ACTION_UP, MotionEvent.ACTION_CANCEL -> {
                val up = e.actionMasked == MotionEvent.ACTION_UP
                var target = -1
                if (expandOnUp) {
                    if (up && bar.contains(e.x, e.y)) setMinimized(false)
                } else if (dragging) {
                    vt?.addMovement(e); vt?.computeCurrentVelocity(1000)
                    target = nearest(lensX.value + (vt?.xVelocity ?: 0f) * 0.09f)
                } else if (up && pressedIndex >= 0 && nearest(e.x) == pressedIndex && bar.contains(e.x, e.y)) {
                    target = pressedIndex
                }
                vt?.recycle(); vt = null
                lensX.response = 0.44f; lensX.damping = 0.70f
                press.target = 0f; touchLight.target = 0f
                touchX = Float.NaN
                pressedIndex = -1; dragging = false; dragCandidate = false; expandOnUp = false
                if (target >= 0) {
                    val changed = target != selectedIndex
                    selectedIndex = target
                    lensAlpha.target = 1f
                    lensX.target = logicalCx(target)
                    if (changed) {
                        performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK)
                        onTabSelected?.invoke(target)
                    } else onTabReselected?.invoke(target)
                } else if (selectedIndex >= 0) {
                    lensX.target = logicalCx(selectedIndex)
                }
                clock.kick()
                return true
            }
        }
        return super.onTouchEvent(e)
    }

    // ---- drawing -----------------------------------------------------------------------------
    private fun withAlpha(c: Int, a: Float) =
        Color.argb((Color.alpha(c) * a.coerceIn(0f, 1f)).toInt(), Color.red(c), Color.green(c), Color.blue(c))

    private var lcx = 0f
    private var la = 1f

    /** Icons + labels. Drawn on the canvas AND into the lens' refracted image (underlay). */
    private fun drawItems(canvas: Canvas) {
        val p = minimize.value
        val inactive = if (dark) Color.argb(168, 235, 235, 245) else Color.argb(172, 38, 38, 46)
        val iconSize = dp(25f)
        val shown = if (selectedIndex >= 0) selectedIndex else max(0, nearest(lensX.value))
        for (i in items.indices) {
            val cx = displayCx(logicalCx(i))
            val closeness = (1f - abs(lcx - cx) / itemW).coerceIn(0f, 1f)
            val sel = closeness * closeness * (3f - 2f * closeness) * la
            val fade = if (i == shown) 1f else (1f - p * 1.7f).coerceIn(0f, 1f)
            if (fade <= 0.01f) continue
            val pressScale = if (i == pressedIndex && !dragging && !dragCandidate) 0.90f else 1f
            val scale = lerp(1f, if (i == shown) 1f else 0.8f, p) * pressScale
            val color = withAlpha(lerpColor(inactive, accent, sel), fade)
            val cy = lerp(bar.centerY() - dp(7.5f), bar.centerY(), p)
            Glyphs.draw(canvas, items[i].glyph, cx, cy, iconSize * scale, color, filled = sel > 0.5f)
            val labelAlpha = (1f - p * 2.2f).coerceIn(0f, 1f) * fade
            if (labelAlpha > 0.01f) {
                labelPaint.color = withAlpha(lerpColor(inactive, accent, sel), labelAlpha)
                canvas.drawText(items[i].title, cx, bar.centerY() + dp(17.5f), labelPaint)
            }
        }
    }

    override fun onDraw(canvas: Canvas) {
        computeGeometry()
        if (needsSnap && items.isNotEmpty() && width > 0) {
            needsSnap = false
            if (selectedIndex >= 0) lensX.snap(logicalCx(selectedIndex))
        }
        val p = minimize.value

        drawGlass(canvas, 0, bar, bar.height() / 2f, bodyStyle)
        if (items.isEmpty()) return

        // ---- lens geometry: one progress value drives scale, refraction and light (no ad-hoc inflation)
        val speed = abs(lensX.velocity)
        val v = min(1f, speed / (itemW * 8f))
        lensVis = max(press.value, v * 0.9f).coerceIn(0f, 1.2f)
        lcx = displayCx(lensX.value)
        la = lensAlpha.value.coerceIn(0f, 1f)
        val scale = lerp(1f, 1.39f, press.value)
        val baseW = lerp(itemW, bar.width() - 2 * inset, p)
        val baseH = bar.height() - 2 * inset
        val lw = baseW * scale * (1f + 0.30f * v)
        val lh = baseH * scale * (1f - 0.14f * v)
        lens.set(lcx - lw / 2f, bar.centerY() - lh / 2f, lcx + lw / 2f, bar.centerY() + lh / 2f)

        drawItems(canvas)

        if (la > 0.02f) {
            val layer = if (la < 0.98f) canvas.saveLayerAlpha(0f, 0f, width.toFloat(), height.toFloat(), (la * 255).toInt()) else -1
            val pv = lensVis.coerceIn(0f, 1f)
            val rest = if (dark) Color.argb(34, 255, 255, 255) else Color.argb(34, 0, 0, 0)
            val style = lensStyle.copy(tint = lerpColor(rest, lensStyle.tint, pv))
            drawGlass(
                canvas, 1, lens, lens.height() / 2f, style,
                press = pv, refraction = pv, highlight = 0.15f + 0.85f * pv,
                touchX = touchX, touchY = touchY, touchAmt = touchLight.value,
                underlay = { c -> painter(0).drawLast(c); drawItems(c) },
            )
            if (layer >= 0) canvas.restoreToCount(layer)
        }
    }
}
