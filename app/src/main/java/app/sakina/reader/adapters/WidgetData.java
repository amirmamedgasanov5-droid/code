package app.sakina.reader.adapters;

import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.os.Bundle;
import android.text.Html;
import android.text.SpannableString;
import android.text.Spanned;
import android.text.style.StyleSpan;
import android.widget.RemoteViews;
import app.sakina.reader.R;
import app.sakina.reader.ReminderWidget;
import app.sakina.reader.bookmarks.BookmarksDBAdapter;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.UtilsTime;
import app.sakina.reader.dialogs.DialogMushaf;
import java.util.List;
import java.util.Random;

public class WidgetData {
    private static int getRandomInt(int i) {
        return new Random().nextInt(i);
    }

    public static String getQuranStarsRes(Context context) {
        BookmarksDBAdapter bookmarksDBAdapter = new BookmarksDBAdapter(context);
        List<String> allBookmarksForWidjet = bookmarksDBAdapter.getAllBookmarksForWidjet();
        bookmarksDBAdapter.closeDB();
        if (allBookmarksForWidjet.size() == 0) {
            AppLog.d(BookmarksDb.LOG_TAG, "НИЧЕГО НЕ ДАМ");
            return "noStars";
        }
        String str = allBookmarksForWidjet.get(getRandomInt(allBookmarksForWidjet.size()));
        AppLog.d(BookmarksDb.LOG_TAG, "getAllBookmarksForWidjet " + str);
        return str;
    }

    public static int[] getSurAyaNUMS(String str) {
        int indexOf = str.indexOf(",");
        return new int[]{Integer.parseInt(str.substring(0, indexOf)), Integer.parseInt(str.substring(indexOf + 1, str.length()))};
    }

    private static String getQuranRes(Context context) {
        int[] intArray = context.getResources().getIntArray(R.array.kol_ayatov);
        int suraNumber = getRandomInt(113) + 1;
        return suraNumber + "," + getRandomInt(intArray[suraNumber - 1] - 1);
    }

    public static int[] setQuran(Context context, RemoteViews remoteViews, boolean z) {
        String quranRes;
        try {
            if (z) {
                quranRes = getQuranStarsRes(context);
            } else {
                quranRes = getQuranRes(context);
            }
            if (quranRes.equals("noStars")) {
                remoteViews.setTextViewText(R.id.appwidget_text, Html.fromHtml("<font face=\"sans\" color=\"red\"><big><b>Нет Закладок!</b></big></font> <br/> <font color=\"green\">Создайте Закладки</font>"));
                return null;
            }
            int i = getSurAyaNUMS(quranRes)[0];
            int i2 = getSurAyaNUMS(quranRes)[1];
            if (i2 == 0) {
                i2 = 1;
            }
            String string = context.getSharedPreferences(context.getPackageName() + "_preferences", 0).getString("Choose_Perevod", DialogMushaf.Mushaf.P_KULIEV_OLD.key);
            int i3 = i2 - 1;
            Spanned fromHtml = Html.fromHtml(context.getResources().getStringArray(context.getResources().getIdentifier(string + i, "array", "app.sakina.reader"))[i3].toString());
            if (!z) {
                SpannableString spannableString = new SpannableString(fromHtml);
                spannableString.setSpan(new StyleSpan(1), 0, fromHtml.length(), 0);
                fromHtml = spannableString;
            }
            remoteViews.setTextViewText(R.id.appwidget_text, fromHtml);
            Bundle bundle = new Bundle();
            bundle.putString(ReminderWidget.WG_TYPE, ReminderWidget.WG_QURAN);
            bundle.putInt(ReminderWidget.EXTRA_SURA, i);
            bundle.putInt(ReminderWidget.EXTRA_AYA, i3);
            Intent intent = new Intent();
            intent.putExtras(bundle);
            remoteViews.setOnClickFillInIntent(R.id.appwidget_text, intent);
            return new int[]{i, i3};
        } catch (Resources.NotFoundException unused) {
            remoteViews.setTextViewText(R.id.appwidget_text, "ошибка чтения");
            return null;
        }
    }

    public static void setHijra(RemoteViews remoteViews) {
        remoteViews.setTextViewText(R.id.appwidget_text, Html.fromHtml("<big>" + UtilsTime.getNowDateHijraDMY() + "</big>"));
    }

    public static int setNames(Context context, RemoteViews remoteViews) {
        int[] intArray = context.getResources().getIntArray(R.array.name_pages_corrector);
        String[] stringArray = context.getResources().getStringArray(R.array.namesofGod_arabic);
        String[] stringArray2 = context.getResources().getStringArray(R.array.namesofGod_transcript);
        String[] stringArray3 = context.getResources().getStringArray(R.array.namesofGod_rus);
        StringBuilder sb = new StringBuilder();
        int randomInt = getRandomInt(stringArray.length);
        sb.append("<big>" + stringArray[randomInt] + "</big>");
        sb.append("<br/><br/>");
        sb.append(stringArray3[randomInt]);
        sb.append("<br/><br/>");
        sb.append("<i>" + stringArray2[randomInt] + "<i>");
        remoteViews.setTextViewText(R.id.appwidget_text, Html.fromHtml(sb.toString()));
        Bundle bundle = new Bundle();
        bundle.putString(ReminderWidget.WG_TYPE, ReminderWidget.WG_NAMES);
        bundle.putInt("page", intArray[randomInt] + (-1));
        Intent intent = new Intent();
        intent.putExtras(bundle);
        remoteViews.setOnClickFillInIntent(R.id.appwidget_text, intent);
        return intArray[randomInt] - 1;
    }

    public static void setUlyama(Context context, RemoteViews remoteViews) {
        String[] stringArray = context.getResources().getStringArray(R.array.kalama_ulyama);
        remoteViews.setTextViewText(R.id.appwidget_text, Html.fromHtml(stringArray[getRandomInt(stringArray.length)]));
    }
}
