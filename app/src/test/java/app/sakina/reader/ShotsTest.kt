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

    @Test fun tour() {
        rule.waitUntil(30000) { app.sakina.reader.data.Db.ready }
        click("Русский"); Thread.sleep(800); rule.waitForIdle()
        click("Понятно"); Thread.sleep(500)
        prefs.setShowTafsir(false)
        shot("a_home"); swipe(4, "a_homescroll", 0.3f)
        tab("Главная")
        // Quran list + tajweed reader
        tab("Коран"); shot("b_suras"); click("Аль-Фатиха"); Thread.sleep(500); shot("b_fatiha"); txt("b_fatiha")
        back(); click("Аль-Бакара"); Thread.sleep(600); shot("b_baqara"); swipe(6, "b_baqara_s", 0.25f); txt("b_baqara")
        prefs.setShowTafsir(true); back(); click("Аль-Фатиха"); Thread.sleep(500); shot("b_tafsir")
        back()
        // azkar morning
        tab("Главная"); click("Азкары утром"); Thread.sleep(700); shot("c_morning"); txt("c_morning")
        tapCenter(3, "c_tap"); swipe(3, "c_morn_s", 0.25f)
        back(); tab("Главная"); click("Азкары вечером"); Thread.sleep(600); shot("c_evening")
        back(); tab("Азкары"); shot("c_azkartab"); txt("c_azkartab")
        // hadith
        tab("Хадис"); click("Сорок хадисов ан-Навави"); Thread.sleep(500); shot("d_h40"); txt("d_h40")
        click("1"); Thread.sleep(600); shot("d_h1"); txt("d_h1"); swipe(2, "d_h1s", 0.3f)
        // names
        tab("Имена"); shot("e_names"); click("Аль-Аввал"); Thread.sleep(600); shot("e_name1"); txt("e_name1")
        // library & selections via home
        tab("Главная"); click("Библиотека"); Thread.sleep(700); shot("f_library"); txt("f_library")
        tab("Главная"); click("Красивое чтение"); Thread.sleep(700); shot("f_selections"); txt("f_selections")
        tab("Главная"); click("Календарь"); Thread.sleep(600); shot("g_calendar")
        tab("Главная"); click("Своя карточка"); Thread.sleep(600); shot("g_card"); txt("g_card")
        tab("Главная"); click("Мудрость"); Thread.sleep(600); shot("g_wisdom")
        tab("Главная"); click("Викторина"); Thread.sleep(500); shot("g_quiz"); click("Начать"); Thread.sleep(600); shot("g_quiz2")
        // dark
        prefs.setThemeMode(app.sakina.reader.data.ThemeMode.Dark)
        rule.waitForIdle(); Thread.sleep(500)
        tab("Главная"); shot("h_dark_home"); tab("Коран"); click("Аль-Фатиха"); Thread.sleep(500); shot("h_dark_fatiha")
    }
}
