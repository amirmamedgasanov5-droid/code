package app.sakina.reader

import android.graphics.Bitmap
import android.graphics.Canvas
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.ui.test.*
import androidx.compose.ui.test.junit4.createComposeRule
import androidx.navigation.compose.rememberNavController
import app.sakina.reader.learn.*
import app.sakina.reader.ui.SakinaTheme
import androidx.test.core.app.ApplicationProvider
import org.junit.Rule
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config
import org.robolectric.annotation.GraphicsMode
import java.io.File

@RunWith(RobolectricTestRunner::class)
@GraphicsMode(GraphicsMode.Mode.NATIVE)
@Config(sdk = [34], qualifiers = "w411dp-h891dp-xxhdpi", application = android.app.Application::class)
class LearnShotsTest {
    @get:Rule val rule = createComposeRule()
    val out = File(System.getProperty("shots") ?: "/tmp/claude-0/s/734793710682/scratchpad/shots").also { it.mkdirs() }

    private fun shot(name: String, ms: Long = 700) {
        rule.mainClock.advanceTimeBy(ms)
        val v = (rule.activity() ).window.decorView
        val b = Bitmap.createBitmap(v.width.coerceAtLeast(1), v.height.coerceAtLeast(1), Bitmap.Config.ARGB_8888)
        v.draw(Canvas(b))
        File(out, "$name.png").outputStream().use { b.compress(Bitmap.CompressFormat.PNG, 100, it) }
    }
    private fun androidx.compose.ui.test.junit4.ComposeContentTestRule.activity(): android.app.Activity =
        (this as androidx.compose.ui.test.junit4.AndroidComposeTestRule<*, *>).activity as android.app.Activity

    private fun initDb(ctx: android.app.Application) {
        app.sakina.reader.data.Db.init(ctx, 1)
        var n = 0; while (!app.sakina.reader.data.Db.ready && n++ < 600) { Thread.sleep(100); org.robolectric.shadows.ShadowLooper.idleMainLooper() }
    }

    @Test fun all() {
        rule.mainClock.autoAdvance = false
        val ctx = ApplicationProvider.getApplicationContext<android.app.Application>()
        initDb(ctx); LP.init(ctx); LP.resetAll(); LP.init(ctx)
        rule.setContent { SakinaTheme(app.sakina.reader.data.ThemeMode.Light, app.sakina.reader.data.Palette.values().first()) { LearnHome(rememberNavController()) } }
        shot("01_welcome", 900)
        rule.onNodeWithText("НАЧАТЬ").performClick(); shot("02_goal", 1200)
        rule.onNodeWithText("ДАЛЬШЕ").performClick(); shot("03_path", 1500)
        for ((i, t) in listOf("Повтор", "Лиги", "Ещё", "Профиль").withIndex()) {
            rule.onAllNodesWithText(t)[0].performClick(); shot("04_tab_$t", 1400)
        }
        rule.onAllNodesWithText("Учёба")[0].performClick(); shot("05_back", 800)
    }

    @Test fun lesson() {
        rule.mainClock.autoAdvance = false
        val ctx = ApplicationProvider.getApplicationContext<android.app.Application>()
        initDb(ctx); LP.init(ctx); LP.resetAll(); LP.init(ctx); LP.chooseGoal(20)
        rule.setContent { SakinaTheme(app.sakina.reader.data.ThemeMode.Light, app.sakina.reader.data.Palette.values().first()) { LessonPlayer("a1") {} } }
        shot("10_intro", 1500)
        rule.onNodeWithText("ПОЕХАЛИ").performClick(); shot("11_q1", 900)
        rule.onAllNodes(hasClickAction()).filter(hasText("CHECK").not() and hasText("Close").not()).let { }
        shot("12_q1b", 200)
    }

    @Test fun complete() {
        rule.mainClock.autoAdvance = false
        val ctx = ApplicationProvider.getApplicationContext<android.app.Application>()
        initDb(ctx); LP.init(ctx); LP.resetAll(); LP.init(ctx); LP.chooseGoal(20)
        val r = LP.complete("a1", 0, 10, emptyList(), false)
        rule.setContent { SakinaTheme(app.sakina.reader.data.ThemeMode.Light, app.sakina.reader.data.Palette.values().first()) { LessonComplete(r, lessonById("a1"), {}) } }
        shot("20_done_a", 600); shot("20_done_b", 1800)
    }

    @Test fun steps() {
        rule.mainClock.autoAdvance = false
        val ctx = ApplicationProvider.getApplicationContext<android.app.Application>()
        initDb(ctx); LP.init(ctx); LP.resetAll(); LP.init(ctx); LP.chooseGoal(20)
        val a = Item("مَرْحَبًا", "Здравствуйте", "мархабан"); val b = Item("شُكْرًا", "Спасибо", "шукран"); val c = Item("نَعَمْ", "Да", "наам"); val d = Item("لَا", "Нет", "ля"); val e = Item("مَاءٌ", "вода", "маа")
        val sent = Item("هَذَا كِتَابٌ", "This is a book", "hādhā kitābun")
        LessonTest.steps = listOf(
            Step.Match(listOf(a, b, c, d, e).map { it.ar to it.en }, listOf(a, b, c, d, e)),
            Step.Build("Put the words in order", sent.en, sent.tr, listOf("هَذَا", "كِتَابٌ"), listOf("كِتَابٌ", "بَيْتٌ", "هَذَا"), true, sent),
            Step.Choice("Tap what you hear", null, null, "مرحبا", listOf(a.ar, b.ar, c.ar, d.ar), 0, true, a, a.tr),
            Step.Choice("What does this mean?", a.ar, null, a.speak, listOf("Здравствуйте", "Спасибо", "Да", "Нет"), 0, false, a, a.tr),
        )
        rule.setContent { SakinaTheme(app.sakina.reader.data.ThemeMode.Light, app.sakina.reader.data.Palette.values().first()) { LessonPlayer("zz") {} } }
        shot("30_match", 1200)
        rule.onNodeWithText("Здравствуйте").performClick(); rule.mainClock.advanceTimeBy(200)
        shot("31_match_pick", 300)
        rule.onNodeWithText("Спасибо").performClick(); shot("32_match_wrong", 120)
        shot("33_match_after", 700)
    }

    @Test fun courseIsSound() {
        val ctx = ApplicationProvider.getApplicationContext<android.app.Application>()
        LP.init(ctx)
        app.sakina.reader.data.Db.init(ctx, 1)
        var n = 0; while (!app.sakina.reader.data.Db.ready && n++ < 600) { Thread.sleep(100); org.robolectric.shadows.ShadowLooper.idleMainLooper() }
        org.junit.Assert.assertTrue("db not ready", app.sakina.reader.data.Db.ready)
        val bad = ArrayList<String>()
        var count = 0
        for (l in allLessons) {
            if (l.kind == Kind.LINK) continue
            count++
            val p = l.pack()
            if (p.quiz.isEmpty() && p.custom == null && p.items.isEmpty()) bad += "${l.id} ${l.title}: only ${p.items.size} items"
            if (p.custom == null && p.items.map { it.key }.distinct().size != p.items.size && p.quiz.isEmpty()) bad += "${l.id}: duplicate keys"
            p.items.forEach { if ((Regex("[A-Za-z]{3,}").containsMatchIn(it.en.replace("th в английском think","").replace("th в английском this","")))) bad += "${l.id}: English meaning '${it.en}'" }
            repeat(3) {
                val st = Exercises.build(l, p, ttsOk = true)
                if (st.size < 3) bad += "${l.id}: only ${st.size} steps"
                for (s in st) when (s) {
                    is Step.Choice -> { if (s.options.distinct().size != s.options.size) bad += "${l.id}: dup options ${s.options}"; if (s.answer !in s.options.indices) bad += "${l.id}: bad answer" }
                    is Step.Build -> if (!s.bank.containsAll(s.target)) bad += "${l.id}: bank lacks target"
                    is Step.Match -> if (s.pairs.map { it.second }.distinct().size != s.pairs.size) bad += "${l.id}: dup match meanings ${s.pairs.map { it.second }}"
                    else -> {}
                }
            }
        }
        java.io.File(out, "course.txt").writeText("exercise lessons: $count, link lessons: ${allLessons.size - count}\n" + courses.joinToString("\n") { "COURSE ${it.title}: ${it.exercises.size} exercise, ${it.lessons.size} total" } + "\n" + allUnits.joinToString("\n") { "${it.title}: ${it.lessons.size}" } + "\n\nPROBLEMS:\n" + bad.joinToString("\n"))
        org.junit.Assert.assertTrue(bad.take(30).joinToString("\n"), bad.isEmpty())
    }

    @Test fun matchFinishesAndNinja() {
        rule.mainClock.autoAdvance = false
        val ctx = ApplicationProvider.getApplicationContext<android.app.Application>()
        initDb(ctx); LP.init(ctx); LP.resetAll(); LP.init(ctx); LP.chooseGoal(20)
        val its = listOf("مَرْحَبًا" to "Здравствуйте", "شُكْرًا" to "Спасибо", "نَعَمْ" to "Да", "لَا" to "Нет", "مَاءٌ" to "вода", "بَيْتٌ" to "дом", "كِتَابٌ" to "книга").map { Item(it.first, it.second) }
        LessonTest.steps = listOf(Step.Match(its.take(4).map { it.ar to it.en }, its.take(4)), Step.Ninja(its.take(2), its.drop(2).take(4), its.associate { it.ar to it.en }))
        rule.setContent { SakinaTheme(app.sakina.reader.data.ThemeMode.Light, app.sakina.reader.data.Palette.values().first()) { LessonPlayer("zz") {} } }
        rule.mainClock.advanceTimeBy(800)
        for (it in its.take(4)) { rule.onNodeWithText(it.ar).performClick(); rule.mainClock.advanceTimeBy(100); rule.onNodeWithText(it.en).performClick(); rule.mainClock.advanceTimeBy(500) }
        rule.mainClock.advanceTimeBy(1500)
        rule.onNodeWithText("ДАЛЬШЕ").assertExists()
        shot("40_match_done", 100)
        rule.onNodeWithText("ДАЛЬШЕ").performClick(); rule.mainClock.advanceTimeBy(1800)
        shot("41_ninja", 1500)
    }

    @Test fun picker() {
        rule.mainClock.autoAdvance = false
        val ctx = ApplicationProvider.getApplicationContext<android.app.Application>()
        initDb(ctx); LP.init(ctx); LP.resetAll(); LP.init(ctx); LP.chooseGoal(20)
        rule.setContent { SakinaTheme(app.sakina.reader.data.ThemeMode.Light, app.sakina.reader.data.Palette.values().first()) { LearnHome(rememberNavController()) } }
        rule.mainClock.advanceTimeBy(800)
        rule.onNodeWithText("Арабский язык").performClick(); shot("50_picker", 1200)
        rule.onNodeWithText("Коран").performClick(); shot("51_quran", 1500)
    }

    @Test fun dump() {
        val ctx = ApplicationProvider.getApplicationContext<android.app.Application>()
        initDb(ctx); LP.init(ctx)
        val sb = StringBuilder()
        for (id in listOf("hf1_5a", "hf1_5b", "fh10_1a", "du1.2", "nw1.3", "av2.1", "fqa_2", "aq9_1")) {
            val l = lessonById(id) ?: run { sb.append("NO $id\n"); null } ?: continue
            sb.append("=== $id ${l.title}\n")
            for (st in Exercises.build(l, l.pack(), ttsOk = false)) when (st) {
                is Step.Intro -> sb.append("INTRO ${st.items.map { it.ar + ' ' + it.en.take(60) }}\n")
                is Step.Choice -> sb.append("CHOICE ${st.title} | ${st.promptAr ?: st.promptText} -> ${st.options} ans=${st.answer}\n")
                is Step.Build -> sb.append("BUILD ${st.prompt} ${st.target}\n")
                is Step.Match -> sb.append("MATCH ${st.pairs}\n")
                is Step.Ninja -> sb.append("NINJA\n")
            }
        }
        java.io.File(out, "dump.txt").writeText(sb.toString())
    }

    @Test fun hadithShot() {
        LessonTest.steps = null
        rule.mainClock.autoAdvance = false
        val ctx = ApplicationProvider.getApplicationContext<android.app.Application>()
        initDb(ctx); LP.init(ctx); LP.resetAll(); LP.init(ctx); LP.chooseGoal(20)
        rule.setContent { SakinaTheme(app.sakina.reader.data.ThemeMode.Light, app.sakina.reader.data.Palette.values().first()) { LessonPlayer("hf1_5a") {} } }
        shot("60_hadith_intro", 1500)
        rule.onNodeWithText("ПОЕХАЛИ").performClick(); shot("61_hadith_q1", 900)
    }
}
