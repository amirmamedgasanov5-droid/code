package com.liquidglass.widgets

import android.content.Context
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.Typeface
import android.view.View
import android.widget.FrameLayout
import com.liquidglass.core.Glyph
import com.liquidglass.core.dp
import com.liquidglass.core.sp

/**
 * iOS 26 navigation bar: no bar background at all, just floating glass buttons (leading circle,
 * trailing grouped capsule), a large title that collapses into a centred inline title, and the
 * progressive-blur [LiquidScrollEdge] behind them once content scrolls under.
 */
class LiquidNavigationBar(context: Context) : FrameLayout(context) {

    val edge = LiquidScrollEdge(context)
    val backButton = LiquidGlassButton(context).apply { glyphs = listOf(Glyph.CHEVRON_LEFT) }
    val actions = LiquidGlassButton(context).apply { glyphs = listOf(Glyph.PLUS, Glyph.ELLIPSIS) }

    var title: String = ""
        set(v) { field = v; invalidate() }

    /** 0 = large title visible, 1 = collapsed to the inline title. */
    var scrollProgress: Float = 0f
        set(v) { field = v.coerceIn(0f, 1f); edge.strength = field; invalidate() }

    var topInset: Int = 0
        set(v) { field = v; requestLayout() }

    var backdrop: View? = null
        set(v) { field = v; edge.backdrop = v; backButton.backdrop = v; actions.backdrop = v }

    var dark: Boolean = false
        set(v) { field = v; edge.dark = v; backButton.dark = v; actions.dark = v; invalidate() }

    var accent: Int = Color.rgb(0, 122, 255)
        set(v) { field = v; backButton.accent = v; actions.accent = v }

    private val rowH get() = dp(44f)
    private val largeH get() = dp(54f)
    private val sidePad get() = dp(16f)

    private val largePaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        typeface = Typeface.create("sans-serif", Typeface.BOLD)
        textSize = sp(34f)
    }
    private val inlinePaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        typeface = Typeface.create("sans-serif-medium", Typeface.BOLD)
        textAlign = Paint.Align.CENTER
        textSize = sp(17f)
    }

    init {
        clipChildren = false
        addView(edge, LayoutParams(0, 0))
        addView(backButton, LayoutParams(-2, -2))
        addView(actions, LayoutParams(-2, -2))
    }

    override fun onMeasure(widthSpec: Int, heightSpec: Int) {
        val w = MeasureSpec.getSize(widthSpec)
        val h = (topInset + rowH + largeH).toInt()
        val edgeH = (topInset + rowH + dp(30f)).toInt()
        edge.measure(MeasureSpec.makeMeasureSpec(w, MeasureSpec.EXACTLY), MeasureSpec.makeMeasureSpec(edgeH, MeasureSpec.EXACTLY))
        backButton.measure(MeasureSpec.UNSPECIFIED, MeasureSpec.UNSPECIFIED)
        actions.measure(MeasureSpec.UNSPECIFIED, MeasureSpec.UNSPECIFIED)
        setMeasuredDimension(w, h)
    }

    override fun onLayout(changed: Boolean, l: Int, t: Int, r: Int, b: Int) {
        val w = r - l
        edge.layout(0, 0, w, edge.measuredHeight)
        val pad = dp(LiquidGlassButton.PAD_DP)
        val cy = topInset + rowH / 2f
        val bt = (cy - backButton.measuredHeight / 2f).toInt()
        backButton.layout((sidePad - pad).toInt(), bt, (sidePad - pad).toInt() + backButton.measuredWidth, bt + backButton.measuredHeight)
        val at = (cy - actions.measuredHeight / 2f).toInt()
        val al = (w - sidePad + pad - actions.measuredWidth).toInt()
        actions.layout(al, at, al + actions.measuredWidth, at + actions.measuredHeight)
    }

    override fun dispatchDraw(canvas: Canvas) {
        super.dispatchDraw(canvas)
        val p = scrollProgress
        val ink = if (dark) Color.WHITE else Color.BLACK

        // Large title: slides up and fades while scrolling.
        val la = ((1f - p * 1.8f)).coerceIn(0f, 1f)
        if (la > 0.01f) {
            largePaint.color = Color.argb((255 * la).toInt(), Color.red(ink), Color.green(ink), Color.blue(ink))
            val base = topInset + rowH + dp(40f) - dp(14f) * p
            canvas.drawText(title, sidePad + dp(4f), base, largePaint)
        }
        // Inline title: fades in centred in the button row.
        val ia = ((p - 0.45f) / 0.55f).coerceIn(0f, 1f)
        if (ia > 0.01f) {
            inlinePaint.color = Color.argb((255 * ia).toInt(), Color.red(ink), Color.green(ink), Color.blue(ink))
            val cy = topInset + rowH / 2f - (inlinePaint.ascent() + inlinePaint.descent()) / 2f + dp(3f) * (1f - ia)
            canvas.drawText(title, width / 2f, cy, inlinePaint)
        }
    }
}
