package ing.galgaev.quran.objects;

import ing.galgaev.quran.R;
import ing.galgaev.quran.intrface.ItemDua;
import java.util.Date;

/* loaded from: classes.dex */
public class ModelDua implements ItemDua {
    public static final int COLOR_BLUE = 0;
    public static final int COLOR_GREEN = 1;
    public static final int COLOR_RED = 2;
    public static final String[] PRIORITY_LEVELS = {"Синий", "Зеленый", "Красный"};
    public static final int STATUS_CURRENT = 1;
    public static final int STATUS_DONE = 2;
    public static final int STATUS_OVERDUE = 0;
    private String arabic;
    private String comment;
    private long date;
    private int dateStatus;
    private String perevod;
    private int priority;
    private int status;
    private long timeStamp;
    private String title;
    private String transliteration;

    @Override // ing.galgaev.quran.intrface.ItemDua
    public boolean isDua() {
        return true;
    }

    public ModelDua(String str, String str2, String str3, String str4, String str5, long j, int i, int i2, long j2) {
        this.title = str;
        this.arabic = str2;
        this.perevod = str3;
        this.transliteration = str4;
        this.comment = str5;
        this.date = j;
        this.priority = i;
        this.status = i2;
        this.timeStamp = j2;
    }

    public int getDateStatus() {
        return this.dateStatus;
    }

    public void setDateStatus(int i) {
        this.dateStatus = i;
    }

    public ModelDua() {
        this.status = -1;
        this.timeStamp = new Date().getTime();
    }

    public int getPriorityColor() {
        int priority = getPriority();
        if (priority == 0) {
            return (getStatus() == 1 || getStatus() == 0) ? R.color.priority_low : R.color.priority_low_selected;
        }
        if (priority == 1) {
            return (getStatus() == 1 || getStatus() == 0) ? R.color.priority_normal : R.color.priority_normal_selected;
        }
        if (priority != 2) {
            return 0;
        }
        return (getStatus() == 1 || getStatus() == 0) ? R.color.priority_high : R.color.priority_high_selected;
    }

    public String getTitle() {
        return this.title;
    }

    public String getArabic() {
        return this.arabic;
    }

    public void setArabic(String str) {
        this.arabic = str;
    }

    public String getPerevod() {
        return this.perevod;
    }

    public void setPerevod(String str) {
        this.perevod = str;
    }

    public String getTransliteration() {
        return this.transliteration;
    }

    public void setTransliteration(String str) {
        this.transliteration = str;
    }

    public String getComment() {
        return this.comment;
    }

    public void setComment(String str) {
        this.comment = str;
    }

    public void setTitle(String str) {
        this.title = str;
    }

    public long getDate() {
        return this.date;
    }

    public void setDate(long j) {
        this.date = j;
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
}
