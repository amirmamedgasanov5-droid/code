package ing.galgaev.quran;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.preference.PreferenceManager;
import ing.galgaev.quran.Notif.Notif_loader;
import ing.galgaev.quran.common.Log;

/* loaded from: classes.dex */
public class MyBroadReceivStartOS extends BroadcastReceiver {
    static final String LOG_TAG = "myLogs";

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        Log.d("myLogs", "MyBroadReceivStartOS - BroadcastReceiver ========= intent " + intent.getAction());
        if (intent.getAction() == null || context == null || !intent.getAction().equalsIgnoreCase("android.intent.action.BOOT_COMPLETED")) {
            return;
        }
        Notif_loader.setAllRemindNotifications(context);
        if (PreferenceManager.getDefaultSharedPreferences(context).getBoolean(ScreenReceiver.SCREEN_REMINDER_TURN_ON_PREF_KEY, ScreenReceiver.SCREEN_REMINDER_TURN_ON_PREF_VALUE)) {
            screenReminderStart(context);
        }
    }

    private void screenReminderStart(Context context) {
        IntentFilter intentFilter = new IntentFilter("android.intent.action.SCREEN_ON");
        intentFilter.addAction("android.intent.action.SCREEN_OFF");
        context.getApplicationContext().registerReceiver(new ScreenReceiver(), intentFilter);
    }
}
