package app.sakina.reader

import android.graphics.Bitmap
import android.graphics.Canvas
import androidx.compose.ui.test.*
import androidx.compose.ui.test.junit4.createAndroidComposeRule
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
class RedesignPhoneTest {
    @get:Rule val rule = createAndroidComposeRule<MainActivity>()
    val out = File("/tmp/shots/ph").also { it.mkdirs() }
    fun shot(name: String) {
        rule.waitForIdle(); Thread.sleep(500); rule.waitForIdle()
        val v = rule.activity.window.decorView
        val b = Bitmap.createBitmap(v.width.coerceAtLeast(1), v.height.coerceAtLeast(1), Bitmap.Config.ARGB_8888)
        v.draw(Canvas(b))
        File(out, "$name.png").outputStream().use { b.compress(Bitmap.CompressFormat.PNG, 100, it) }
    }
    fun click(t: String): Boolean = runCatching {
        rule.onAllNodesWithText(t, substring = false, useUnmergedTree = true).onFirst().performClick(); rule.waitForIdle(); true
    }.getOrDefault(false)
    fun clickDesc(t: String) = runCatching { rule.onAllNodesWithContentDescription(t, useUnmergedTree = true).onFirst().performClick(); rule.waitForIdle() }

    @Test fun run() {
        rule.waitUntil(30000) { app.sakina.reader.data.Db.ready }
        click("Русский"); Thread.sleep(800); rule.waitForIdle()
        Thread.sleep(500); shot("0_letter"); click("Спасибо, начать"); Thread.sleep(4500); rule.waitForIdle()
        shot("1_home")
        clickDesc("Меню"); Thread.sleep(600); shot("2_drawer")
        runCatching { rule.onRoot().performTouchInput { swipeLeft() } }; Thread.sleep(500)
        click("Коран"); Thread.sleep(600); shot("3_quran")
        click("Поминание"); Thread.sleep(600); shot("4_azkar")
        click("Утро - Вечер"); Thread.sleep(900); shot("4b_open")
        clickDesc("Меню"); Thread.sleep(500); click("Чётки"); Thread.sleep(800); repeat(7) { click("Нажимайте на круг"); rule.onAllNodesWithText("0", useUnmergedTree = true).onFirst() }; shot("6_tasbih")
    }
}
