package ing.galgaev.quran.Notif;

import android.content.ComponentName;
import android.content.Context;
import android.database.sqlite.SQLiteException;
import ing.galgaev.quran.MyBroadReceivStartOS;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.database.DB_Reminder;
import ing.galgaev.quran.objects.ModelTask;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class Notif_loader {
    public static boolean getBitInPos(int i, int i2) {
        return ((i >> i2) & 1) == 1;
    }

    public static int modifyBit(int i, int i2, int i3) {
        int i4 = 1 << i2;
        return (i & (i4 ^ (-1))) | ((i3 << i2) & i4);
    }

    public static int setTrueInDigit(int i, int i2) {
        return i | (1 << i2);
    }

    public static void setAllRemindNotifications(Context context) {
        DB_Reminder dB_Reminder = new DB_Reminder(context);
        ArrayList arrayList = new ArrayList();
        try {
            arrayList.addAll(dB_Reminder.query().getTasks());
            boolean z = arrayList.size() > 0;
            if (z) {
                for (int i = 0; i < arrayList.size(); i++) {
                    setOneNotification(context, (ModelTask) arrayList.get(i));
                }
                Log.d(DB_GBookmarks.LOG_TAG, " Устанавливаем Бродкаст на перегрузку ОС ");
            } else {
                Log.d(DB_GBookmarks.LOG_TAG, " Снимаем Бродкаст на перегрузку ОС ");
            }
            context.getPackageManager().setComponentEnabledSetting(new ComponentName(context, (Class<?>) MyBroadReceivStartOS.class), z ? 1 : 2, 1);
        } catch (SQLiteException unused) {
            DB_Reminder.deleteBaseFile(context);
        }
    }

    public static void setOneNotification(Context context, ModelTask modelTask) {
        if (modelTask.getStatus() != 2) {
            if (1 != modelTask.getRepeatMode()) {
                Notif_Scheduler.removeAlarmTaskReminder(context, modelTask.getTimeStamp());
                Notif_Scheduler.setAlarmTaskReminder(context, modelTask);
                return;
            }
            boolean[] boolArrWeekDays = modelTask.getBoolArrWeekDays();
            for (int i = 0; i < 7; i++) {
                Notif_Scheduler.removeAlarmTaskReminder(context, modelTask.getTimeStamp() + i);
            }
            long timeStamp = modelTask.getTimeStamp();
            for (int i2 = 0; i2 < 7; i2++) {
                if (boolArrWeekDays[i2]) {
                    modelTask.setBuffWeekDay(i2 + 1);
                    modelTask.setTimeStamp(i2 + timeStamp);
                    Notif_Scheduler.setAlarmTaskReminder(context, modelTask);
                }
            }
            modelTask.setTimeStamp(timeStamp);
        }
    }

    public static boolean[] intToBooleanArr(int i) {
        boolean[] zArr = new boolean[7];
        for (int i2 = 0; i2 < 7; i2++) {
            boolean z = true;
            if (((1 << i2) & i) == 0) {
                z = false;
            }
            zArr[i2] = z;
        }
        return zArr;
    }

    public static int boleanArrToInt(boolean[] zArr) {
        int i = 0;
        for (int i2 = 0; i2 < 7; i2++) {
            if (zArr[i2]) {
                i |= 1 << i2;
            }
        }
        return i;
    }

    public static int[] splitTime(String str) {
        String[] split = str.split(":");
        int[] iArr = new int[split.length];
        for (int i = 0; i < split.length; i++) {
            iArr[i] = Integer.parseInt(split[i]);
        }
        return iArr;
    }

    public static int getTrueBitPosInRange(int i, int i2, int i3) {
        boolean[] intToBooleanArr = intToBooleanArr(i);
        int i4 = 0;
        while (i2 <= i3) {
            if (intToBooleanArr[i2]) {
                i4 = i2;
            }
            i2++;
        }
        return i4;
    }
}
