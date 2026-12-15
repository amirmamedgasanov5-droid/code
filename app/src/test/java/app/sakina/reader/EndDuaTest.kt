package app.sakina.reader

import android.graphics.Bitmap
import androidx.activity.compose.setContent
import androidx.compose.ui.test.junit4.createAndroidComposeRule
import app.sakina.reader.data.Palette
import app.sakina.reader.data.ThemeMode
import app.sakina.reader.screens.EndDuaCard
import app.sakina.reader.ui.SakinaTheme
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
class EndDuaTest {
    @get:Rule val rule = createAndroidComposeRule<MainActivity>()
    @Test fun shot() {
        rule.mainClock.autoAdvance = false
        rule.runOnUiThread { rule.activity.setContent { SakinaTheme(ThemeMode.Light, Palette.Green) { EndDuaCard() } } }
        rule.mainClock.advanceTimeBy(800)
        val v = rule.activity.window.decorView
        val b = Bitmap.createBitmap(v.width.coerceAtLeast(1), v.height.coerceAtLeast(1), Bitmap.Config.ARGB_8888)
        v.draw(android.graphics.Canvas(b))
        File("/tmp/shots").mkdirs(); File("/tmp/shots/enddua.png").outputStream().use { b.compress(Bitmap.CompressFormat.PNG, 100, it) }
    }
}
