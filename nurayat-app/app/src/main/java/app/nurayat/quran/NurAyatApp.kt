package app.nurayat.quran

import android.app.Application
import app.nurayat.quran.data.Quran

class NurAyatApp : Application() {
    override fun onCreate() {
        super.onCreate()
        Quran.load(this)
    }
}
