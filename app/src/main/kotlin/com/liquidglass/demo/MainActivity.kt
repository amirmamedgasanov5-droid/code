package com.liquidglass.demo

import android.app.Activity
import android.graphics.Color
import android.graphics.Typeface
import android.os.Bundle
import android.view.Gravity
import android.view.View
import android.view.ViewGroup
import android.view.WindowInsets
import android.view.WindowInsetsController
import android.widget.FrameLayout
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.TextView
import com.liquidglass.core.BackdropLayout
import com.liquidglass.core.Glyph
import com.liquidglass.core.GlassView
import com.liquidglass.core.dp
import com.liquidglass.widgets.LiquidBottomBar
import com.liquidglass.widgets.LiquidGlassButton
import com.liquidglass.widgets.LiquidNavigationBar
import com.liquidglass.widgets.LiquidSegmentedControl
import com.liquidglass.widgets.LiquidSlider
import com.liquidglass.widgets.LiquidSwitch
import com.liquidglass.widgets.TabItem

/**
 * Showcase of the Liquid Glass widget set. Layering (bottom -> top):
 *   wallpaper  ->  scrolling pages (both inside [BackdropLayout])  ->  navigation bar  ->  bottom bar
 * Bars refract everything beneath them; controls inside the Settings page refract the wallpaper.
 */
class MainActivity : Activity() {

    private lateinit var root: FrameLayout
    private lateinit var backdrop: BackdropLayout
    private lateinit var wallpaper: WallpaperView
    private lateinit var nav: LiquidNavigationBar
    private lateinit var bottom: LiquidBottomBar

    private val pages = ArrayList<ScrollView>()
    private val pageContent = ArrayList<LinearLayout>()
    private val titles = listOf("Home", "Explore", "Favorites", "Settings", "Search")
    private val accents = listOf(Color.rgb(0, 122, 255), Color.rgb(255, 45, 85), Color.rgb(52, 199, 89), Color.rgb(175, 82, 222), Color.rgb(255, 149, 0))
    private var accentIdx = 0
    private val inkViews = ArrayList<TextView>()
    private val glassControls = ArrayList<GlassView>()
    private var current = 0
    private var dark = false
    private var topInset = 0
    private var bottomInset = 0

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        window.setDecorFitsSystemWindows(false)

        root = FrameLayout(this)
        backdrop = BackdropLayout(this)
        wallpaper = WallpaperView(this)
        backdrop.addView(wallpaper, FrameLayout.LayoutParams(-1, -1))

        pages += buildHome(); pages += buildExplore(); pages += buildFavorites(); pages += buildSettings(); pages += buildSearch()
        pages.forEachIndexed { i, p ->
            p.visibility = if (i == 0) View.VISIBLE else View.INVISIBLE
            p.alpha = if (i == 0) 1f else 0f
            backdrop.addView(p, FrameLayout.LayoutParams(-1, -1))
            p.setOnScrollChangeListener { _, _, y, _, oy ->
                if (i == current) {
                    nav.scrollProgress = y / dp(46f)
                    bottom.onScrollDelta(y - oy)
                }
            }
        }
        root.addView(backdrop, FrameLayout.LayoutParams(-1, -1))

        nav = LiquidNavigationBar(this).apply {
            backdrop = this@MainActivity.backdrop
            title = titles[0]
        }
        root.addView(nav, FrameLayout.LayoutParams(-1, -2, Gravity.TOP))
        nav.backButton.onClick = { bottom.selectTab(0); showPage(0) }
        nav.actions.onClick = { seg ->
            if (seg == 0) android.widget.Toast.makeText(this, "New item", android.widget.Toast.LENGTH_SHORT).show()
            else {
                accentIdx = (accentIdx + 1) % accents.size
                bottom.accent = accents[accentIdx]; nav.accent = accents[accentIdx]
            }
        }

        bottom = LiquidBottomBar(this).apply {
            backdrop = this@MainActivity.backdrop
            setItems(
                listOf(
                    TabItem("Home", Glyph.HOME), TabItem("Explore", Glyph.GRID),
                    TabItem("Favorites", Glyph.HEART), TabItem("Settings", Glyph.GEAR),
                )
            )
            onTabSelected = { showPage(it) }
            onSearchClick = { showPage(if (searchBubble.isSelectedTab) 4 else tabBar.selectedIndex.coerceAtLeast(0)) }
        }
        root.addView(bottom, FrameLayout.LayoutParams(-1, -2, Gravity.BOTTOM))
        setContentView(root)

        root.setOnApplyWindowInsetsListener { _, insets ->
            val bars = insets.getInsets(WindowInsets.Type.systemBars() or WindowInsets.Type.displayCutout())
            topInset = bars.top; bottomInset = bars.bottom
            nav.topInset = topInset
            bottom.applyInsets(bottomInset)
            pageContent.forEach {
                it.setPadding(0, (topInset + dp(44f) + dp(58f)).toInt(), 0, (bottomInset + dp(64f) + dp(70f)).toInt())
            }
            insets
        }
        applyTheme(false)
    }

    // ------------------------------------------------------------------------------------------
    private fun showPage(index: Int) {
        if (index == current) return
        val old = pages[current]; val new = pages[index]
        current = index
        nav.title = titles[index]
        nav.scrollProgress = new.scrollY / dp(46f)
        new.visibility = View.VISIBLE
        new.animate().alpha(1f).setDuration(220).start()
        old.animate().alpha(0f).setDuration(220).withEndAction { if (old !== pages[current]) old.visibility = View.INVISIBLE }.start()
        bottom.tabBar.setMinimized(false)
    }

    private fun applyTheme(d: Boolean) {
        dark = d
        wallpaper.dark = d
        nav.dark = d; bottom.dark = d
        glassControls.forEach { it.dark = d }
        val ink = if (d) Color.WHITE else Color.rgb(20, 20, 28)
        inkViews.forEach { it.setTextColor(ink) }
        window.insetsController?.setSystemBarsAppearance(
            if (d) 0 else WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS or WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS,
            WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS or WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS,
        )
    }

    // ------------------------------------------------------------------------------------------
    private fun page(): Pair<ScrollView, LinearLayout> {
        val col = LinearLayout(this).apply { orientation = LinearLayout.VERTICAL }
        val sv = ScrollView(this).apply {
            isVerticalScrollBarEnabled = false
            overScrollMode = View.OVER_SCROLL_NEVER
            clipToPadding = false
            addView(col, FrameLayout.LayoutParams(-1, -2))
        }
        pageContent += col
        return sv to col
    }

    private fun label(text: String, size: Float, bold: Boolean = false, alpha: Float = 1f): TextView =
        TextView(this).apply {
            this.text = text; textSize = size
            typeface = if (bold) Typeface.create("sans-serif", Typeface.BOLD) else Typeface.create("sans-serif-medium", Typeface.NORMAL)
            this.alpha = alpha
            inkViews += this
        }

    private fun header(text: String): TextView = label(text, 20f, true).apply {
        setPadding(dp(20), dp(18), dp(20), dp(8))
    }

    private fun LinearLayout.card(seed: Int, t: String, s: String, tall: Float = 230f) {
        addView(PhotoCard(context, seed, t, s, tall), LinearLayout.LayoutParams(-1, -2).apply {
            setMargins(dp(16), dp(7), dp(16), dp(7))
        })
    }

    private fun buildHome(): ScrollView {
        val (sv, col) = page()
        col.addView(header("Featured"))
        col.card(0, "Golden Hour", "Photography · 12 min")
        col.card(1, "Deep Blue", "Travel · 8 min")
        col.addView(header("For You"))
        col.card(2, "Northern Lights", "Nature · 5 min", 190f)
        col.card(3, "City After Rain", "Street · 9 min", 190f)
        col.card(4, "Neon Dreams", "Design · 14 min")
        col.card(5, "Glacier Walk", "Adventure · 11 min")
        return sv
    }

    private fun buildExplore(): ScrollView {
        val (sv, col) = page()
        col.addView(header("Trending"))
        for (r in 0 until 5) {
            val row = LinearLayout(this).apply { orientation = LinearLayout.HORIZONTAL }
            for (c in 0 until 2) {
                row.addView(PhotoCard(this, r * 2 + c + 1, "Collection ${r * 2 + c + 1}", "${12 + r * 3 + c} items", 180f),
                    LinearLayout.LayoutParams(0, -2, 1f).apply { setMargins(dp(if (c == 0) 16 else 6), dp(6), dp(if (c == 0) 6 else 16), dp(6)) })
            }
            col.addView(row, LinearLayout.LayoutParams(-1, -2))
        }
        return sv
    }

    private fun buildFavorites(): ScrollView {
        val (sv, col) = page()
        col.addView(header("Saved"))
        val names = listOf("Sunset Boulevard", "Mountain Echo", "Paper Planes", "Midnight Jazz", "Ocean Drive", "Velvet Sky", "Chrome Hearts", "Marble Arch", "Desert Rose", "Static Bloom")
        names.forEachIndexed { i, n ->
            val row = LinearLayout(this).apply { orientation = LinearLayout.HORIZONTAL; gravity = Gravity.CENTER_VERTICAL; setPadding(dp(20), dp(10), dp(20), dp(10)) }
            val dot = View(this).apply {
                background = android.graphics.drawable.GradientDrawable(
                    android.graphics.drawable.GradientDrawable.Orientation.TL_BR,
                    intArrayOf(Color.HSVToColor(floatArrayOf((i * 37f) % 360, 0.65f, 1f)), Color.HSVToColor(floatArrayOf((i * 37f + 40) % 360, 0.85f, 0.9f)))
                ).apply { cornerRadius = dp(14f) }
            }
            row.addView(dot, LinearLayout.LayoutParams(dp(56), dp(56)))
            val tx = LinearLayout(this).apply { orientation = LinearLayout.VERTICAL; setPadding(dp(16), 0, 0, 0) }
            tx.addView(label(n, 17f, true)); tx.addView(label("Playlist · ${10 + i * 3} songs", 14f, alpha = 0.65f))
            row.addView(tx, LinearLayout.LayoutParams(-1, -2))
            col.addView(row)
        }
        return sv
    }

    private fun buildSearch(): ScrollView {
        val (sv, col) = page()
        col.addView(header("Top results"))
        col.card(2, "Northern Lights", "Nature · 5 min", 160f)
        col.card(0, "Golden Hour", "Photography · 12 min", 160f)
        col.card(4, "Neon Dreams", "Design · 14 min", 160f)
        return sv
    }

    private fun <T : GlassView> T.reg(): T { backdrop = wallpaper; glassControls += this; return this }

    private fun buildSettings(): ScrollView {
        val (sv, col) = page()
        val m = -dp(16)  // glass widgets carry a 16dp shadow margin
        fun lp(h: Int = -2) = LinearLayout.LayoutParams(-1, h).apply { setMargins(dp(20) + m, 0, dp(20) + m, 0) }

        col.addView(header("Segmented control"))
        col.addView(LiquidSegmentedControl(this).apply {
            items = listOf("Day", "Week", "Month", "Year"); select(1, false)
        }.reg(), lp())

        col.addView(header("Toggles"))
        fun row(text: String, on: Boolean, change: ((Boolean) -> Unit)? = null) {
            val r = LinearLayout(this).apply { gravity = Gravity.CENTER_VERTICAL; setPadding(dp(20), 0, dp(20) - dp(16), 0) }
            r.addView(label(text, 17f), LinearLayout.LayoutParams(0, -2, 1f))
            r.addView(LiquidSwitch(this).apply { setChecked(on, false); onCheckedChange = change }.reg())
            col.addView(r, LinearLayout.LayoutParams(-1, -2))
        }
        row("Wi-Fi", true); row("Bluetooth", false); row("Dark appearance", false) { applyTheme(it) }

        col.addView(header("Slider"))
        col.addView(LiquidSlider(this).apply { setValue(0.62f, false) }.reg(), lp())

        col.addView(header("Buttons"))
        val buttons = LinearLayout(this).apply { gravity = Gravity.CENTER_VERTICAL; setPadding(dp(20) - dp(14), 0, dp(20) - dp(14), 0) }
        buttons.addView(LiquidGlassButton(this).apply { text = "Continue" }.reg())
        buttons.addView(LiquidGlassButton(this).apply { text = "Get Started"; kind = LiquidGlassButton.Kind.PROMINENT }.reg(),
            LinearLayout.LayoutParams(-2, -2).apply { marginStart = -dp(8) })
        col.addView(buttons)
        val buttons2 = LinearLayout(this).apply { gravity = Gravity.CENTER_VERTICAL; setPadding(dp(20) - dp(14), 0, dp(20) - dp(14), 0) }
        buttons2.addView(LiquidGlassButton(this).apply { glyphs = listOf(Glyph.HEART) }.reg())
        buttons2.addView(LiquidGlassButton(this).apply { glyphs = listOf(Glyph.PLUS, Glyph.STAR, Glyph.ELLIPSIS) }.reg(),
            LinearLayout.LayoutParams(-2, -2).apply { marginStart = -dp(8) })
        buttons2.addView(LiquidGlassButton(this).apply { text = "Search"; glyphs = listOf(Glyph.SEARCH); kind = LiquidGlassButton.Kind.PROMINENT; accent = Color.rgb(255, 59, 48) }.reg(),
            LinearLayout.LayoutParams(-2, -2).apply { marginStart = -dp(8) })
        col.addView(buttons2)

        col.addView(header("Hint"))
        col.addView(label("Switch pages with the tab bar, drag the lens, scroll to collapse it.", 15f, alpha = 0.7f).apply {
            setPadding(dp(20), 0, dp(20), dp(40))
        })
        return sv
    }
}
