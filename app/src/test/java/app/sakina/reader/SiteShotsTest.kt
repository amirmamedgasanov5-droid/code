package app.sakina.reader

import android.graphics.Bitmap
import android.graphics.Canvas
import androidx.compose.ui.test.*
import androidx.compose.ui.geometry.Offset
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
class SiteShotsTest {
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
        rule.onAllNodesWithText(t, substring = false, useUnmergedTree = true).onFirst().let { n -> runCatching { n.performScrollTo() }; n.performClick() }; rule.waitForIdle(); true
    }.getOrDefault(false)
    fun back() { rule.activity.onBackPressedDispatcher.onBackPressed(); rule.waitForIdle() }
    fun step(name: String, vararg c: String) { for (x in c) click(x); Thread.sleep(600); rule.waitForIdle(); shot(name); txt(name) }

    val prefs get() = (rule.activity.application as SakinaApp).container.prefs
    fun tab(t: String) { repeat(4) { if (rule.onAllNodesWithText("Главная", useUnmergedTree = true).fetchSemanticsNodes().isEmpty()) back() }; runCatching { rule.onAllNodesWithText(t, useUnmergedTree = true).onLast().performClick() }; rule.waitForIdle(); Thread.sleep(400) }
    fun swipe(n: Int, name: String, dy: Float = 0.28f) {
        repeat(n) { k ->
            rule.onRoot().performTouchInput { swipeUp(startY = height * 0.78f, endY = height * (0.78f - dy), durationMillis = 120) }
            rule.waitForIdle(); Thread.sleep(150); shot("${name}_${k}")
        }
    }
    fun tapCenter(times: Int, name: String) {
        repeat(times) { k ->
            rule.onRoot().performTouchInput { click(Offset(width * 0.5f, height * 0.5f)) }
            rule.waitForIdle(); Thread.sleep(200); shot("${name}_${k}")
        }
    }

    @Test fun site() {
        rule.waitUntil(30000) { app.sakina.reader.data.Db.ready }
        click("Русский"); Thread.sleep(800); rule.waitForIdle()
        click("Понятно"); Thread.sleep(500)
        prefs.setShowTafsir(false)
        shot("home")
        tab("Главная"); click("Чтение с наставником"); Thread.sleep(700); shot("mentor_list")
        click("Аятов: 7"); Thread.sleep(1200); shot("mentor"); click("Дальше"); Thread.sleep(700); shot("mentor2")
        tab("Главная"); click("Руководство по намазу"); Thread.sleep(700); shot("salah")
        click("Пошагово: двухракаатный намаз"); Thread.sleep(700); repeat(3) { click("Далее"); Thread.sleep(900) }; shot("salah_ruku")
        tab("Главная"); click("Арабская грамматика"); Thread.sleep(700); shot("grammar")
        tab("Главная"); click("Личности ислама"); Thread.sleep(1200); shot("people")
        tab("Главная"); click("Понимай свой намаз"); Thread.sleep(700); shot("understand")
        click("дверь в намаз"); Thread.sleep(900); shot("lesson"); swipe(2, "lesson_s", 0.5f)
        tab("Главная"); click("Красивое чтение"); Thread.sleep(700); shot("selections")
        tab("Коран"); click("Аль-Фатиха"); Thread.sleep(800); shot("reader")
    }
}
