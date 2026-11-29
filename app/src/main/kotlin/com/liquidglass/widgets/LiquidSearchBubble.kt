package com.liquidglass.widgets

import android.content.Context
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.RectF
import android.view.HapticFeedbackConstants
import android.view.MotionEvent
import com.liquidglass.core.Glyph
import com.liquidglass.core.Glyphs
import com.liquidglass.core.GlassStyle
import com.liquidglass.core.GlassView
import com.liquidglass.core.Spring
import com.liquidglass.core.SpringClock
import com.liquidglass.core.dp
import com.liquidglass.core.lerpColor

/**
 * The detached circular glass button that iOS 26 shows next to the tab bar for the Search tab.
 * It inflates under the finger (spring) and shows the interactive touch light.
 */
class LiquidSearchBubble(context: Context) : GlassView(context) {

    companion object {
        const val DIAMETER_DP = LiquidTabBar.BAR_HEIGHT_DP
        const val PAD_DP = LiquidTabBar.PAD_DP
    }

    var glyph: Glyph = Glyph.SEARCH
    var accent: Int = Color.rgb(0, 122, 255)
    var onClick: (() -> Unit)? = null

    var isSelectedTab: Boolean = false
        set(v) { field = v; selectAmt.target = if (v) 1f else 0f; clock.kick() }

    private var style = GlassStyle.regular(false)
    override fun onDarkChanged(dark: Boolean) { style = GlassStyle.regular(dark) }

    private val clock = SpringClock(this)
    private val press = clock.add(Spring(0f, 0.30f, 0.60f))
    private val selectAmt = clock.add(Spring(0f, 0.30f, 1f))
    private val touchLight = clock.add(Spring(0f, 0.22f, 1f))
    private val rect = RectF()
    private var touchX = Float.NaN
    private var touchY = Float.NaN
    private var inside = false

    override fun onMeasure(w: Int, h: Int) {
        val s = (dp(DIAMETER_DP) + 2 * dp(PAD_DP)).toInt()
        setMeasuredDimension(s, s)
    }

    private fun circle(inflate: Float) {
        val r = dp(DIAMETER_DP) / 2f + inflate
        rect.set(width / 2f - r, height / 2f - r, width / 2f + r, height / 2f + r)
    }

    override fun onTouchEvent(e: MotionEvent): Boolean {
        circle(0f)
        val dx = e.x - rect.centerX(); val dy = e.y - rect.centerY()
        val hit = dx * dx + dy * dy <= rect.width() * rect.width() / 4f
        when (e.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                if (!hit) return false
                parent?.requestDisallowInterceptTouchEvent(true)
                inside = true; touchX = e.x; touchY = e.y
                press.target = 1f; touchLight.target = 1f
                clock.kick(); return true
            }
            MotionEvent.ACTION_MOVE -> {
                inside = hit; touchX = e.x; touchY = e.y
                press.target = if (hit) 1f else 0f
                clock.kick(); return true
            }
            MotionEvent.ACTION_UP, MotionEvent.ACTION_CANCEL -> {
                if (e.actionMasked == MotionEvent.ACTION_UP && inside) {
                    performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK)
                    onClick?.invoke()
                }
                inside = false; touchX = Float.NaN
                press.target = 0f; touchLight.target = 0f
                clock.kick(); return true
            }
        }
        return super.onTouchEvent(e)
    }

    override fun onDraw(canvas: Canvas) {
        val pr = press.value
        circle(dp(DIAMETER_DP) * 0.07f * pr)
        drawGlass(
            canvas, 0, rect, rect.width() / 2f, style,
            press = pr, refraction = 0.75f + 0.25f * pr, highlight = 0.85f + 0.15f * pr,
            touchX = touchX, touchY = touchY, touchAmt = touchLight.value,
        )
        val inactive = if (dark) Color.argb(168, 235, 235, 245) else Color.argb(172, 38, 38, 46)
        val sel = selectAmt.value.coerceIn(0f, 1f)
        Glyphs.draw(
            canvas, glyph, rect.centerX(), rect.centerY(), dp(26f) * (1f - 0.06f * pr),
            lerpColor(inactive, accent, sel), filled = sel > 0.5f,
        )
    }
}
