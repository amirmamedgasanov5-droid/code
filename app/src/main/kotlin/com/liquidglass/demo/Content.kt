package com.liquidglass.demo

import android.content.Context
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.LinearGradient
import android.graphics.Paint
import android.graphics.Path
import android.graphics.RectF
import android.graphics.Shader
import android.graphics.Typeface
import android.view.View
import com.liquidglass.core.dp
import com.liquidglass.core.sp
import kotlin.random.Random

private val palettes = listOf(
    0xFFFF9500.toInt() to 0xFFFF2D55.toInt(),
    0xFF5E5CE6.toInt() to 0xFF0A84FF.toInt(),
    0xFF30D158.toInt() to 0xFF00B3C7.toInt(),
    0xFFFFD60A.toInt() to 0xFFFF453A.toInt(),
    0xFFBF5AF2.toInt() to 0xFFFF375F.toInt(),
    0xFF64D2FF.toInt() to 0xFF5E5CE6.toInt(),
)

/** A procedurally drawn "photo" card: rich colour + shapes so refraction has detail to bend. */
class PhotoCard(context: Context, private val seed: Int, private val title: String, private val subtitle: String, private val tall: Float = 230f) : View(context) {
    private val paint = Paint(Paint.ANTI_ALIAS_FLAG)
    private val rect = RectF()
    private val clip = Path()
    private val titlePaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        color = Color.WHITE; typeface = Typeface.create("sans-serif", Typeface.BOLD); textSize = sp(22f)
    }
    private val subPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        color = Color.argb(220, 255, 255, 255); typeface = Typeface.create("sans-serif-medium", Typeface.NORMAL); textSize = sp(14f)
    }

    override fun onMeasure(w: Int, h: Int) {
        setMeasuredDimension(MeasureSpec.getSize(w), dp(tall).toInt())
    }

    override fun onDraw(canvas: Canvas) {
        val (a, b) = palettes[seed % palettes.size]
        val r = dp(26f)
        rect.set(0f, 0f, width.toFloat(), height.toFloat())
        clip.rewind(); clip.addRoundRect(rect, r, r, Path.Direction.CW)
        canvas.save(); canvas.clipPath(clip)
        paint.shader = LinearGradient(0f, 0f, width.toFloat(), height.toFloat(), a, b, Shader.TileMode.CLAMP)
        canvas.drawRect(rect, paint); paint.shader = null
        val rnd = Random(seed * 7919)
        repeat(6) {
            paint.color = Color.argb(30 + rnd.nextInt(50), 255, 255, 255)
            canvas.drawCircle(rnd.nextFloat() * width, rnd.nextFloat() * height, dp(30f + rnd.nextInt(90)), paint)
        }
        paint.color = Color.argb(70, 0, 0, 0)
        repeat(3) {
            val x = rnd.nextFloat() * width
            canvas.drawRoundRect(x, height * 0.15f, x + dp(18f), height * 0.15f + dp(60f + rnd.nextInt(60)), dp(9f), dp(9f), paint)
        }
        paint.shader = LinearGradient(0f, height * 0.5f, 0f, height.toFloat(), 0x00000000, 0x88000000.toInt(), Shader.TileMode.CLAMP)
        canvas.drawRect(0f, height * 0.5f, width.toFloat(), height.toFloat(), paint); paint.shader = null
        canvas.restore()
        canvas.drawText(title, dp(18f), height - dp(44f), titlePaint)
        canvas.drawText(subtitle, dp(18f), height - dp(22f), subPaint)
    }
}
