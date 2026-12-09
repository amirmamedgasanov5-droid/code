package app.sakina.reader;

import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.Context;
import android.content.Intent;
import android.widget.RemoteViews;
import app.sakina.reader.screens.NamesActivity;
import app.sakina.reader.adapters.WidgetData;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;

public class TickerWidget extends AppWidgetProvider {
    public static final String ACTION_ON_CLICK_LINE = "app.sakina.reader.services.WidgetLine.CLICK";

    @Override
    public void onDisabled(Context context) {
    }

    @Override
    public void onEnabled(Context context) {
    }

    static void updateAppWidget(Context context, AppWidgetManager appWidgetManager, int i) {
        RemoteViews remoteViews = new RemoteViews(context.getPackageName(), R.layout.reminder_widget_run_line);
        String string = context.getSharedPreferences(TickerWidgetSetupActivity.PREFS_NAME, 0).getString(TickerWidgetSetupActivity.PREF_PREFIX_KEY + i, null);
        remoteViews.setTextViewText(R.id.appwidget_text, "");
        if (string == null || string.equals(ReminderWidget.WG_QURAN) || string.equals(ReminderWidget.WG_QURAN_STARS)) {
            int[] quran = WidgetData.setQuran(context, remoteViews, string != null && string.equals(ReminderWidget.WG_QURAN_STARS));
            if (quran != null) {
                Intent intent = new Intent(context, (Class<?>) SurahListScreen.class);
                intent.putExtra("nomerSuri", quran[0]);
                intent.putExtra("nomerAya", quran[1]);
                remoteViews.setOnClickPendingIntent(R.id.appwidget_text, PendingIntent.getActivity(context, i, intent, 134217728));
            }
        } else if (string.equals(ReminderWidget.WG_ULYAMA)) {
            WidgetData.setUlyama(context, remoteViews);
        } else if (string.equals(ReminderWidget.WG_NAMES)) {
            int names = WidgetData.setNames(context, remoteViews);
            Intent intent2 = new Intent(context, (Class<?>) NamesActivity.class);
            intent2.putExtra("page", names);
            remoteViews.setOnClickPendingIntent(R.id.appwidget_text, PendingIntent.getActivity(context, i, intent2, 134217728));
        } else if (string.equals(ReminderWidget.WG_HIJRA)) {
            WidgetData.setHijra(remoteViews);
        }
        appWidgetManager.updateAppWidget(i, remoteViews);
    }

    @Override
    public void onUpdate(Context context, AppWidgetManager appWidgetManager, int[] iArr) {
        for (int i : iArr) {
            updateAppWidget(context, appWidgetManager, i);
        }
    }

    @Override
    public void onDeleted(Context context, int[] iArr) {
        for (int i : iArr) {
            TickerWidgetSetupActivity.deleteTitlePref(context, i);
        }
    }

    @Override
    public void onReceive(Context context, Intent intent) {
        AppWidgetManager.getInstance(context);
        AppLog.d(BookmarksDb.LOG_TAG, "onReceive onReceive onReceive WidgetRunLine");
        super.onReceive(context, intent);
    }
}
