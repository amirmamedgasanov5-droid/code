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
        for ((su, ay) in listOf(2 to 250, 3 to 9, 3 to 16, 5 to 114, 7 to 47, 7 to 89, 7 to 126, 14 to 38, 25 to 65, 25 to 66, 20 to 28, 25 to 74, 46 to 15, 59 to 10, 66 to 8, 66 to 11, 2 to 286, 3 to 194, 7 to 23, 14 to 41)) {
            val w = Quran.words(su, ay, false)
            val ru = RichText.plain(Quran.translated(Translation.Kuliev, su, ay))
            sb.append("#$su:$ay WORDS(${w.size}): ${w.mapIndexed{k,x->"$k=$x"}.joinToString(" ")}\nRU: $ru\n\n")
        }
        File("/tmp/duadump.txt").writeText(sb.toString())
    }
}
