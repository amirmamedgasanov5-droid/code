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
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.ui.unit.dp
import androidx.compose.runtime.LaunchedEffect
import app.sakina.reader.ui.SakinaTheme
import app.sakina.reader.screens.AppNav

class MainActivity : ComponentActivity() {
    private var resumedAt = 0L

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        runCatching {
            if (Build.VERSION.SDK_INT >= 30) {
                val sp = getSharedPreferences("sakina_exit", 0)
                val am = getSystemService(ACTIVITY_SERVICE) as android.app.ActivityManager
                val last = am.getHistoricalProcessExitReasons(packageName, 0, 5).firstOrNull {
                    it.reason in setOf(android.app.ApplicationExitInfo.REASON_CRASH, android.app.ApplicationExitInfo.REASON_CRASH_NATIVE, android.app.ApplicationExitInfo.REASON_ANR, android.app.ApplicationExitInfo.REASON_INITIALIZATION_FAILURE, android.app.ApplicationExitInfo.REASON_SIGNALED)
                }
                if (last != null && last.timestamp > sp.getLong("seen", 0L)) {
                    sp.edit().putLong("seen", last.timestamp).apply()
                    val f0 = java.io.File(filesDir, "last_crash.txt")
                    if (!f0.exists()) f0.writeText("Причина закрытия: reason=${last.reason} status=${last.status}\n${last.description ?: ""}\nSDK ${Build.VERSION.SDK_INT}, ${Build.MANUFACTURER} ${Build.MODEL}")
                }
            }
        }
        runCatching {
            val f = java.io.File(filesDir, "last_crash.txt")
            if (f.exists()) {
                val txt = f.readText(); f.delete()
                android.app.AlertDialog.Builder(this)
                    .setTitle("Приложение закрылось с ошибкой")
                    .setMessage(txt.take(3000))
                    .setPositiveButton("Копировать") { _, _ ->
                        (getSystemService(CLIPBOARD_SERVICE) as android.content.ClipboardManager).setPrimaryClip(android.content.ClipData.newPlainText("crash", txt))
                    }
                    .setNegativeButton("Закрыть", null).show()
            }
        }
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
                    if (!app.sakina.reader.data.Db.ready) StartupSkeleton() else if (chosen) AppNav(container) else app.sakina.reader.screens.LanguageScreen(prefs) { chosen = true }
                    app.sakina.reader.screens.BroadcastOverlay()
                    if (chosen && app.sakina.reader.data.Db.ready) app.sakina.reader.screens.CloudHost()
                    if (chosen && app.sakina.reader.data.Db.ready && app.sakina.reader.data.Cloud.available && !app.sakina.reader.data.Cloud.signedIn) app.sakina.reader.screens.AuthGate()
                    if (chosen && app.sakina.reader.data.Db.ready) SakinOverlay(prefs)
                    if (chosen && app.sakina.reader.data.Db.ready) app.sakina.reader.screens.WhatsNewDialog(runCatching { packageManager.getPackageInfo(packageName, 0).versionName }.getOrNull() ?: "")
                }
            }
        }
    }

    override fun onResume() {
        super.onResume()
        resumedAt = System.currentTimeMillis()
    }

    override fun onStop() {
        super.onStop()
        runCatching { app.sakina.reader.data.Cloud.flush() }
    }

    override fun onPause() {
        super.onPause()
        if (resumedAt > 0) {
            (application as SakinaApp).container.prefs.addSeconds((System.currentTimeMillis() - resumedAt) / 1000)
            runCatching { SakinWidget.refresh(applicationContext) }
            resumedAt = 0
        }
    }
}

/** Shown only while the data file is unpacked for the first time after an install or update. */
@androidx.compose.runtime.Composable
private fun StartupSkeleton() {
    androidx.compose.foundation.layout.Column(androidx.compose.ui.Modifier.fillMaxSize().background(androidx.compose.material3.MaterialTheme.colorScheme.background).statusBarsPadding()) {
        app.sakina.reader.ui.SkeletonBox(androidx.compose.ui.Modifier.fillMaxWidth().height(64.dp), androidx.compose.foundation.shape.RoundedCornerShape(0.dp))
        androidx.compose.foundation.layout.Spacer(androidx.compose.ui.Modifier.height(16.dp))
        app.sakina.reader.ui.SkeletonBox(androidx.compose.ui.Modifier.padding(horizontal = 16.dp).fillMaxWidth().height(120.dp), androidx.compose.foundation.shape.RoundedCornerShape(20.dp))
        app.sakina.reader.ui.SkeletonList(6)
    }
}
