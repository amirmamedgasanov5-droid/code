package ing.galgaev.quran.objects;

import android.content.res.Resources;
import ing.galgaev.quran.R;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.UtilsTime;
import ing.galgaev.quran.dialog.DialogSoundFX;
import ing.galgaev.quran.intrface.ItemReminder;
import java.util.Date;

/* loaded from: classes.dex */
public class ModelTask implements ItemReminder {
    public static final int ACTION_ACTIVITY = 1;
    public static final int ACTION_NOTIFICATION = 0;
    public static final int COLOR_BIRCH = 5;
    public static final int COLOR_BLUE = 0;
    public static final int COLOR_GREEN = 1;
    public static final int COLOR_PINK = 4;
    public static final int COLOR_RED = 2;
    public static final int COLOR_YELOW = 3;
    public static final int IMPORTANCE_HIGH = 4;
    public static final int IMPORTANCE_LOW = 2;
    public static final int IMPORTANCE_MAX = 5;
    public static final int IMPORTANCE_MIN = 1;
    public static final int IMPORTANCE_NONE = 0;
    public static final int IMPORTANCE_NORMAL = 3;
    public static final String LINK_RANDOM = "random";
    public static final int REPEAT_DAYOFWEEK = 1;
    public static final int REPEAT_EVERYDAY = 0;
    public static final int REPEAT_ONETIME = 2;
    public static final int STATUS_CURRENT = 1;
    public static final int STATUS_DONE = 2;
    public static final int STATUS_OVERDUE = 0;
    public static final int TYPE_AZKAR = 1;
    public static final int TYPE_HADIS = 3;
    public static final int TYPE_NAMES = 2;
    public static final int TYPE_QURAN = 0;
    private int action;
    private int buffDay;
    private long date;
    private int dateStatus;
    private int daysInWeek;
    private String link;
    private int minutesPlus;
    private int preferences;
    private int priority;
    private int repeatMode;
    private int status;
    private long timeStamp;
    private String title;
    private int type;
    public static final String[] COLOR_BOX = {"Синий", "Зеленый", "Красный", "Желтый", "Розовый", "Березовый"};
    public static final String[] IMPORTANCE_LEVELS = {"Нет", "Минимальное", "Низкое", "Среднее", "Высокое", "Максимальное"};
    public static final String[] REPEAT_MODE = {"Ежедневно", "Дни недели", "Единично"};
    public static final String[] REMINDER_TYPS = {DialogSoundFX.FX_QURAN, "Azkar", "Names", "Hadith"};

    @Override // ing.galgaev.quran.intrface.ItemReminder
    public boolean isTask() {
        return true;
    }

    public int getDateStatus() {
        return this.dateStatus;
    }

    public void setDateStatus(int i) {
        this.dateStatus = i;
    }

    public ModelTask() {
        this.buffDay = -1;
        this.status = -1;
        this.timeStamp = new Date().getTime();
    }

    public ModelTask(String str, int i, int i2, int i3, int i4, int i5, long j, int i6, int i7, long j2, String str2, int i8) {
        this.buffDay = -1;
        this.title = str;
        this.type = i;
        this.action = i2;
        this.repeatMode = i3;
        this.minutesPlus = i4;
        this.daysInWeek = i5;
        this.date = j;
        this.priority = i6;
        this.status = i7;
        this.timeStamp = j2;
        this.link = str2;
        this.preferences = i8;
    }

    public String getDataArchiveDescription(Resources resources) {
        int repeatMode = getRepeatMode();
        if (repeatMode == 0) {
            return resources.getString(R.string.separator_everyday) + " - " + timeDescription(UtilsTime.getTime(this.date));
        }
        if (repeatMode == 1) {
            return weekDaysDescription(resources);
        }
        if (repeatMode != 2) {
            return null;
        }
        return resources.getString(R.string.separator_onetime) + " - " + typeDescription() + timeDescription(UtilsTime.getFullDate(this.date));
    }

    public String getDataDescription(Resources resources) {
        int repeatMode = getRepeatMode();
        if (repeatMode == 0) {
            return timeDescription(UtilsTime.getTime(this.date));
        }
        if (repeatMode == 1) {
            return weekDaysDescription(resources);
        }
        if (repeatMode != 2) {
            return null;
        }
        return timeDescription(UtilsTime.getFullDate(this.date));
    }

    private String weekDaysDescription(Resources resources) {
        boolean[] boolArrWeekDays = getBoolArrWeekDays();
        String str = "";
        for (int i = 0; i < 7; i++) {
            if (boolArrWeekDays[i]) {
                str = str + resources.getString(UtilsTime.WEEK[i]);
            }
        }
        if (str.length() == 0) {
            str = "... ";
        }
        return str + " - " + timeDescription(UtilsTime.getTime(this.date));
    }

    private String timeDescription(String str) {
        return this.date != 0 ? str : " ...";
    }

    private String typeDescription() {
        int type = getType();
        if (type == 0) {
            return "Quran ";
        }
        if (type == 1) {
            return "azkar ";
        }
        if (type == 2) {
            return "Names ";
        }
        if (type != 3) {
            return null;
        }
        return "hadith ";
    }

    public int getPriorityColor() {
        int priority = getPriority();
        if (priority == 0) {
            return (getStatus() == 1 || getStatus() == 0) ? R.color.priority_low : R.color.priority_low_selected;
        }
        if (priority == 1) {
            return (getStatus() == 1 || getStatus() == 0) ? R.color.priority_normal : R.color.priority_normal_selected;
        }
        if (priority == 2) {
            return (getStatus() == 1 || getStatus() == 0) ? R.color.priority_high : R.color.priority_high_selected;
        }
        if (priority == 3) {
            return (getStatus() == 1 || getStatus() == 0) ? R.color.priority_yellow : R.color.priority_yellow_selected;
        }
        if (priority == 4) {
            return (getStatus() == 1 || getStatus() == 0) ? R.color.priority_pink : R.color.priority_pink_selected;
        }
        if (priority != 5) {
            return 0;
        }
        return (getStatus() == 1 || getStatus() == 0) ? R.color.priority_birch : R.color.priority_birch_selected;
    }

    public String getTitle() {
        return this.title;
    }

    public void setTitle(String str) {
        this.title = str;
    }

    public int getType() {
        return this.type;
    }

    public void setType(int i) {
        this.type = i;
    }

    public int getAction() {
        return this.action;
    }

    public void setAction(int i) {
        this.action = i;
    }

    public long getDate() {
        return this.date;
    }

    public void setDate(long j) {
        this.date = j;
    }

    public int getRepeatMode() {
        return this.repeatMode;
    }

    public void setRepeatMode(int i) {
        this.repeatMode = i;
    }

    public int getPriority() {
        return this.priority;
    }

    public void setPriority(int i) {
        this.priority = i;
    }

    public int getStatus() {
        return this.status;
    }

    public void setStatus(int i) {
        this.status = i;
    }

    public long getTimeStamp() {
        return this.timeStamp;
    }

    public void setTimeStamp(long j) {
        this.timeStamp = j;
    }

    public String getLink() {
        return this.link;
    }

    public void setLink(String str) {
        this.link = str;
    }

    public int getIntDaysWeek() {
        return this.daysInWeek;
    }

    public void setIntDaysWeek(int i) {
        Log.d(Log.MY_LOGS, i + " установлен int недели ");
        this.daysInWeek = i;
    }

    public int getBuffWeekDay() {
        return this.buffDay;
    }

    public void setBuffWeekDay(int i) {
        this.buffDay = i;
    }

    public int getPreferences() {
        return this.preferences;
    }

    public void setPreferences(int i) {
        this.preferences = i;
    }

    public int getMinutesPlus() {
        return this.minutesPlus;
    }

    public void setMinutesPlus(int i) {
        this.minutesPlus = i;
    }

    public boolean[] getBoolArrWeekDays() {
        int intDaysWeek = getIntDaysWeek();
        Log.d(Log.MY_LOGS, "Convert int " + intDaysWeek);
        boolean[] zArr = new boolean[7];
        for (int i = 0; i < 7; i++) {
            boolean z = true;
            if (((1 << i) & intDaysWeek) == 0) {
                z = false;
            }
            zArr[i] = z;
        }
        return zArr;
    }

    public void convert_setWeekBoolArrToInt(boolean[] zArr) {
        int i = 0;
        for (int i2 = 0; i2 < 7; i2++) {
            if (zArr[i2]) {
                i |= 1 << i2;
            }
        }
        setIntDaysWeek(i);
    }
}
