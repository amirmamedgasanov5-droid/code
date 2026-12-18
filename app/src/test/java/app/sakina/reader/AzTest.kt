package app.sakina.reader

import androidx.test.core.app.ApplicationProvider
import app.sakina.reader.ui.AzStrings
import app.sakina.reader.ui.UiLang
import app.sakina.reader.ui.tr
import org.junit.Assert.assertEquals
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [34])
class AzTest {
    @Test fun dictionary() {
        AzStrings.load(ApplicationProvider.getApplicationContext())
        UiLang.code = "az"
        assertEquals("Əlfəcinlər", tr("Закладки"))
        assertEquals("Namaz bələdçisi", tr("Руководство по намазу"))
        assertEquals("Surə 36", tr("Сура 36"))
        assertEquals("Yuxudan oyananda", AzStrings.data("krepost_chapters_short|0"))
        UiLang.code = "ru"
        assertEquals("Закладки", tr("Закладки"))
    }
}
