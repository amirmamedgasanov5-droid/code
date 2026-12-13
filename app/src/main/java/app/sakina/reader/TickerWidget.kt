package app.sakina.reader

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.Intent
import android.widget.RemoteViews
import app.sakina.reader.data.Quran
import app.sakina.reader.data.RichText
import app.sakina.reader.data.Script
import app.sakina.reader.data.Translation
import java.util.Calendar

/** Home-screen widget with a different ayah every day. */
class TickerWidget : AppWidgetProvider() {
    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) {
        // Touching the container makes sure the text database is ready.
        (context.applicationContext as SakinaApp).container
        val day = Calendar.getInstance().get(Calendar.DAY_OF_YEAR) + Calendar.getInstance().get(Calendar.YEAR) * 366
        val ref = Quran.byGlobalIndex(day * 37 % 6236)
        val views = RemoteViews(context.packageName, R.layout.widget_ayah)
        views.setTextViewText(R.id.title, "${Quran.sura(ref.sura).transcription}, ${ref.sura}:${ref.aya}")
        views.setTextViewText(R.id.arabic, RichText.plain(Quran.arabic(Script.Uthmani, ref.sura, ref.aya)))
        views.setTextViewText(R.id.text, RichText.plain(Quran.translated((context.applicationContext as SakinaApp).container.prefs.mainTranslation, ref.sura, ref.aya)))
        val open = PendingIntent.getActivity(context, 0, Intent(context, MainActivity::class.java), PendingIntent.FLAG_IMMUTABLE)
        views.setOnClickPendingIntent(R.id.root, open)
        ids.forEach { manager.updateAppWidget(it, views) }
    }
}
