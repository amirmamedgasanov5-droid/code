package app.sakina.reader

import androidx.compose.ui.test.junit4.createAndroidComposeRule
import app.sakina.reader.data.*
import org.junit.Rule
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config
import java.io.File

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [34])
class DuaDumpTest {
    @get:Rule val rule = createAndroidComposeRule<MainActivity>()
    @Test fun dump() {
        rule.waitUntil(30000) { Db.ready }
        val sb = StringBuilder()
        Content.duas(Content.QURAN_CHAPTER).forEachIndexed { i, d ->
            d.blocks.filterIsInstance<DuaBlock.Verse>().forEach { v ->
                val w = Quran.words(v.sura, v.aya, false)
                val cutA = RichText.plain(DuaCut.arabic(v.sura, v.aya))
                val ru = RichText.plain(Quran.translated(Translation.Kuliev, v.sura, v.aya))
                sb.append("#$i ${v.sura}:${v.aya} | ${d.title}\nWORDS(${w.size}): ${w.mapIndexed{k,x->"$k=$x"}.joinToString(" ")}\nCUTA: $cutA\nRU: $ru\nCUTRU: ${DuaCut.translation(ru, v.sura, v.aya)}\n\n")
            }
        }
        File("/tmp/duadump.txt").writeText(sb.toString())
    }
}
