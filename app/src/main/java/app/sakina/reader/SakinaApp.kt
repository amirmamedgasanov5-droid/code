package app.sakina.reader

import android.app.Application

class SakinaApp : Application() {
    lateinit var container: AppContainer
        private set

    override fun onCreate() {
        super.onCreate()
        container = AppContainer(this)
        Reminders.createChannel(this)
        Reminders.scheduleAll(this, container.prefs)
        // Copy the big hadith database in the background so the first visit to "Хадисы" is instant.
        Thread { try { app.sakina.reader.data.HadithDb.books(this) } catch (e: Exception) { } }.start()
    }
}
