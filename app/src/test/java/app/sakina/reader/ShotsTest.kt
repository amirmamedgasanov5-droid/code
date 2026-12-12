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
class ShotsTest {
    @get:Rule val rule = createAndroidComposeRule<MainActivity>()
    val out = File(System.getProperty("shots") ?: "/tmp/shots").also { it.mkdirs() }

    fun shot(name: String) {
        rule.waitForIdle()
        val v = rule.activity.window.decorView
        val b = Bitmap.createBitmap(v.width.coerceAtLeast(1), v.height.coerceAtLeast(1), Bitmap.Config.ARGB_8888)
        v.draw(Canvas(b))
        File(out, "$name.png").outputStream().use { b.compress(Bitmap.CompressFormat.PNG, 100, it) }
    }

    fun txt(name: String) { runCatching { File(out, "$name.txt").writeText(rule.onRoot(useUnmergedTree = true).printToString(200)) } }
    fun click(t: String): Boolean = runCatching {
        rule.onAllNodesWithText(t, substring = false, useUnmergedTree = true).onFirst().performClick(); rule.waitForIdle(); true
    }.getOrDefault(false)
    fun back() { rule.activity.onBackPressedDispatcher.onBackPressed(); rule.waitForIdle() }
    fun step(name: String, vararg c: String) { for (x in c) click(x); Thread.sleep(600); rule.waitForIdle(); shot(name); txt(name) }

    @Test fun tour() {
        rule.waitUntil(30000) { app.sakina.reader.data.Db.ready }
        shot("00_lang"); click("Русский"); Thread.sleep(800); rule.waitForIdle()
        shot("01_first"); txt("01_first")
        click("Понятно"); Thread.sleep(500); shot("02_home"); txt("02_home")
        step("03_quran", "Коран")
        step("04_fatiha", "Аль-Фатиха")
        back(); back()
        step("05_morning", "Утром")
        back()
        step("06_hadiths", "Хадисы")
        step("07_hadith1", "1")
        back(); back()
        step("08_library", "Библиотека")
        back()
        step("09_names", "Имена")
        back()
        step("10_calendar", "Календарь")
        back()
        step("11_quiz", "Викторина")
    }
}
