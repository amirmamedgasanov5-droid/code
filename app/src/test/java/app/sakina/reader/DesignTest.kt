package app.sakina.reader

import android.graphics.Bitmap
import android.graphics.Canvas
import androidx.compose.ui.test.junit4.createComposeRule
import androidx.navigation.compose.rememberNavController
import org.junit.Rule
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config
import org.robolectric.annotation.GraphicsMode
import androidx.compose.ui.platform.LocalView
import androidx.compose.runtime.*
import androidx.compose.ui.test.*
import java.io.File
import androidx.activity.compose.setContent

@RunWith(RobolectricTestRunner::class)
@GraphicsMode(GraphicsMode.Mode.NATIVE)
@Config(sdk = [34], qualifiers = "w411dp-h891dp-xxhdpi")
class DesignTest {
    @get:Rule val rule = androidx.compose.ui.test.junit4.createAndroidComposeRule<MainActivity>()
    val out = File("/tmp/shots/d").also { it.mkdirs() }
    @Test fun run() {
        var view: android.view.View? = null; var pg: () -> Unit = {}
        rule.activity.runOnUiThread { rule.activity.setContent {
            view = LocalView.current
            app.sakina.reader.ui.SakinaTheme(app.sakina.reader.data.ThemeMode.Light, app.sakina.reader.data.Palette.Gold) {
                val nav = rememberNavController()
                var page by remember { mutableIntStateOf(0) }; androidx.compose.runtime.SideEffect { pg = { page = 1 } }
                if (page == 0) app.sakina.reader.screens.TasbihScreen(nav) else androidx.compose.foundation.layout.Box(androidx.compose.ui.Modifier) { app.sakina.reader.screens.LetterCard(null, "Амир", {}, {}) }
            }
        } }
        rule.waitForIdle(); Thread.sleep(800)
        fun snap(n: String) { val v = view!!; val b = Bitmap.createBitmap(v.width, v.height, Bitmap.Config.ARGB_8888); v.draw(Canvas(b)); File(out, "$n.png").outputStream().use { b.compress(Bitmap.CompressFormat.PNG, 100, it) } }
        snap("tasbih")
        rule.runOnUiThread { pg() }; rule.waitForIdle(); Thread.sleep(600); snap("letter")

    }
}
