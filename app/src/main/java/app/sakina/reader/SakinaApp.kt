package app.sakina.reader

import android.app.Application

class SakinaApp : Application() {
    lateinit var container: AppContainer
        private set

    override fun onCreate() {
        super.onCreate()
        val prev = Thread.getDefaultUncaughtExceptionHandler()
        Thread.setDefaultUncaughtExceptionHandler { t, e ->
            runCatching { java.io.File(filesDir, "last_crash.txt").writeText("v" + runCatching { packageManager.getPackageInfo(packageName, 0).versionName }.getOrNull() + " thread=" + t.name + "\n" + android.util.Log.getStackTraceString(e)) }
            prev?.uncaughtException(t, e)
        }
        container = AppContainer(this)
    }
}
