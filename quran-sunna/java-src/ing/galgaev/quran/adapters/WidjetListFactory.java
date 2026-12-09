package ing.galgaev.quran.adapters;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.text.Html;
import android.widget.RemoteViews;
import android.widget.RemoteViewsService;
import ing.galgaev.quran.R;
import ing.galgaev.quran.Widget;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.PrefStarsCommon;
import java.util.ArrayList;
import java.util.concurrent.TimeUnit;

/* loaded from: classes.dex */
public class WidjetListFactory implements RemoteViewsService.RemoteViewsFactory {
    static final String ARRAY = "array";
    static final String PACKAGE = "ing.galgaev.quran";
    Context ctx;
    ArrayList<String> data;
    boolean isAzkarThreadStarted = false;
    int nextAzkarNum;
    String[] textArray;
    int widgetID;

    @Override // android.widget.RemoteViewsService.RemoteViewsFactory
    public int getCount() {
        return 1;
    }

    @Override // android.widget.RemoteViewsService.RemoteViewsFactory
    public long getItemId(int i) {
        return i;
    }

    @Override // android.widget.RemoteViewsService.RemoteViewsFactory
    public RemoteViews getLoadingView() {
        return null;
    }

    @Override // android.widget.RemoteViewsService.RemoteViewsFactory
    public int getViewTypeCount() {
        return 1;
    }

    @Override // android.widget.RemoteViewsService.RemoteViewsFactory
    public boolean hasStableIds() {
        return true;
    }

    @Override // android.widget.RemoteViewsService.RemoteViewsFactory
    public void onDataSetChanged() {
    }

    @Override // android.widget.RemoteViewsService.RemoteViewsFactory
    public void onDestroy() {
    }

    public WidjetListFactory(Context context, Intent intent) {
        this.ctx = context;
        this.widgetID = intent.getIntExtra("appWidgetId", 0);
        this.textArray = intent.getStringArrayExtra("textMassive");
    }

    @Override // android.widget.RemoteViewsService.RemoteViewsFactory
    public void onCreate() {
        this.data = new ArrayList<>();
    }

    @Override // android.widget.RemoteViewsService.RemoteViewsFactory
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
        if (str.equals(Widget.WG_QURAN)) {
            WidjetData.setQuran(this.ctx, remoteViews, false);
            return;
        }
        if (str.equals(Widget.WG_QURAN_STARS)) {
            WidjetData.setQuran(this.ctx, remoteViews, true);
            return;
        }
        if (str.equals(Widget.WG_ULYAMA)) {
            WidjetData.setUlyama(this.ctx, remoteViews);
            return;
        }
        if (str.equals(Widget.WG_AZKAR_STAR)) {
            setAskars(remoteViews);
        } else if (str.equals(Widget.WG_NAMES)) {
            WidjetData.setNames(this.ctx, remoteViews);
        } else if (str.equals(Widget.WG_HIJRA)) {
            WidjetData.setHijra(remoteViews);
        }
    }

    private void setAskars(RemoteViews remoteViews) {
        final int[] starsPagesNums = new PrefStarsCommon(this.ctx, "pref_Krepost").getStarsPagesNums();
        if (starsPagesNums == null) {
            remoteViews.setTextViewText(R.id.appwidget_text, Html.fromHtml("<font face=\"sans\" color=\"red\"><big><b>Нет Закладок!</b></big></font> <br/> <font color=\"green\">Создайте Закладки</font>"));
            return;
        }
        Log.d(DB_GBookmarks.LOG_TAG, "Устанавливаем Азкар номер " + this.nextAzkarNum);
        int i = starsPagesNums[this.nextAzkarNum];
        if (!this.isAzkarThreadStarted) {
            new Thread(new Runnable() { // from class: ing.galgaev.quran.adapters.WidjetListFactory.1
                @Override // java.lang.Runnable
                public void run() {
                    WidjetListFactory.this.isAzkarThreadStarted = true;
                    Log.d(DB_GBookmarks.LOG_TAG, "Зашел в поток ");
                    try {
                        TimeUnit.MILLISECONDS.sleep(500L);
                        if (WidjetListFactory.this.nextAzkarNum < starsPagesNums.length - 1) {
                            WidjetListFactory.this.nextAzkarNum++;
                        } else {
                            WidjetListFactory.this.nextAzkarNum = 0;
                        }
                        Log.d(DB_GBookmarks.LOG_TAG, "NOW Азкар номер " + WidjetListFactory.this.nextAzkarNum);
                    } catch (InterruptedException e) {
                        e.printStackTrace();
                    }
                    WidjetListFactory.this.isAzkarThreadStarted = false;
                }
            }).start();
        }
        String[] stringArray = this.ctx.getResources().getStringArray(this.ctx.getResources().getIdentifier(this.ctx.getResources().getStringArray(R.array.krepost_string_array_adr_name)[i], "array", "ing.galgaev.quran"));
        StringBuilder sb = new StringBuilder();
        for (String str : stringArray) {
            sb.append(str.replace("◢", "").replace("▲", ""));
            sb.append("<br/><br/>");
        }
        remoteViews.setTextViewText(R.id.appwidget_text, Html.fromHtml(sb.toString()));
        Bundle bundle = new Bundle();
        bundle.putString(Widget.WG_TYPE, Widget.WG_AZKAR_STAR);
        bundle.putInt("page", i);
        Intent intent = new Intent();
        intent.putExtras(bundle);
        remoteViews.setOnClickFillInIntent(R.id.appwidget_text, intent);
    }
}
