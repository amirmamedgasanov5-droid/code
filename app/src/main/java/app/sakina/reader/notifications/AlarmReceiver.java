package app.sakina.reader.notifications;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;

public class AlarmReceiver extends BroadcastReceiver {
    @Override
    public void onReceive(Context context, Intent intent) {
        NotificationPresenter.showUniversalNotification(context, intent);
        AppLog.d(BookmarksDb.LOG_TAG, ">>>> AlarmReceiver AlarmReceiver AlarmReceiver " + intent);
    }
}
