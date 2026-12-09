package ing.galgaev.quran;

import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.Context;
import android.content.Intent;
import android.widget.RemoteViews;
import ing.galgaev.quran.activity.Names_Activity;
import ing.galgaev.quran.adapters.WidjetData;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;

/* loaded from: classes.dex */
public class WidgetRunLine extends AppWidgetProvider {
    public static final String ACTION_ON_CLICK_LINE = "ing.galgaev.quran.service.WidgetLine.CLICK";

    @Override // android.appwidget.AppWidgetProvider
    public void onDisabled(Context context) {
    }

    @Override // android.appwidget.AppWidgetProvider
    public void onEnabled(Context context) {
    }

    static void updateAppWidget(Context context, AppWidgetManager appWidgetManager, int i) {
        RemoteViews remoteViews = new RemoteViews(context.getPackageName(), R.layout.reminder_widget_run_line);
        String string = context.getSharedPreferences(WidgetRunLineConfigureActivity.PREFS_NAME, 0).getString(WidgetRunLineConfigureActivity.PREF_PREFIX_KEY + i, null);
        remoteViews.setTextViewText(R.id.appwidget_text, "");
        if (string == null || string.equals(Widget.WG_QURAN) || string.equals(Widget.WG_QURAN_STARS)) {
            int[] quran = WidjetData.setQuran(context, remoteViews, string != null && string.equals(Widget.WG_QURAN_STARS));
            if (quran != null) {
                Intent intent = new Intent(context, (Class<?>) Q_ListMiX.class);
                intent.putExtra("nomerSuri", quran[0]);
                intent.putExtra("nomerAya", quran[1]);
                remoteViews.setOnClickPendingIntent(R.id.appwidget_text, PendingIntent.getActivity(context, i, intent, 134217728));
            }
        } else if (string.equals(Widget.WG_ULYAMA)) {
            WidjetData.setUlyama(context, remoteViews);
        } else if (string.equals(Widget.WG_NAMES)) {
            int names = WidjetData.setNames(context, remoteViews);
            Intent intent2 = new Intent(context, (Class<?>) Names_Activity.class);
            intent2.putExtra("page", names);
            remoteViews.setOnClickPendingIntent(R.id.appwidget_text, PendingIntent.getActivity(context, i, intent2, 134217728));
        } else if (string.equals(Widget.WG_HIJRA)) {
            WidjetData.setHijra(remoteViews);
        }
        appWidgetManager.updateAppWidget(i, remoteViews);
    }

    @Override // android.appwidget.AppWidgetProvider
    public void onUpdate(Context context, AppWidgetManager appWidgetManager, int[] iArr) {
        for (int i : iArr) {
            updateAppWidget(context, appWidgetManager, i);
        }
    }

    @Override // android.appwidget.AppWidgetProvider
    public void onDeleted(Context context, int[] iArr) {
        for (int i : iArr) {
            WidgetRunLineConfigureActivity.deleteTitlePref(context, i);
        }
    }

    @Override // android.appwidget.AppWidgetProvider, android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        AppWidgetManager.getInstance(context);
        Log.d(DB_GBookmarks.LOG_TAG, "onReceive onReceive onReceive WidgetRunLine");
        super.onReceive(context, intent);
    }
}
