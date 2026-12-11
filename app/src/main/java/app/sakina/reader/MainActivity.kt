package app.sakina.reader

import android.Manifest
import android.os.Build
import android.os.Bundle
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import android.view.WindowManager
import androidx.activity.ComponentActivity
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.runtime.LaunchedEffect
import app.sakina.reader.ui.SakinaTheme
import app.sakina.reader.screens.AppNav

class MainActivity : ComponentActivity() {
    private var resumedAt = 0L

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        val container = (application as SakinaApp).container
        setContent {
            val prefs = container.prefs
            val ask = rememberLauncherForActivityResult(ActivityResultContracts.RequestPermission()) { }
            LaunchedEffect(Unit) {
                if (Build.VERSION.SDK_INT >= 33) ask.launch(Manifest.permission.POST_NOTIFICATIONS)
            }
            LaunchedEffect(prefs.keepScreenOn) {
                if (prefs.keepScreenOn) window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                else window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
            }
            SakinaTheme(prefs.themeMode, prefs.palette) {
                var chosen by remember { mutableStateOf(prefs.language.isNotEmpty()) }
                val appCtx = this@MainActivity.applicationContext
                LaunchedEffect(chosen) {
                    if (chosen) {
                        val a = kotlinx.coroutines.withContext(kotlinx.coroutines.Dispatchers.IO) { app.sakina.reader.screens.Broadcast.fetch() }
                        if (a != null && !app.sakina.reader.screens.Broadcast.seen(appCtx, a.id) && app.sakina.reader.screens.Broadcast.pending == null) app.sakina.reader.screens.Broadcast.pending = a
                    }
                }
                androidx.compose.foundation.layout.Box {
                    if (chosen) AppNav(container) else app.sakina.reader.screens.LanguageScreen(prefs) { chosen = true }
                    app.sakina.reader.screens.BroadcastOverlay()
                }
            }
        }
    }

    override fun onResume() {
        super.onResume()
        resumedAt = System.currentTimeMillis()
    }

    override fun onPause() {
        super.onPause()
        if (resumedAt > 0) {
            (application as SakinaApp).container.prefs.addSeconds((System.currentTimeMillis() - resumedAt) / 1000)
            SakinWidget.refresh(applicationContext)
            resumedAt = 0
        }
    }
}
