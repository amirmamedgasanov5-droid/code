package app.sakina.reader

import app.sakina.reader.ui.cleanMarks
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Test

class CleanMarksTest {
    @Test fun stripsRoundedZeroAndComma() {
        val s = "فَلَمَّا عَتَوْا۟ عَن مَّا نُهُوا۟، ۝"
        val out = cleanMarks(s)
        assertFalse(out.any { it == '۟' || it == '۝' || it == '،' })
        assertEquals("فَلَمَّا عَتَوْا عَن مَّا نُهُوا, ", out)
    }
}
