package app.sakina.reader.adapters;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.text.Html;
import android.widget.RemoteViews;
import android.widget.RemoteViewsService;
import app.sakina.reader.R;
import app.sakina.reader.ReminderWidget;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.PreferenceFavoritesCommon;
import java.util.ArrayList;
import java.util.concurrent.TimeUnit;

public class WidgetListFactory implements RemoteViewsService.RemoteViewsFactory {
    static final String ARRAY = "array";
    static final String PACKAGE = "app.sakina.reader";
    Context ctx;
    ArrayList<String> data;
    boolean isAzkarThreadStarted = false;
    int nextAzkarNum;
    String[] textArray;
    int widgetID;

    @Override
    public int getCount() {
        return 1;
    }

    @Override
    public long getItemId(int i) {
        return i;
    }

    @Override
    public RemoteViews getLoadingView() {
        return null;
    }

    @Override
    public int getViewTypeCount() {
        return 1;
    }

    @Override
    public boolean hasStableIds() {
        return true;
    }

    @Override
    public void onDataSetChanged() {
    }

    @Override
    public void onDestroy() {
    }

    public WidgetListFactory(Context context, Intent intent) {
        this.ctx = context;
        this.widgetID = intent.getIntExtra("appWidgetId", 0);
        this.textArray = intent.getStringArrayExtra("textMassive");
    }

    @Override
    public void onCreate() {
        this.data = new ArrayList<>();
    }

    @Override
    public RemoteViews getViewAt(int i) {
        RemoteViews remoteViews = new RemoteViews(this.ctx.getPackageName(), R.layout.reminder_widget_list_item);
        setTextInRow(remoteViews, i, this.textArray[0]);
        return remoteViews;
    }

    private void setTextInRow(RemoteViews remoteViews, int i, String str) {
        if (str == null) {
            this.ctx.getString(R.string.appwidget_text);
            return;
        }
        if (str.equals(ReminderWidget.WG_QURAN)) {
            WidgetData.setQuran(this.ctx, remoteViews, false);
            return;
        }
        if (str.equals(ReminderWidget.WG_QURAN_STARS)) {
            WidgetData.setQuran(this.ctx, remoteViews, true);
            return;
        }
        if (str.equals(ReminderWidget.WG_ULYAMA)) {
            WidgetData.setUlyama(this.ctx, remoteViews);
            return;
        }
        if (str.equals(ReminderWidget.WG_AZKAR_STAR)) {
            setAskars(remoteViews);
        } else if (str.equals(ReminderWidget.WG_NAMES)) {
            WidgetData.setNames(this.ctx, remoteViews);
        } else if (str.equals(ReminderWidget.WG_HIJRA)) {
            WidgetData.setHijra(remoteViews);
        }
    }

    private void setAskars(RemoteViews remoteViews) {
        final int[] starsPagesNums = new PreferenceFavoritesCommon(this.ctx, "pref_Krepost").getStarsPagesNums();
        if (starsPagesNums == null) {
            remoteViews.setTextViewText(R.id.appwidget_text, Html.fromHtml("<font face=\"sans\" color=\"red\"><big><b>Нет Закладок!</b></big></font> <br/> <font color=\"green\">Создайте Закладки</font>"));
            return;
        }
        AppLog.d(BookmarksDb.LOG_TAG, "Устанавливаем Азкар номер " + this.nextAzkarNum);
        int i = starsPagesNums[this.nextAzkarNum];
        if (!this.isAzkarThreadStarted) {
            new Thread(new Runnable() {
                @Override
                public void run() {
                    WidgetListFactory.this.isAzkarThreadStarted = true;
                    AppLog.d(BookmarksDb.LOG_TAG, "Зашел в поток ");
                    try {
                        TimeUnit.MILLISECONDS.sleep(500L);
                        if (WidgetListFactory.this.nextAzkarNum < starsPagesNums.length - 1) {
                            WidgetListFactory.this.nextAzkarNum++;
                        } else {
                            WidgetListFactory.this.nextAzkarNum = 0;
                        }
                        AppLog.d(BookmarksDb.LOG_TAG, "NOW Азкар номер " + WidgetListFactory.this.nextAzkarNum);
                    } catch (InterruptedException e) {
                        e.printStackTrace();
                    }
                    WidgetListFactory.this.isAzkarThreadStarted = false;
                }
            }).start();
        }
        String[] stringArray = this.ctx.getResources().getStringArray(this.ctx.getResources().getIdentifier(this.ctx.getResources().getStringArray(R.array.krepost_string_array_adr_name)[i], "array", "app.sakina.reader"));
        StringBuilder sb = new StringBuilder();
        for (String str : stringArray) {
            sb.append(str.replace("◢", "").replace("▲", ""));
            sb.append("<br/><br/>");
        }
        remoteViews.setTextViewText(R.id.appwidget_text, Html.fromHtml(sb.toString()));
        Bundle bundle = new Bundle();
        bundle.putString(ReminderWidget.WG_TYPE, ReminderWidget.WG_AZKAR_STAR);
        bundle.putInt("page", i);
        Intent intent = new Intent();
        intent.putExtras(bundle);
        remoteViews.setOnClickFillInIntent(R.id.appwidget_text, intent);
    }
}
