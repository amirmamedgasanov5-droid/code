package app.sakina.reader

import androidx.test.core.app.ApplicationProvider
import app.sakina.reader.learn.*
import app.sakina.reader.ui.UiLang
import app.sakina.reader.ui.tr
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config
import java.io.File

/** Проверка перевода: что из уроков в азербайджанском режиме всё ещё по-русски. */
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [34], application = android.app.Application::class)
class I18nCoverageTest {
    private val cyr = Regex("[А-Яа-яЁё]")
    @Test fun azCoverage() {
        val ctx = ApplicationProvider.getApplicationContext<android.app.Application>()
        LP.init(ctx)
        app.sakina.reader.data.Db.init(ctx, 1)
        var n = 0; while (!app.sakina.reader.data.Db.ready && n++ < 600) { Thread.sleep(100); org.robolectric.shadows.ShadowLooper.idleMainLooper() }
        UiLang.code = "az"; UiLang.lang = "az"
        val left = LinkedHashMap<String, Int>()
        var total = 0; var ru = 0
        fun chk(s: String) { if (s.isBlank()) return; total++; val t = tr(s); if (cyr.containsMatchIn(t)) { ru++; left.merge(s, 1) { a, b -> a + b } } }
        for (l in allLessons) {
            chk(l.title)
            if (l.kind == Kind.LINK) continue
            val p = l.pack()
            p.tip?.let { chk(it) }
            p.items.forEach { chk(it.en); chk(it.tr) }
            p.quiz.forEach { chk(it.first); chk(it.second) }
        }
        for (u in allUnits) { chk(u.title); chk(u.subtitle) }
        val top = left.entries.sortedByDescending { it.value }
        File("/tmp/claude-0/s/734793710682/scratchpad/az_left.txt").writeText("total=$total russian_left=$ru unique=${left.size}\n" + top.joinToString("\n") { "${it.value}\t${it.key}" })
        val sample = listOf("К повтору: 5", "Уровень 3", "Зона повышения: первые 4", "Хадис 12", "Загрузка 40%")
        File("/tmp/claude-0/s/734793710682/scratchpad/az_samples.txt").writeText(sample.joinToString("\n") { "$it => ${tr(it)}" } + "\n" + tr("\u200Bмархабан") + " " + tr("\u200Bба") + " " + tr("\u200Bахлян ва сахлян"))
    }
}
