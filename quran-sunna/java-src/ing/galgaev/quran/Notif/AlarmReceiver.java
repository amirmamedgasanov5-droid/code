package ing.galgaev.quran.Notif;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;

/* loaded from: classes.dex */
public class AlarmReceiver extends BroadcastReceiver {
    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        Notif_Shower.showUniversalNotification(context, intent);
        Log.d(DB_GBookmarks.LOG_TAG, ">>>> AlarmReceiver AlarmReceiver AlarmReceiver " + intent);
    }
}
