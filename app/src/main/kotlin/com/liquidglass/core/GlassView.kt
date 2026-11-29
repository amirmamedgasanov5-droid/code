package com.liquidglass.core

import android.content.Context
import android.graphics.Canvas
import android.graphics.RectF
import android.view.View
import android.view.ViewTreeObserver

/**
 * Base class of every glass widget: owns the [GlassPainter]s, keeps the backdrop binding alive
 * and re-renders whenever the content behind the glass changes or the widget moves relative to it.
 */
open class GlassView(context: Context) : View(context) {

    /** The view whose pixels are refracted. Must NOT contain this widget. */
    var backdrop: View? = null
        set(v) {
            if (field === v) return
            unbind()
            field = v
            if (isAttachedToWindow) bind()
            invalidate()
        }

    /** Light / dark appearance of the material. */
    var dark: Boolean = false
        set(v) {
            if (field == v) return
            field = v
            onDarkChanged(v)
            invalidate()
        }

    protected open fun onDarkChanged(dark: Boolean) {}

    private val painters = ArrayList<GlassPainter>(3)

    /** Painter of a layer, to refract already rendered glass of that layer. */
    protected fun painter(layer: Int): GlassPainter {
        while (painters.size <= layer) painters.add(GlassPainter())
        return painters[layer]
    }
    private val lastLoc = IntArray(2) { Int.MIN_VALUE }
    private val tmpLoc = IntArray(2)
    private var bound = false

    protected fun drawGlass(
        canvas: Canvas,
        layer: Int,
        rect: RectF,
        radius: Float,
        style: GlassStyle,
        press: Float = 0f,
        refraction: Float = 1f,
        highlight: Float = 1f,
        touchX: Float = Float.NaN,
        touchY: Float = Float.NaN,
        touchAmt: Float = 0f,
        underlay: ((Canvas) -> Unit)? = null,
    ) {
        while (painters.size <= layer) painters.add(GlassPainter())
        painters[layer].draw(
            canvas, this, backdrop, rect, radius, style, press, refraction, highlight, touchX, touchY, touchAmt, underlay
        )
    }

    // The widget may be moved by a scrolling parent or an animation without being re-recorded:
    // watch its window position and re-render the refraction when it changes.
    private val scrollListener = ViewTreeObserver.OnScrollChangedListener { checkMoved() }
    private val preDraw = ViewTreeObserver.OnPreDrawListener { checkMoved(); true }

    private fun checkMoved() {
        getLocationInWindow(tmpLoc)
        if (tmpLoc[0] != lastLoc[0] || tmpLoc[1] != lastLoc[1]) {
            lastLoc[0] = tmpLoc[0]; lastLoc[1] = tmpLoc[1]
            invalidate()
        }
    }

    private fun bind() {
        if (bound) return
        bound = true
        (backdrop as? BackdropLayout)?.register(this)
        viewTreeObserver.addOnScrollChangedListener(scrollListener)
        viewTreeObserver.addOnPreDrawListener(preDraw)
    }

    private fun unbind() {
        if (!bound) return
        bound = false
        (backdrop as? BackdropLayout)?.unregister(this)
        val vto = viewTreeObserver
        if (vto.isAlive) {
            vto.removeOnScrollChangedListener(scrollListener)
            vto.removeOnPreDrawListener(preDraw)
        }
    }

    override fun onAttachedToWindow() { super.onAttachedToWindow(); bind() }
    override fun onDetachedFromWindow() { unbind(); super.onDetachedFromWindow() }
}
