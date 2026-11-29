package com.liquidglass.core

import android.graphics.BlurMaskFilter
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.Path
import android.graphics.RectF
import android.graphics.RenderEffect
import android.graphics.RenderNode
import android.graphics.RuntimeShader
import android.graphics.Shader
import android.view.View
import kotlin.math.abs
import kotlin.math.ceil
import kotlin.math.min

/**
 * Renders ONE glass shape.
 *
 * Pipeline (every frame the backdrop or the shape changes):
 *  1. the backdrop [source] is recorded into a RenderNode that is slightly larger than the shape
 *     (the margin feeds blur + refraction with real pixels instead of clamped edges),
 *  2. the node gets a RenderEffect chain  blur -> [LiquidGlassShader],
 *  3. the node is drawn at the shape position; the shader alpha is the anti-aliased SDF, so the
 *     result is an exactly shaped piece of glass,
 *  4. a soft drop shadow is drawn *outside* the shape (clipped out), like the system material.
 *
 * A widget owns one painter per glass layer (e.g. bar body + selection lens).
 */
class GlassPainter {
    private val node = RenderNode("LiquidGlass").apply { clipToBounds = true }
    private val shader = RuntimeShader(LiquidGlassShader.SOURCE)
    private val shadowPaint = Paint(Paint.ANTI_ALIAS_FLAG)
    private val fallbackPaint = Paint(Paint.ANTI_ALIAS_FLAG)
    private val shape = Path()
    private val hostLoc = IntArray(2)
    private val srcLoc = IntArray(2)
    private var shadowBlurPx = -1f
    private var lastOx = 0f
    private var lastOy = 0f
    private var hasLast = false

    /**
     * @param rect shape in [host] coordinates
     * @param press 0..1 pressed amount (only drives the shadow strength / node margin)
     * @param refraction 0..1 scale of the refraction amount (thumbs: = press progress)
     * @param highlight 0..1 scale of the specular / fresnel / inner-shadow lighting
     * @param touchX/touchY finger position in host coordinates (NaN = none) and [touchAmt] light strength
     * @param underlay drawn *beneath* the glass inside the refracted image (e.g. a switch track),
     *        receives a canvas in host coordinates
     */
    fun draw(
        canvas: Canvas,
        host: View,
        source: View?,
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
        if (rect.width() < 1f || rect.height() < 1f) return
        val d = host.resources.displayMetrics.density
        val r = min(radius, min(rect.width(), rect.height()) / 2f)

        drawShadow(canvas, rect, r, style, d, press)

        if (source == null || !canvas.isHardwareAccelerated || source.width == 0) {
            fallbackPaint.color = style.tint
            canvas.drawRoundRect(rect, r, r, fallbackPaint)
            return
        }

        val blurPx = style.blurDp * d
        val bevel = min(style.bevelDp * d, min(rect.width(), rect.height()) / 2f)
        val refract = style.amountDp * d * refraction
        val margin = ceil(blurPx * 3f + refract * 1.25f + 6f).toInt()
        val nw = ceil(rect.width()).toInt() + margin * 2
        val nh = ceil(rect.height()).toInt() + margin * 2
        val originX = rect.left - margin
        val originY = rect.top - margin

        host.getLocationInWindow(hostLoc)
        source.getLocationInWindow(srcLoc)
        val srcX = hostLoc[0] - srcLoc[0] + originX
        val srcY = hostLoc[1] - srcLoc[1] + originY

        node.setPosition(0, 0, nw, nh)
        val rc = node.beginRecording(nw, nh)
        try {
            rc.save()
            rc.translate(-srcX, -srcY)
            source.draw(rc)
            rc.restore()
            if (underlay != null) {
                rc.save()
                rc.translate(-originX, -originY)
                underlay(rc)
                rc.restore()
            }
        } finally {
            node.endRecording()
        }

        val cx = rect.centerX() - originX
        val cy = rect.centerY() - originY
        shader.setFloatUniform("uBounds", nw.toFloat(), nh.toFloat())
        shader.setFloatUniform("uCenter", cx, cy)
        shader.setFloatUniform("uHalf", rect.width() / 2f, rect.height() / 2f)
        shader.setFloatUniform("uRadius", r)
        shader.setFloatUniform("uBevel", bevel)
        shader.setFloatUniform("uAmount", refract)
        shader.setFloatUniform("uCA", style.chroma * refraction)
        shader.setFloatUniform("uSat", style.saturation)
        val t = style.tint
        shader.setFloatUniform(
            "uTint", Color.red(t) / 255f, Color.green(t) / 255f, Color.blue(t) / 255f, Color.alpha(t) / 255f
        )
        shader.setFloatUniform("uSpec", style.specular * highlight)
        shader.setFloatUniform("uShine", style.shininess)
        shader.setFloatUniform("uFres", style.fresnel * highlight)
        shader.setFloatUniform("uInner", style.innerShadow * highlight)
        shader.setFloatUniform("uRimW", style.rimWidthDp * d)
        shader.setFloatUniform("uDark", if (style.dark) 1f else 0f)
        val hasTouch = !touchX.isNaN() && !touchY.isNaN()
        shader.setFloatUniform("uTouch", if (hasTouch) touchX - originX else -9999f, if (hasTouch) touchY - originY else -9999f)
        shader.setFloatUniform("uTouchAmt", if (hasTouch) touchAmt else 0f)

        val glassEffect = RenderEffect.createRuntimeShaderEffect(shader, "content")
        node.setRenderEffect(
            if (blurPx > 0.5f) {
                RenderEffect.createChainEffect(
                    glassEffect, RenderEffect.createBlurEffect(blurPx, blurPx, Shader.TileMode.CLAMP)
                )
            } else glassEffect
        )

        lastOx = originX; lastOy = originY; hasLast = true
        canvas.save()
        canvas.translate(originX, originY)
        canvas.drawRenderNode(node)
        canvas.restore()
    }

    /** Re-draws the glass rendered by the last [draw] (no re-record, no shadow). Used to refract nested glass. */
    fun drawLast(canvas: Canvas) {
        if (!hasLast || !canvas.isHardwareAccelerated) return
        canvas.save()
        canvas.translate(lastOx, lastOy)
        canvas.drawRenderNode(node)
        canvas.restore()
    }

    private fun drawShadow(canvas: Canvas, rect: RectF, r: Float, style: GlassStyle, d: Float, press: Float) {
        if (style.shadowAlpha <= 0.001f) return
        val blur = style.shadowBlurDp * d
        if (abs(blur - shadowBlurPx) > 0.01f) {
            shadowPaint.maskFilter = BlurMaskFilter(blur, BlurMaskFilter.Blur.NORMAL)
            shadowBlurPx = blur
        }
        val a = (style.shadowAlpha * (1f + 0.35f * press)).coerceAtMost(1f)
        shadowPaint.color = Color.argb((a * 255f).toInt(), 0, 0, 0)
        shape.rewind()
        shape.addRoundRect(rect, r, r, Path.Direction.CW)
        val off = style.shadowOffsetDp * d
        canvas.save()
        canvas.clipOutPath(shape)
        canvas.drawRoundRect(
            rect.left, rect.top + off, rect.right, rect.bottom + off, r, r, shadowPaint
        )
        canvas.restore()
    }
}
