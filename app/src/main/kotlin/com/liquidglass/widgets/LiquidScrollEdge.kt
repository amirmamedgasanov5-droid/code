package com.liquidglass.widgets

import android.content.Context
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.RenderEffect
import android.graphics.RenderNode
import android.graphics.RuntimeShader
import android.view.View
import com.liquidglass.core.GlassView
import com.liquidglass.core.dp

/**
 * iOS 26 "scroll edge effect": a progressive (variable-radius) blur + soft veil that fades in at
 * the top edge of scrolling content so bars/titles stay legible. 20-tap golden-angle blur whose
 * radius follows a smooth mask from the edge to [extent].
 */
class LiquidScrollEdge(context: Context) : GlassView(context) {

    companion object {
        private const val AGSL = """
uniform shader content;
uniform float2 uSize;
uniform float  uMaxR;
uniform float  uStrength;
uniform float4 uFade;

half4 main(float2 frag) {
    float t = clamp(frag.y / uSize.y, 0.0, 1.0);
    float m = 1.0 - t;
    m = m * m * (3.0 - 2.0 * m);
    float r = uMaxR * m * uStrength;
    float2 hi = uSize - float2(1.0);
    half3 acc = half3(0.0);
    for (int i = 0; i < 20; i++) {
        float fi = float(i);
        float a = fi * 2.39996;
        float rr = sqrt((fi + 0.5) / 20.0) * r;
        float2 q = clamp(frag + float2(cos(a), sin(a)) * rr, float2(0.0), hi);
        acc += content.eval(q).rgb;
    }
    acc = acc / 20.0;
    float3 col = mix(float3(acc), uFade.rgb, uFade.a * m * uStrength);
    float alpha = clamp(m * 1.6, 0.0, 1.0) * uStrength;
    return half4(half3(col * alpha), half(alpha));
}
"""
    }

    /** 0 = invisible (content at its resting position), 1 = fully visible. */
    var strength: Float = 0f
        set(v) { field = v.coerceIn(0f, 1f); invalidate() }

    private val node = RenderNode("ScrollEdge").apply { clipToBounds = true }
    private val shader = RuntimeShader(AGSL)
    private val hostLoc = IntArray(2)
    private val srcLoc = IntArray(2)

    override fun onDraw(canvas: Canvas) {
        val src: View = backdrop ?: return
        if (strength < 0.01f || !canvas.isHardwareAccelerated || width == 0 || height == 0) return
        getLocationInWindow(hostLoc); src.getLocationInWindow(srcLoc)
        node.setPosition(0, 0, width, height)
        val rc = node.beginRecording(width, height)
        try {
            rc.translate((srcLoc[0] - hostLoc[0]).toFloat(), (srcLoc[1] - hostLoc[1]).toFloat())
            src.draw(rc)
        } finally { node.endRecording() }

        shader.setFloatUniform("uSize", width.toFloat(), height.toFloat())
        shader.setFloatUniform("uMaxR", dp(11f))
        shader.setFloatUniform("uStrength", strength)
        val fade = if (dark) Color.BLACK else Color.WHITE
        shader.setFloatUniform("uFade", Color.red(fade) / 255f, Color.green(fade) / 255f, Color.blue(fade) / 255f, if (dark) 0.34f else 0.30f)
        node.setRenderEffect(RenderEffect.createRuntimeShaderEffect(shader, "content"))
        canvas.drawRenderNode(node)
    }
}
