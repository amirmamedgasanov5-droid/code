package app.sakina.reader

import androidx.compose.ui.test.*
import androidx.compose.ui.test.junit4.createAndroidComposeRule
import app.sakina.reader.screens.Cards
import app.sakina.reader.screens.grammarAll
import app.sakina.reader.screens.teacherAll
import org.junit.Rule
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config
import org.robolectric.annotation.GraphicsMode
import java.io.File

/** Дымовой тест: открывает каждый маршрут приложения на телефоне и планшете и ловит падения. */
@RunWith(RobolectricTestRunner::class)
@GraphicsMode(GraphicsMode.Mode.NATIVE)
@Config(sdk = [34], qualifiers = "w411dp-h891dp-xxhdpi")
class SmokeRoutesTest {
    @get:Rule val rule = createAndroidComposeRule<MainActivity>()

    @Test fun allRoutes() {
        rule.mainClock.autoAdvance = false
        val t0 = System.currentTimeMillis()
        while (!app.sakina.reader.data.Db.ready && System.currentTimeMillis() - t0 < 60000) { rule.mainClock.advanceTimeBy(200); Thread.sleep(100) }
        rule.mainClock.advanceTimeBy(1000)
        for (t in listOf("Русский", "Понятно")) { runCatching { rule.onAllNodesWithText(t, useUnmergedTree = true).onFirst().performClick() }; rule.mainClock.advanceTimeBy(800); Thread.sleep(200) }
        rule.mainClock.advanceTimeBy(1500)
        val routes = buildList {
            addAll(listOf("search", "bookmarks", "tasks", "settings", "azkarMore", "azkarMine", "names", "card", "wisdom", "guide", "alphabet", "people", "permissions",
                "understand", "understand/roots", "understand/tracker", "salah", "salah/audio", "salah/steps", "salah/readings", "salah/mf", "mentor", "teacher", "grammar", "quiz",
                "hadiths", "hbooks", "calendar", "library", "sayings", "cosmos", "cosmos3d", "cosmos3d/earth", "cosmos3d/galaxy", "cosmos3d/web", "favorites", "ramadan", "selections", "books", "admin", "import"))
            addAll(listOf("reader/1/1", "reader/2/255", "reader/114/6", "mushaf/1", "mushaf/604", "immersive/1/1", "azkar/1", "azkar/16", "azkar/25", "azkar/27", "azkar/50", "name/1", "name/99",
                "daily/0", "daily/1", "prophet/0", "prophet/10", "understand/1", "salah/fajr", "salah/zuhr", "mentor/1", "mentor/112", "hadith/1", "saying/0", "saying/5"))
            teacherAll.take(4).forEach { add("teacher/${it.id}") }
            grammarAll.take(4).forEach { add("grammar/${it.id}") }
        }
        val fails = ArrayList<String>()
        val nav = Cards.nav!!
        for (r in routes) {
            try {
                rule.runOnUiThread { nav.navigate(r) }
                rule.mainClock.advanceTimeBy(700); Thread.sleep(120); rule.mainClock.advanceTimeBy(800)
                rule.runOnUiThread { nav.popBackStack() }
                rule.mainClock.advanceTimeBy(600)
            } catch (e: Throwable) {
                var c: Throwable = e; while (c.cause != null && c.cause !== c) c = c.cause!!
                fails.add("$r -> ${c.javaClass.simpleName}: ${c.message?.take(200)} @ ${c.stackTrace.firstOrNull { it.className.startsWith("app.sakina") }}")
                runCatching { rule.runOnUiThread { nav.popBackStack("home", false) } }
            }
        }
        File("/tmp/smoke.txt").writeText(fails.joinToString("\n").ifEmpty { "ALL OK (${routes.size})" })
        if (fails.isNotEmpty()) throw AssertionError(fails.joinToString("\n"))
    }

    @Test fun monkey() = runMonkey(42, 260)
    @Config(sdk = [34], qualifiers = "w1280dp-h800dp-xhdpi")
    @Test fun monkeyTablet() = runMonkey(7, 300)
    @Config(sdk = [34], qualifiers = "w411dp-h891dp-xxhdpi")
    @Test fun monkey3() = runMonkey(2026, 300)
    private fun runMonkey(seed: Long, steps: Int) {
        rule.mainClock.autoAdvance = false
        val t0 = System.currentTimeMillis()
        while (!app.sakina.reader.data.Db.ready && System.currentTimeMillis() - t0 < 60000) { rule.mainClock.advanceTimeBy(200); Thread.sleep(100) }
        rule.mainClock.advanceTimeBy(1000)
        for (t in listOf("Русский", "Понятно")) { runCatching { rule.onAllNodesWithText(t, useUnmergedTree = true).onFirst().performClick() }; rule.mainClock.advanceTimeBy(800); Thread.sleep(200) }
        val rnd = java.util.Random(seed)
        val fails = ArrayList<String>()
        var log = StringBuilder()
        repeat(steps) { step ->
            try {
                val nodes = rule.onAllNodes(hasClickAction()).fetchSemanticsNodes()
                if (nodes.isEmpty() || rnd.nextInt(7) == 0) { rule.runOnUiThread { Cards.nav?.popBackStack() }; rule.mainClock.advanceTimeBy(600) }
                else {
                    val i = rnd.nextInt(nodes.size)
                    val label = (if (nodes[i].config.contains(androidx.compose.ui.semantics.SemanticsProperties.Text)) nodes[i].config[androidx.compose.ui.semantics.SemanticsProperties.Text] else null)?.joinToString("|") { it.text }?.take(40) ?: "?"
                    log.append("$step:$label\n"); File("/tmp/monkey_progress_$seed.txt").writeText(log.toString().takeLast(600))
                    if (label.contains("Чудеса") || label.contains("3D") || label.contains("Вселенн")) { rule.runOnUiThread { Cards.nav?.popBackStack() }; return@repeat }
                    rule.onAllNodes(hasClickAction())[i].performClick()
                    rule.mainClock.advanceTimeBy(500); Thread.sleep(40); rule.mainClock.advanceTimeBy(600)
                }
            } catch (e: Throwable) {
                var c: Throwable = e; while (c.cause != null && c.cause !== c) c = c.cause!!
                fails.add("step $step -> ${c.javaClass.simpleName}: ${c.message?.take(160)} @ ${c.stackTrace.firstOrNull { it.className.startsWith("app.sakina") }}")
                if (fails.size > 6) return@repeat
                runCatching { rule.runOnUiThread { Cards.nav?.popBackStack("home", false) } }
            }
        }
        File("/tmp/monkey_$seed.txt").writeText(fails.joinToString("\n").ifEmpty { "MONKEY OK" } + "\n--\n" + log.toString().takeLast(1500))
        if (fails.isNotEmpty()) throw AssertionError(fails.joinToString("\n"))
    }
}
