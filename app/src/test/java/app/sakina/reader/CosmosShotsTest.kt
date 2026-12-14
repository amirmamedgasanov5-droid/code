package app.sakina.reader

import android.graphics.Bitmap
import androidx.compose.ui.test.junit4.createAndroidComposeRule
import androidx.activity.compose.setContent
import androidx.compose.ui.test.captureToImage
import androidx.compose.ui.test.onRoot
import androidx.compose.ui.graphics.asAndroidBitmap
import androidx.navigation.compose.rememberNavController
import androidx.test.core.app.ApplicationProvider
import app.sakina.reader.screens.CosmosScreen
import app.sakina.reader.screens.Solar3DScreen
import app.sakina.reader.screens.Space3DScreen
import app.sakina.reader.screens.UniverseScreen
import app.sakina.reader.ui.SakinaTheme
import app.sakina.reader.data.Palette
import app.sakina.reader.data.ThemeMode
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
class CosmosShotsTest {
    @get:Rule val rule = createAndroidComposeRule<MainActivity>()
    private fun shot(lv: Int) {
        val c = ApplicationProvider.getApplicationContext<SakinaApp>().container
        rule.mainClock.autoAdvance = false
        rule.runOnUiThread { rule.activity.setContent { SakinaTheme(ThemeMode.Dark, Palette.Green) { CosmosScreen(c, rememberNavController(), lv) } } }
        rule.mainClock.advanceTimeBy(1500); Thread.sleep(900); rule.mainClock.advanceTimeBy(2500)
        val v = rule.activity.window.decorView
        val bmp = Bitmap.createBitmap(v.width.coerceAtLeast(1), v.height.coerceAtLeast(1), Bitmap.Config.ARGB_8888)
        v.draw(android.graphics.Canvas(bmp))
        File("/tmp/shots").mkdirs()
        File("/tmp/shots/cosmos_$lv.png").outputStream().use { bmp.compress(Bitmap.CompressFormat.PNG, 100, it) }
    }
    private fun k3(k: String) {
        rule.mainClock.autoAdvance = false
        rule.runOnUiThread { rule.activity.setContent { SakinaTheme(ThemeMode.Dark, Palette.Green) { Space3DScreen(rememberNavController(), k) } } }
        rule.mainClock.advanceTimeBy(3000)
        val v = rule.activity.window.decorView
        val bmp = Bitmap.createBitmap(v.width.coerceAtLeast(1), v.height.coerceAtLeast(1), Bitmap.Config.ARGB_8888)
        v.draw(android.graphics.Canvas(bmp))
        File("/tmp/shots/k3_$k.png").outputStream().use { bmp.compress(Bitmap.CompressFormat.PNG, 100, it) }
    }
    @Test fun kEarth() = k3("earth")
    @Test fun kGalaxy() = k3("galaxy")
    @Test fun kWeb() = k3("web")
    private fun uni(name: String, f: Int, lg: Double?) {
        val c = ApplicationProvider.getApplicationContext<SakinaApp>().container
        rule.mainClock.autoAdvance = false
        rule.runOnUiThread { rule.activity.setContent { SakinaTheme(ThemeMode.Dark, Palette.Green) { UniverseScreen(c, rememberNavController(), f, lg) } } }
        rule.mainClock.advanceTimeBy(1000); Thread.sleep(2500); rule.mainClock.advanceTimeBy(2000)
        val v = rule.activity.window.decorView
        val bmp = Bitmap.createBitmap(v.width.coerceAtLeast(1), v.height.coerceAtLeast(1), Bitmap.Config.ARGB_8888)
        v.draw(android.graphics.Canvas(bmp))
        File("/tmp/shots/u_$name.png").outputStream().use { bmp.compress(Bitmap.CompressFormat.PNG, 100, it) }
    }
    @Test fun uEarth() = uni("earth", 0, null)
    @Test fun uJupiter() = uni("jupiter", 6, null)
    @Test fun uSaturn() = uni("saturn", 7, null)
    @Test fun uSolar() = uni("solar", 2, 1.9)
    @Test fun uGalaxy() = uni("galaxy", 11, 9.2)
    @Test fun uWeb() = uni("web", 13, 13.8)
    @Test fun s3d() {
        rule.mainClock.autoAdvance = false
        rule.runOnUiThread { rule.activity.setContent { SakinaTheme(ThemeMode.Dark, Palette.Green) { Solar3DScreen(rememberNavController()) } } }
        rule.mainClock.advanceTimeBy(3000)
        val v = rule.activity.window.decorView
        val bmp = Bitmap.createBitmap(v.width.coerceAtLeast(1), v.height.coerceAtLeast(1), Bitmap.Config.ARGB_8888)
        v.draw(android.graphics.Canvas(bmp))
        File("/tmp/shots/s3d.png").outputStream().use { bmp.compress(Bitmap.CompressFormat.PNG, 100, it) }
    }
    @Test fun s1() = shot(1)
    @Test fun s4() = shot(4)
    @Test fun s5() = shot(5)
}
