package ing.galgaev.quran.Notif;

import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.os.Build;
import android.provider.Settings;
import androidx.core.app.NotificationCompat;
import androidx.core.app.TaskStackBuilder;
import ing.galgaev.quran.Q_ListMiX;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.Hadis_Navavi_Activity;
import ing.galgaev.quran.activity.Krepost_Activity;
import ing.galgaev.quran.activity.Names_Activity;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.objects.ModelTask;
import ing.galgaev.quran.service.PNG_Paper_Service;

/* loaded from: classes.dex */
public class Notif_Shower {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    static CharSequence name = "Коран и Сунна";

    public static void showUniversalNotification(Context context, Intent intent) {
        int i;
        Class cls;
        String str;
        int parseInt;
        int parseInt2;
        int longExtra = (int) intent.getLongExtra(Notif_Scheduler.KEY_ID_TIME, -1L);
        int intExtra = intent.getIntExtra(Notif_Scheduler.KEY_TYPE, 0);
        String stringExtra = intent.getStringExtra("link");
        String stringExtra2 = intent.getStringExtra("title");
        int intExtra2 = intent.getIntExtra("color", 0);
        int intExtra3 = intent.getIntExtra(Notif_Scheduler.KEY_IMPORTANCE, 4);
        boolean booleanExtra = intent.getBooleanExtra(Notif_Scheduler.KEY_VIBRATION, true);
        boolean booleanExtra2 = intent.getBooleanExtra(Notif_Scheduler.KEY_LIGHTS, true);
        if (stringExtra2 == null) {
            stringExtra2 = "";
        }
        Log.d(DB_GBookmarks.LOG_TAG, "link " + stringExtra);
        try {
            i = context.getResources().getColor(intExtra2);
        } catch (Resources.NotFoundException unused) {
            i = -13549742;
        }
        if (intExtra == 0) {
            cls = Q_ListMiX.class;
        } else if (intExtra == 1) {
            cls = Krepost_Activity.class;
        } else if (intExtra == 2) {
            cls = Names_Activity.class;
        } else {
            cls = intExtra == 3 ? Hadis_Navavi_Activity.class : null;
        }
        String str2 = "notif_chanel_" + cls.getCanonicalName() + longExtra;
        Intent intent2 = new Intent(context, cls);
        if (intExtra == 0) {
            if (stringExtra == null || stringExtra.equals(ModelTask.LINK_RANDOM)) {
                String[] make_link_Quran_Random = NotifContentHelper.make_link_Quran_Random(context);
                str = make_link_Quran_Random[0];
                parseInt = Integer.parseInt(make_link_Quran_Random[1]);
                parseInt2 = Integer.parseInt(make_link_Quran_Random[2]);
                if (stringExtra2.length() < 3) {
                    stringExtra2 = context.getResources().getStringArray(R.array.Suri_names_perevod)[parseInt - 1];
                }
            } else {
                String[] ayaFromLink = NotifContentHelper.getAyaFromLink(context, stringExtra);
                str = ayaFromLink[0];
                parseInt = Integer.parseInt(ayaFromLink[1]);
                parseInt2 = Integer.parseInt(ayaFromLink[2]);
            }
            intent2.putExtra("nomerSuri", parseInt);
            intent2.putExtra("nomerAya", parseInt2);
            intent2.putExtra(StartQuranMode.QURAN_SILKA_IZ_KNIG, true);
        } else {
            if (stringExtra == null) {
                stringExtra = PNG_Paper_Service.D0;
            }
            intent2.putExtra("page", Integer.valueOf(stringExtra));
            str = "Открыть страницу";
        }
        Log.d(DB_GBookmarks.LOG_TAG, "* 2 " + longExtra + " chanel_id " + str2);
        intent2.setFlags(67108864);
        TaskStackBuilder create = TaskStackBuilder.create(context);
        create.addParentStack(cls);
        create.addNextIntent(intent2);
        PendingIntent pendingIntent = create.getPendingIntent(longExtra, 134217728);
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        NotificationCompat.Builder builder = new NotificationCompat.Builder(context, str2);
        builder.setSmallIcon(R.drawable.ic_stat_icon_notif);
        builder.setContentTitle(stringExtra2).setContentText(str).setAutoCancel(true).setSound(Settings.System.DEFAULT_NOTIFICATION_URI).setColor(i).setContentIntent(pendingIntent);
        if (Build.VERSION.SDK_INT >= 26) {
            NotificationChannel notificationChannel = new NotificationChannel(str2, stringExtra2, intExtra3);
            notificationChannel.enableLights(booleanExtra2);
            notificationChannel.setLightColor(-16711936);
            notificationChannel.enableVibration(booleanExtra);
            notificationChannel.setVibrationPattern(new long[]{100, 200, 300, 400, 500, 400, 300, 200, 400});
            builder.setChannelId(str2);
            notificationManager.createNotificationChannel(notificationChannel);
        }
        notificationManager.notify(longExtra, builder.build());
    }
}
