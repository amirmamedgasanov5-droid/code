package com.github.msarhan.ummalqura.calendar;

import java.util.GregorianCalendar;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import java.util.TimeZone;

/* loaded from: classes.dex */
public class UmmalquraCalendar extends GregorianCalendar {
    public static final int JUMADA_AWWAL = 4;
    public static final int JUMADA_THANI = 5;
    public static final int MUHARRAM = 0;
    public static final int RABI_AWWAL = 2;
    public static final int RABI_THANI = 3;
    public static final int RAJAB = 6;
    public static final int RAMADHAN = 8;
    public static final int SAFAR = 1;
    public static final int SHAABAN = 7;
    public static final int SHAWWAL = 9;
    public static final int THUL_HIJJAH = 11;
    public static final int THUL_QIDAH = 10;
    protected int[] hFields;

    public UmmalquraCalendar() {
        this(TimeZone.getDefault(), Locale.getDefault());
    }

    public UmmalquraCalendar(Locale locale) {
        this(TimeZone.getDefault(), locale);
    }

    public UmmalquraCalendar(TimeZone timeZone, Locale locale) {
        super(timeZone, locale);
    }

    public UmmalquraCalendar(int i, int i2, int i3) {
        this(i, i2, i3, 0, 0, 0);
    }

    public UmmalquraCalendar(int i, int i2, int i3, int i4, int i5) {
        this(i, i2, i3, i4, i5, 0);
    }

    public UmmalquraCalendar(int i, int i2, int i3, int i4, int i5, int i6) {
        set(1, i);
        set(2, i2);
        set(5, i3);
        set(11, i4);
        set(12, i5);
        set(13, i6);
    }

    public static int lengthOfMonth(int i, int i2) {
        return UmmalquraGregorianConverter.getDaysInMonth(i, i2);
    }

    public static int lengthOfYear(int i) {
        int i2 = 0;
        for (int i3 = 0; i3 <= 11; i3++) {
            i2 += lengthOfMonth(i, i3);
        }
        return i2;
    }

    @Override // java.util.Calendar
    public int get(int i) {
        if (i == 1 || i == 2 || i == 5) {
            return this.hFields[i];
        }
        return super.get(i);
    }

    @Override // java.util.Calendar
    public void set(int i, int i2) {
        if (i == 1 || i == 2 || i == 5) {
            int[] hijri = UmmalquraGregorianConverter.toHijri(getTime());
            if (i == 1) {
                hijri[0] = i2;
            } else if (i == 2) {
                hijri[1] = i2;
            } else {
                hijri[2] = i2;
            }
            int[] gregorian = UmmalquraGregorianConverter.toGregorian(hijri[0], hijri[1], hijri[2]);
            super.set(1, gregorian[0]);
            super.set(2, gregorian[1]);
            super.set(5, gregorian[2]);
            complete();
            return;
        }
        super.set(i, i2);
    }

    public int lengthOfMonth() {
        return lengthOfMonth(get(1), get(2));
    }

    public int lengthOfYear() {
        return lengthOfYear(get(1));
    }

    @Override // java.util.Calendar
    public String getDisplayName(int i, int i2, Locale locale) {
        int i3;
        if (i == 2) {
            String[] fieldStrings = getFieldStrings(i, i2, new UmmalquraDateFormatSymbols(locale));
            if (fieldStrings == null || (i3 = get(i)) >= fieldStrings.length) {
                return null;
            }
            return fieldStrings[i3];
        }
        return super.getDisplayName(i, i2, locale);
    }

    @Override // java.util.Calendar
    public Map<String, Integer> getDisplayNames(int i, int i2, Locale locale) {
        if (i != 2) {
            return super.getDisplayNames(i, i2, locale);
        }
        if (i2 == 0) {
            Map<String, Integer> displayNamesImpl = getDisplayNamesImpl(i, 1, locale);
            Map<String, Integer> displayNamesImpl2 = getDisplayNamesImpl(i, 2, locale);
            if (displayNamesImpl == null) {
                return displayNamesImpl2;
            }
            if (displayNamesImpl2 != null) {
                displayNamesImpl.putAll(displayNamesImpl2);
            }
            return displayNamesImpl;
        }
        return getDisplayNamesImpl(i, i2, locale);
    }

    private Map<String, Integer> getDisplayNamesImpl(int i, int i2, Locale locale) {
        String[] fieldStrings = getFieldStrings(i, i2, new UmmalquraDateFormatSymbols(locale));
        if (fieldStrings == null) {
            return null;
        }
        HashMap hashMap = new HashMap();
        for (int i3 = 0; i3 < fieldStrings.length; i3++) {
            if (fieldStrings[i3].length() != 0) {
                hashMap.put(fieldStrings[i3], Integer.valueOf(i3));
            }
        }
        return hashMap;
    }

    private String[] getFieldStrings(int i, int i2, UmmalquraDateFormatSymbols ummalquraDateFormatSymbols) {
        if (i != 2) {
            return null;
        }
        if (1 == i2) {
            return ummalquraDateFormatSymbols.getShortMonths();
        }
        if (2 == i2) {
            return ummalquraDateFormatSymbols.getMonths();
        }
        return null;
    }

    @Override // java.util.GregorianCalendar, java.util.Calendar
    public boolean equals(Object obj) {
        return (obj instanceof UmmalquraCalendar) && super.equals(obj);
    }

    @Override // java.util.GregorianCalendar, java.util.Calendar
    public int hashCode() {
        return super.hashCode() ^ 622;
    }

    @Override // java.util.GregorianCalendar, java.util.Calendar
    protected void computeFields() {
        super.computeFields();
        if (this.hFields == null) {
            this.hFields = new int[((GregorianCalendar) this).fields.length];
        }
        int[] hijri = UmmalquraGregorianConverter.toHijri(this.time);
        int[] iArr = this.hFields;
        iArr[1] = hijri[0];
        iArr[2] = hijri[1];
        iArr[5] = hijri[2];
    }
}
