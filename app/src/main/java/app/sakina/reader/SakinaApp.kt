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
    }
}
