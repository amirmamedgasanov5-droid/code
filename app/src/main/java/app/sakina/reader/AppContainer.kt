package app.sakina.reader

import android.content.Context
import app.sakina.reader.audio.Recitation
import app.sakina.reader.data.Db
import app.sakina.reader.data.Prefs
import app.sakina.reader.data.UserData

/** Process-wide singletons, created once from the application context. */
class AppContainer(context: Context) {
    val appContext: Context = context.applicationContext
    val prefs = Prefs(context)
    val user = UserData(context)
    val tasks = app.sakina.reader.data.Tasks(context)
    val recitation = Recitation(context)
    val listen = app.sakina.reader.audio.Listen(context, recitation, prefs)

    init {
        @Suppress("DEPRECATION")
        val version = context.packageManager.getPackageInfo(context.packageName, 0).versionCode
        Db.init(context, version)
    }
}
