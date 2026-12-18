package app.sakina.reader

import android.graphics.Bitmap
import android.graphics.Canvas
import androidx.compose.ui.test.*
import androidx.compose.ui.test.junit4.createAndroidComposeRule
import app.sakina.reader.screens.Cards
import org.junit.Rule
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config
import org.robolectric.annotation.GraphicsMode
import java.io.File

@RunWith(RobolectricTestRunner::class)
@GraphicsMode(GraphicsMode.Mode.NATIVE)
@Config(sdk = [34], qualifiers = "w411dp-h891dp-xxhdpi")
class QuranDuaShotTest {
    @get:Rule val rule = createAndroidComposeRule<MainActivity>()
    val out = File("/tmp/shots/q").also { it.mkdirs() }
    fun shot(name: String) {
        rule.mainClock.advanceTimeBy(1200); Thread.sleep(300); rule.mainClock.advanceTimeBy(800)
        val v = rule.activity.window.decorView
        val b = Bitmap.createBitmap(v.width.coerceAtLeast(1), v.height.coerceAtLeast(1), Bitmap.Config.ARGB_8888)
        v.draw(Canvas(b)); File(out, "$name.png").outputStream().use { b.compress(Bitmap.CompressFormat.PNG, 100, it) }
    }
    @Test fun run() {
        rule.mainClock.autoAdvance = false
        val t0 = System.currentTimeMillis()
        while (!app.sakina.reader.data.Db.ready && System.currentTimeMillis() - t0 < 60000) { rule.mainClock.advanceTimeBy(200); Thread.sleep(100) }
        rule.mainClock.advanceTimeBy(1000)
        for (t in listOf("Русский", "Понятно")) { runCatching { rule.onAllNodesWithText(t, useUnmergedTree = true).onFirst().performClick() }; rule.mainClock.advanceTimeBy(800); Thread.sleep(200) }
        rule.mainClock.advanceTimeBy(1500)
        rule.runOnUiThread { Cards.nav!!.navigate("azkar/134") }
        shot("list")
        rule.onAllNodesWithText("Коран, 2:286", useUnmergedTree = true)[0].performClick()
        shot("page")
        rule.onAllNodesWithText("Коран, 2:286", useUnmergedTree = true)[0].assertExists()
    }
}
