package app.sakina.reader

import android.Manifest
import android.os.Build
import android.os.Bundle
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
            SakinaTheme(prefs.themeMode, prefs.palette) { AppNav(container) }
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
            resumedAt = 0
        }
    }
}
