package ing.galgaev.quran.common;

import com.github.msarhan.ummalqura.calendar.UmmalquraCalendar;
import ing.galgaev.quran.R;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.GregorianCalendar;

/* loaded from: classes.dex */
public class UtilsTime {
    public static final String PROBEL = " ";
    public static final int[] WEEK = {R.string.week_sun, R.string.week_mon, R.string.week_tues, R.string.week_wednes, R.string.week_thurs, R.string.week_fri, R.string.week_satur};
    public static final int[] WEEKFULL = {R.string.week_sunday, R.string.week_monday, R.string.week_tuesday, R.string.week_saturday, R.string.week_thursday, R.string.week_friday, R.string.week_saturday};

    private static String getMonthNameRu(int i) {
        switch (i) {
            case 0:
                return " Мухаррам ";
            case 1:
                return " Сафар ";
            case 2:
                return " Раби' аль-Авваль ";
            case 3:
                return " Раби' ас-Сани ";
            case 4:
                return " Джумада аль-Уля ";
            case 5:
                return " Джумада ас-Сани ";
            case 6:
                return " Раджаб ";
            case 7:
                return " Ша'бан ";
            case 8:
                return " Рамадан ";
            case 9:
                return " Шавваль ";
            case 10:
                return " Зуль-Кы'да ";
            case 11:
                return " Зуль-Хиджа ";
            default:
                return "месяц";
        }
    }

    public static String getFullDate(long j) {
        return new SimpleDateFormat("dd.MM.yy - HH:mm").format(Long.valueOf(j));
    }

    public static String getDate(long j) {
        return new SimpleDateFormat("dd.MM.yy").format(Long.valueOf(j));
    }

    public static String getTime(long j) {
        return new SimpleDateFormat("HH:mm").format(Long.valueOf(j));
    }

    private static Calendar getHijraDate(int i, int i2, int i3) {
        GregorianCalendar gregorianCalendar = new GregorianCalendar(i, i2, i3);
        UmmalquraCalendar ummalquraCalendar = new UmmalquraCalendar();
        ummalquraCalendar.setTime(gregorianCalendar.getTime());
        return ummalquraCalendar;
    }

    public static String getDateHijraDMY(long j) {
        return getDateHijraDMY(j, System.getProperty("line.separator"));
    }

    public static String getDateHijraDMY(long j, String str) {
        Calendar calendar = Calendar.getInstance();
        calendar.setTimeInMillis(j);
        Calendar hijraDate = getHijraDate(calendar.get(1), calendar.get(2), calendar.get(5));
        return String.valueOf(hijraDate.get(5)) + getMonthNameRu(hijraDate.get(2)) + str + hijraDate.get(1) + " г.х.";
    }

    public static String getDateHijraDMY(int i, int i2, int i3) {
        Calendar hijraDate = getHijraDate(i, i2, i3);
        return String.valueOf(hijraDate.get(5)) + getMonthNameRu(hijraDate.get(2)) + hijraDate.get(1) + " г.х.";
    }

    public static String getNowDateHijraDMY() {
        return getNowDateHijraDMY(System.getProperty("line.separator"));
    }

    public static String getNowDateHijraDMY(String str) {
        Calendar calendar = Calendar.getInstance();
        Calendar hijraDate = getHijraDate(calendar.get(1), calendar.get(2), calendar.get(5));
        return String.valueOf(hijraDate.get(5)) + getMonthNameRu(hijraDate.get(2)) + str + hijraDate.get(1) + " г.х.";
    }

    public static String getNowDateHijraMD() {
        Calendar calendar = Calendar.getInstance();
        Calendar hijraDate = getHijraDate(calendar.get(1), calendar.get(2), calendar.get(5));
        return getMonthNameRu(hijraDate.get(2)) + hijraDate.get(5);
    }
}
