package app.sakina.reader

import android.graphics.Bitmap
import androidx.activity.compose.setContent
import androidx.compose.ui.test.*
import androidx.compose.ui.test.junit4.createAndroidComposeRule
import androidx.test.core.app.ApplicationProvider
import app.sakina.reader.data.CloudSync
import app.sakina.reader.data.Palette
import app.sakina.reader.data.ThemeMode
import app.sakina.reader.screens.AuthDialog
import app.sakina.reader.ui.SakinaTheme
import org.junit.Assert.*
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
class CloudSyncTest {
    @get:Rule val rule = createAndroidComposeRule<MainActivity>()

    @Test fun mergeKeepsLocalAndAddsCloud() {
        val ctx = ApplicationProvider.getApplicationContext<android.content.Context>()
        val sp = ctx.getSharedPreferences("sakina_user", 0)
        sp.edit().clear().putString("favs", "[{\"a\":1}]").putInt("goal", 7).putStringSet("done", setOf("x")).apply()
        val cloud = org.json.JSONObject().put("sakina_user", org.json.JSONObject()
            .put("favs", org.json.JSONObject().put("t", "s").put("v", "[{\"a\":1},{\"b\":2}]"))
            .put("goal", org.json.JSONObject().put("t", "i").put("v", 99))
            .put("done", org.json.JSONObject().put("t", "S").put("v", org.json.JSONArray(listOf("y"))))
            .put("newKey", org.json.JSONObject().put("t", "b").put("v", true))
            .put("deviceToken", org.json.JSONObject().put("t", "s").put("v", "zzz")))
        val changed = CloudSync.merge(ctx, CloudSync.decode(CloudSync.encode(cloud)))
        assertTrue(changed)
        assertEquals(7, sp.getInt("goal", 0))                       // локальное не затёрто
        assertEquals(setOf("x", "y"), sp.getStringSet("done", null)) // множества объединены
        assertTrue(sp.getString("favs", "")!!.contains("\"b\":2") && sp.getString("favs", "")!!.contains("\"a\":1"))
        assertTrue(sp.getBoolean("newKey", false))                   // новое из облака добавлено
        assertFalse(sp.contains("deviceToken"))                      // служебное не переносится
        // повторное слияние ничего не меняет
        assertFalse(CloudSync.merge(ctx, CloudSync.decode(CloudSync.encode(cloud))))
    }
}
