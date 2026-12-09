package app.sakina.reader;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.preference.PreferenceManager;
import app.sakina.reader.notifications.NotificationContent;
import app.sakina.reader.screens.ShowOther;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;

public class ScreenStateReceiver extends BroadcastReceiver {
    public static String SCREEN_REMINDER_TURN_ON_PREF_KEY = "screen_reminder_ON_OFF";
    public static boolean SCREEN_REMINDER_TURN_ON_PREF_VALUE = false;
    private boolean screenOff;

    @Override
    public void onReceive(Context context, Intent intent) {
        if (intent.getAction().equals("android.intent.action.SCREEN_OFF")) {
            this.screenOff = true;
            AppLog.d(BookmarksDb.LOG_TAG, "Экран отключен");
        } else if (intent.getAction().equals("android.intent.action.SCREEN_ON")) {
            this.screenOff = false;
            AppLog.d(BookmarksDb.LOG_TAG, "Экран Включен");
            if (PreferenceManager.getDefaultSharedPreferences(context).getBoolean(SCREEN_REMINDER_TURN_ON_PREF_KEY, SCREEN_REMINDER_TURN_ON_PREF_VALUE)) {
                int[] randomQuranNums = NotificationContent.getRandomQuranNums(context);
                showOther(context, randomQuranNums[0], randomQuranNums[1]);
            }
        }
    }

    public void showOther(Context context, int i, int i2) {
        Intent intent = new Intent();
        intent.setClass(context, ShowOther.class);
        intent.setFlags(268468224);
        intent.putExtra("nomerSuri", i);
        intent.putExtra("nomerAya", i2);
        context.startActivity(intent);
    }
}
