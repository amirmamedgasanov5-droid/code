package com.liquidglass.core

import android.content.Context
import android.util.TypedValue
import android.view.View

fun Context.dp(v: Float): Float = v * resources.displayMetrics.density
fun Context.dp(v: Int): Int = (v * resources.displayMetrics.density + 0.5f).toInt()
fun Context.sp(v: Float): Float =
    TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, v, resources.displayMetrics)

fun View.dp(v: Float): Float = context.dp(v)
fun View.dp(v: Int): Int = context.dp(v)
fun View.sp(v: Float): Float = context.sp(v)

fun lerp(a: Float, b: Float, t: Float): Float = a + (b - a) * t

fun lerpColor(a: Int, b: Int, t: Float): Int {
    val u = t.coerceIn(0f, 1f)
    fun ch(x: Int, y: Int) = (x + (y - x) * u).toInt()
    return android.graphics.Color.argb(
        ch(android.graphics.Color.alpha(a), android.graphics.Color.alpha(b)),
        ch(android.graphics.Color.red(a), android.graphics.Color.red(b)),
        ch(android.graphics.Color.green(a), android.graphics.Color.green(b)),
        ch(android.graphics.Color.blue(a), android.graphics.Color.blue(b)),
    )
}
