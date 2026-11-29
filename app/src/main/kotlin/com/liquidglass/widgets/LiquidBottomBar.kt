package com.liquidglass.widgets

import android.content.Context
import android.graphics.Color
import android.view.Gravity
import android.view.View
import android.view.ViewGroup
import android.widget.FrameLayout
import com.liquidglass.core.dp
import kotlin.math.abs
import kotlin.math.max

/**
 * The complete iOS 26 bottom bar: floating [LiquidTabBar] + detached [LiquidSearchBubble].
 * Handles insets, side margins, the minimise-on-scroll behaviour and appearance.
 */
class LiquidBottomBar(context: Context) : FrameLayout(context) {

    val tabBar = LiquidTabBar(context)
    val searchBubble = LiquidSearchBubble(context)

    var onTabSelected: ((Int) -> Unit)? = null
    var onSearchClick: (() -> Unit)? = null

    var backdrop: View? = null
        set(v) { field = v; tabBar.backdrop = v; searchBubble.backdrop = v }

    var dark: Boolean = false
        set(v) { field = v; tabBar.dark = v; searchBubble.dark = v }

    var accent: Int = Color.rgb(0, 122, 255)
        set(v) { field = v; tabBar.accent = v; searchBubble.accent = v }

    var showSearch: Boolean = true
        set(v) { field = v; searchBubble.visibility = if (v) VISIBLE else GONE; requestLayout() }

    private val side get() = dp(21f)
    private val gap get() = dp(10f)
    private val pad get() = dp(LiquidTabBar.PAD_DP)
    private var acc = 0f

    init {
        clipChildren = false
        clipToPadding = false
        addView(tabBar, LayoutParams(0, 0))
        addView(searchBubble, LayoutParams(0, 0))
        tabBar.onTabSelected = { i ->
            searchBubble.isSelectedTab = false
            onTabSelected?.invoke(i)
        }
        searchBubble.onClick = {
            val searching = !searchBubble.isSelectedTab
            searchBubble.isSelectedTab = searching
            tabBar.setSelected(if (searching) -1 else tabBar.selectedIndex.coerceAtLeast(0))
            onSearchClick?.invoke()
        }
    }

    fun setItems(items: List<TabItem>) { tabBar.items = items }

    fun selectTab(index: Int) {
        searchBubble.isSelectedTab = false
        tabBar.setSelected(index)
    }

    /** Position the bar above the system navigation area. */
    fun applyInsets(bottomInset: Int) {
        val gapBottom = max(bottomInset.toFloat(), dp(10f)) * 0.78f + dp(2f)
        val lp = (layoutParams as? FrameLayout.LayoutParams) ?: FrameLayout.LayoutParams(-1, -2)
        lp.width = ViewGroup.LayoutParams.MATCH_PARENT
        lp.height = ViewGroup.LayoutParams.WRAP_CONTENT
        lp.gravity = Gravity.BOTTOM
        lp.bottomMargin = (gapBottom - pad).toInt()
        layoutParams = lp
    }

    /** Feed scroll deltas (px, positive = content moves up / user scrolls down). */
    fun onScrollDelta(dy: Int) {
        if (dy == 0) return
        if ((acc > 0 && dy < 0) || (acc < 0 && dy > 0)) acc = 0f
        acc += dy
        if (acc > dp(18f)) { tabBar.setMinimized(true); acc = 0f }
        else if (acc < -dp(18f)) { tabBar.setMinimized(false); acc = 0f }
    }

    override fun onMeasure(widthSpec: Int, heightSpec: Int) {
        val w = MeasureSpec.getSize(widthSpec)
        val h = (dp(LiquidTabBar.BAR_HEIGHT_DP) + 2 * pad).toInt()
        val bubbleW = if (showSearch) (dp(LiquidSearchBubble.DIAMETER_DP) + 2 * pad).toInt() else 0
        val tabW = (w - 2 * side + 2 * pad - (if (showSearch) dp(LiquidSearchBubble.DIAMETER_DP) + gap else 0f)).toInt()
        tabBar.measure(MeasureSpec.makeMeasureSpec(tabW, MeasureSpec.EXACTLY), MeasureSpec.makeMeasureSpec(h, MeasureSpec.EXACTLY))
        if (showSearch) searchBubble.measure(
            MeasureSpec.makeMeasureSpec(bubbleW, MeasureSpec.EXACTLY), MeasureSpec.makeMeasureSpec(h, MeasureSpec.EXACTLY)
        )
        setMeasuredDimension(w, h)
    }

    override fun onLayout(changed: Boolean, l: Int, t: Int, r: Int, b: Int) {
        val w = r - l
        val tl = (side - pad).toInt()
        tabBar.layout(tl, 0, tl + tabBar.measuredWidth, tabBar.measuredHeight)
        if (showSearch) {
            val bl = (w - side + pad - searchBubble.measuredWidth).toInt()
            searchBubble.layout(bl, 0, bl + searchBubble.measuredWidth, searchBubble.measuredHeight)
        }
    }
}
