package app.sakina.reader

import android.graphics.Bitmap
import android.graphics.Canvas
import androidx.compose.ui.test.junit4.createComposeRule
import androidx.navigation.compose.rememberNavController
import androidx.test.core.app.ApplicationProvider
import app.sakina.reader.ui.SakinaTheme
import org.junit.Rule
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config
import org.robolectric.annotation.GraphicsMode
import java.io.File
import androidx.compose.foundation.layout.padding
import androidx.compose.ui.unit.dp

@RunWith(RobolectricTestRunner::class)
@GraphicsMode(GraphicsMode.Mode.NATIVE)
@Config(sdk = [34], qualifiers = "w411dp-h891dp-xxhdpi", application = android.app.Application::class)
class DesignShotsTest {
    @get:Rule val rule = createComposeRule()
    val out = File("/tmp/claude-0/s/734793710682/scratchpad/shots").also { it.mkdirs() }
    private fun shot(name: String) {
        rule.mainClock.advanceTimeBy(1500)
        val v = (rule as androidx.compose.ui.test.junit4.AndroidComposeTestRule<*, *>).activity.let { (it as android.app.Activity).window.decorView }
        val b = Bitmap.createBitmap(v.width.coerceAtLeast(1), v.height.coerceAtLeast(1), Bitmap.Config.ARGB_8888)
        v.draw(Canvas(b)); File(out, "$name.png").outputStream().use { b.compress(Bitmap.CompressFormat.PNG, 100, it) }
    }
    @Test fun tasbih() {
        rule.setContent { SakinaTheme(app.sakina.reader.data.ThemeMode.Light, app.sakina.reader.data.Palette.Paper) { app.sakina.reader.screens.TasbihScreen(rememberNavController()) } }
        shot("d_tasbih")
    }
    @Test fun letter() {
        val ctx = ApplicationProvider.getApplicationContext<android.app.Application>()
        ctx.getSharedPreferences("sakina_letter", 0).edit().putString("name", "Амир").putString("seen", "").commit()
        rule.setContent { SakinaTheme(app.sakina.reader.data.ThemeMode.Light, app.sakina.reader.data.Palette.Paper) { app.sakina.reader.screens.UpdateLetter("9.9", inline = true) } }
        shot("d_letter")
    }
    @Test fun banner() {
        rule.setContent { SakinaTheme(app.sakina.reader.data.ThemeMode.Dark, app.sakina.reader.data.Palette.Rose) { androidx.compose.foundation.layout.Column(androidx.compose.ui.Modifier.padding(16.dp)) { app.sakina.reader.ui.CalligraphyBanner("بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ", "Во имя Аллаха") } } }
        shot("d_banner")
    }
}
