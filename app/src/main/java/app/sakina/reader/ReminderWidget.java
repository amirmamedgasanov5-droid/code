package app.sakina.reader;

import android.app.PendingIntent;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProvider;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.net.Uri;
import android.widget.RemoteViews;
import app.sakina.reader.screens.AzkarActivity;
import app.sakina.reader.screens.NamesActivity;
import app.sakina.reader.screens.ScholarsSayingsActivity;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.StartQuranMode;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.services.WidgetListService;

public class ReminderWidget extends AppWidgetProvider {
    public static final String ACTION_ON_CLICK = "app.sakina.reader.services.WidgetListService.CLICK";
    public static final String EXTRA_AYA = "app.sakina.reader.services.WidgetListService.AYA";
    public static final String EXTRA_ITEM = "app.sakina.reader.services.WidgetListService.EXTRA_ITEM";
    public static final String EXTRA_SURA = "app.sakina.reader.services.WidgetListService.SURA";
    public static final String WG_AZKAR_STAR = "4";
    public static final String WG_HIJRA = "6";
    public static final String WG_NAMES = "5";
    public static final String WG_QURAN = "1";
    public static final String WG_QURAN_STARS = "2";
    public static final String WG_TYPE = "WID_TYPE";
    public static final String WG_ULYAMA = "3";
    static int[] backArray = {R.drawable.widget_back_0, R.drawable.widget_back_1, R.drawable.widget_back_2, R.drawable.widget_back_3, R.drawable.widget_back_4, R.drawable.widget_back_5, R.drawable.widget_back_6, R.drawable.widget_back_7, R.drawable.widget_back_8, R.drawable.back_40, R.drawable.back_41};

    @Override
    public void onDisabled(Context context) {
    }

    @Override
    public void onEnabled(Context context) {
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
            ReminderWidgetSetupActivity.deleteTitlePref(context, i);
        }
    }

    static void updateAppWidget(Context context, AppWidgetManager appWidgetManager, int i) {
        AppLog.d(BookmarksDb.LOG_TAG, "updateAppWidget -" + i);
        String[] prefsInString = ReminderWidgetSetupActivity.getPrefsInString(context, i);
        RemoteViews remoteViews = new RemoteViews(context.getPackageName(), R.layout.reminder_widget);
        remoteViews.setInt(R.id.rlBackround, "setBackgroundResource", backArray[prefsInString[1] != null ? Integer.valueOf(prefsInString[1]).intValue() : 6]);
        setList(remoteViews, context, i, prefsInString);
        Intent intent = new Intent(context, (Class<?>) ReminderWidget.class);
        intent.setAction("android.appwidget.action.APPWIDGET_UPDATE");
        intent.putExtra("appWidgetIds", new int[]{i});
        remoteViews.setOnClickPendingIntent(R.id.ibRefresh, PendingIntent.getBroadcast(context, i, intent, 0));
        appWidgetManager.updateAppWidget(i, remoteViews);
        appWidgetManager.notifyAppWidgetViewDataChanged(i, R.id.lvList);
    }

    static void setList(RemoteViews remoteViews, Context context, int i, String[] strArr) {
        Intent intent = new Intent(context, (Class<?>) WidgetListService.class);
        intent.putExtra("appWidgetId", i);
        intent.setData(Uri.parse(intent.toUri(1)));
        intent.putExtra("textMassive", strArr);
        remoteViews.setRemoteAdapter(R.id.lvList, intent);
        setListClick(remoteViews, context, i, strArr);
    }

    static void setListClick(RemoteViews remoteViews, Context context, int i, String[] strArr) {
        Intent intent = new Intent(context, (Class<?>) ReminderWidget.class);
        intent.setAction(ACTION_ON_CLICK);
        remoteViews.setPendingIntentTemplate(R.id.lvList, PendingIntent.getBroadcast(context, 0, intent, 0));
    }

    @Override
    public void onReceive(Context context, Intent intent) {
        AppWidgetManager.getInstance(context);
        if (intent.getAction().equals(ACTION_ON_CLICK)) {
            intent.getIntExtra("appWidgetId", 0);
            intent.getIntExtra(EXTRA_ITEM, 0);
            if (intent.getStringExtra(WG_TYPE).equals(WG_QURAN)) {
                Intent intent2 = new Intent(context, (Class<?>) SurahListScreen.class);
                intent2.setFlags(268435456);
                intent2.putExtra("nomerSuri", intent.getIntExtra(EXTRA_SURA, 1));
                intent2.putExtra("nomerAya", intent.getIntExtra(EXTRA_AYA, 1));
                intent2.putExtra(StartQuranMode.QURAN_SILKA_IZ_KNIG, true);
                context.startActivity(intent2);
            } else if (intent.getStringExtra(WG_TYPE).equals(WG_AZKAR_STAR)) {
                Intent intent3 = new Intent(context, (Class<?>) AzkarActivity.class);
                intent3.setFlags(268435456);
                intent3.putExtra("page", intent.getIntExtra("page", 1));
                context.startActivity(intent3);
            } else if (intent.getStringExtra(WG_TYPE).equals(WG_NAMES)) {
                Intent intent4 = new Intent(context, (Class<?>) NamesActivity.class);
                intent4.setFlags(268435456);
                intent4.putExtra("page", intent.getIntExtra("page", 1));
                context.startActivity(intent4);
            } else if (!intent.getStringExtra(WG_TYPE).equals(WG_HIJRA) && intent.getStringExtra(WG_TYPE).equals(WG_ULYAMA)) {
                Intent intent5 = new Intent(context, (Class<?>) ScholarsSayingsActivity.class);
                intent5.setFlags(268435456);
                intent5.putExtra(ScholarsSayingsActivity.TXT_INX_EXTRA, intent.getIntExtra(ScholarsSayingsActivity.TXT_INX_EXTRA, 1));
                context.startActivity(intent5);
            }
        }
        super.onReceive(context, intent);
    }

    private static Bitmap convertToImg(String str, Context context) {
        Bitmap createBitmap = Bitmap.createBitmap(400, 100, Bitmap.Config.ARGB_4444);
        Canvas canvas = new Canvas(createBitmap);
        Typeface createFromAsset = Typeface.createFromAsset(context.getAssets(), SettingsFonts.RU_FONT_22);
        Paint paint = new Paint();
        paint.setAntiAlias(true);
        paint.setSubpixelText(true);
        paint.setTypeface(createFromAsset);
        paint.setColor(-1);
        paint.setTextSize(20.0f);
        canvas.drawText(str, 150.0f, 50.0f, paint);
        return createBitmap;
    }
}
