package com.liquidglass.core

import android.content.Context
import android.view.View
import android.widget.FrameLayout

/**
 * Host for everything that sits *behind* glass. Glass widgets use it as their `backdrop` and
 * are told to redraw whenever anything inside changes (scrolling, animations, new content).
 */
class BackdropLayout(context: Context) : FrameLayout(context) {
    private val targets = ArrayList<View>()

    fun register(v: View) { if (!targets.contains(v)) targets.add(v) }
    fun unregister(v: View) { targets.remove(v) }

    override fun onDescendantInvalidated(child: View, target: View) {
        super.onDescendantInvalidated(child, target)
        for (i in targets.indices) targets[i].invalidate()
    }
}
