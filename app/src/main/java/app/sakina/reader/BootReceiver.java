package app.sakina.reader;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.preference.PreferenceManager;
import app.sakina.reader.notifications.NotificationLoader;
import app.sakina.reader.core.AppLog;

public class BootReceiver extends BroadcastReceiver {
    static final String LOG_TAG = "myLogs";

    @Override
    public void onReceive(Context context, Intent intent) {
        AppLog.d("myLogs", "MyBroadReceivStartOS - BroadcastReceiver ========= intent " + intent.getAction());
        if (intent.getAction() == null || context == null || !intent.getAction().equalsIgnoreCase("android.intent.action.BOOT_COMPLETED")) {
            return;
        }
        NotificationLoader.setAllRemindNotifications(context);
        if (PreferenceManager.getDefaultSharedPreferences(context).getBoolean(ScreenStateReceiver.SCREEN_REMINDER_TURN_ON_PREF_KEY, ScreenStateReceiver.SCREEN_REMINDER_TURN_ON_PREF_VALUE)) {
            screenReminderStart(context);
        }
    }

    private void screenReminderStart(Context context) {
        IntentFilter intentFilter = new IntentFilter("android.intent.action.SCREEN_ON");
        intentFilter.addAction("android.intent.action.SCREEN_OFF");
        context.getApplicationContext().registerReceiver(new ScreenStateReceiver(), intentFilter);
    }
}
