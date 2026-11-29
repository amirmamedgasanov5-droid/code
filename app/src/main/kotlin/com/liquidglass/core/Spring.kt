package com.liquidglass.core

import android.view.View
import kotlin.math.PI
import kotlin.math.abs
import kotlin.math.min

/**
 * Critically/under-damped spring in the "response + damping ratio" parametrisation SwiftUI uses
 * (`.spring(response:dampingFraction:)`), so animations feel the same as on iOS.
 * Velocity is preserved when the target changes -> interruptible, interactive animations.
 */
class Spring(initial: Float = 0f, var response: Float = 0.4f, var damping: Float = 0.8f) {
    var value = initial
    var velocity = 0f
    var target = initial
    var epsilon = 0.0008f

    val settled: Boolean get() = abs(target - value) < epsilon && abs(velocity) < epsilon * 40f

    fun snap(v: Float) { value = v; target = v; velocity = 0f }

    fun step(dt: Float) {
        val w = (2.0 * PI / response).toFloat()
        val k = w * w
        val c = 2f * damping * w
        var left = dt
        val h = 1f / 240f
        while (left > 0f) {
            val s = min(h, left)
            val a = k * (target - value) - c * velocity
            velocity += a * s
            value += velocity * s
            left -= s
        }
    }
}

/** Drives a set of [Spring]s from the view's animation frames and invalidates the view. */
class SpringClock(private val view: View, private val onStep: (() -> Unit)? = null) {
    private val springs = ArrayList<Spring>()
    private var last = 0L
    private var running = false

    fun <T : Spring> add(s: T): T { springs.add(s); return s }

    fun kick() {
        if (!running) {
            running = true
            last = System.nanoTime()
            view.postOnAnimation(frame)
        }
        view.invalidate()
    }

    private val frame = object : Runnable {
        override fun run() {
            val now = System.nanoTime()
            val dt = ((now - last) / 1e9f).coerceIn(0f, 1f / 30f)
            last = now
            var active = false
            for (s in springs) {
                s.step(dt)
                if (s.settled) { s.value = s.target; s.velocity = 0f } else active = true
            }
            onStep?.invoke()
            view.invalidate()
            if (active) view.postOnAnimation(this) else running = false
        }
    }
}
