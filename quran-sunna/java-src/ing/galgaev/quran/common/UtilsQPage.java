package ing.galgaev.quran.common;

import android.content.Context;
import android.content.res.Resources;
import com.mta.tehreer.unicode.Script;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.service.BonusPlayerService;

/* loaded from: classes.dex */
public class UtilsQPage {
    public static final String ARRAY = "array";
    public static final String AYAH_IN_PAGES_RES_NAME = "stranica_cont";
    public static final String PACKAGE = "ing.galgaev.quran";
    public static final int[] PAGE_RUB = {-1, -1, -1, -1, 1, -1, 2, -1, 3, -1, 4, -1, -1, 5, -1, -1, 6, -1, 7, -1, -1, 8, -1, 9, -1, -1, 10, -1, 11, -1, -1, 12, -1, 13, -1, -1, 14, -1, 15, -1, -1, 16, -1, 17, -1, 18, -1, -1, 19, -1, 20, -1, -1, 21, -1, 22, -1, -1, 23, -1, -1, 24, -1, 25, -1, -1, 26, -1, 27, -1, -1, 28, -1, 29, -1, -1, 30, -1, 31, -1, -1, 32, -1, 33, -1, -1, 34, -1, 35, -1, -1, 36, -1, 37, -1, -1, 38, -1, -1, 39, -1, 40, -1, 41, -1, 42, -1, -1, 43, -1, -1, 44, -1, 45, -1, -1, 46, -1, 47, -1, 48, -1, -1, 49, -1, 50, -1, -1, 51, -1, -1, 52, -1, 53, -1, -1, 54, -1, -1, 55, -1, 56, -1, 57, -1, 58, -1, 59, -1, -1, 60, -1, -1, 61, -1, 62, -1, 63, -1, -1, -1, 64, -1, 65, -1, -1, 66, -1, -1, 67, -1, -1, 68, -1, 69, -1, 70, -1, 71, -1, -1, 72, -1, 73, -1, -1, 74, -1, 75, -1, -1, 76, -1, 77, -1, 78, -1, -1, 79, -1, 80, -1, -1, 81, -1, 82, -1, -1, 83, -1, -1, 84, -1, 85, -1, -1, 86, -1, 87, -1, -1, 88, -1, 89, -1, 90, -1, 91, -1, -1, 92, -1, 93, -1, -1, 94, -1, 95, -1, -1, -1, 96, -1, 97, -1, -1, 98, -1, 99, -1, -1, 100, -1, 101, -1, 102, -1, -1, 103, -1, -1, 104, -1, 105, -1, -1, 106, -1, -1, 107, -1, 108, -1, -1, 109, -1, 110, -1, -1, 111, -1, 112, -1, 113, -1, -1, 114, -1, 115, -1, -1, 116, -1, -1, 117, -1, 118, -1, 119, -1, -1, 120, -1, Script.OLD_PERMIC, -1, Script.PSALTER_PAHLAVI, -1, -1, Script.SIDDHAM, -1, -1, Script.KHUDAWADI, -1, -1, Script.TIRHUTA, -1, Script.WARANG_CITI, -1, Script.AHOM, -1, -1, 128, -1, Script.ANATOLIAN_HIEROGLYPHS, -1, Script.OLD_HUNGARIAN, -1, -1, Script.MULTANI, -1, -1, Script.SIGNWRITING, -1, Script.ADLAM, -1, Script.BHAIKSUKI, -1, -1, 135, -1, -1, Script.NEWA, -1, Script.OSAGE, -1, -1, Script.TANGUT, -1, -1, Script.MASARAM_GONDI, -1, Script.NUSHU, -1, Script.SOYOMBO, -1, Script.ZANABAZAR_SQUARE, -1, -1, Script.DOGRA, -1, -1, Script.GUNJALA_GONDI, -1, Script.MAKASAR, -1, -1, Script.MEDEFAIDRIN, -1, Script.HANIFI_ROHINGYA, -1, Script.SOGDIAN, -1, -1, Script.OLD_SOGDIAN, -1, -1, BonusPlayerService.PLAYER_REPEAT_OFF_STATUS, -1, BonusPlayerService.PLAYER_REPEAT_ON_STATUS, -1, -1, 152, -1, 153, -1, 154, -1, -1, 155, -1, -1, 156, -1, 157, -1, 158, -1, -1, 159, -1, -1, 160, -1, 161, -1, -1, 162, -1, -1, 163, -1, -1, 164, -1, 165, -1, -1, 166, -1, 167, -1, 168, -1, -1, 169, 170, -1, -1, 171, -1, 172, -1, 173, -1, -1, 174, -1, -1, 175, -1, -1, 176, -1, 177, -1, 178, -1, -1, 179, -1, 180, -1, -1, 181, -1, 182, -1, -1, 183, -1, -1, 184, -1, 185, -1, -1, 186, -1, 187, -1, -1, 188, -1, 189, -1, -1, BonusPlayerService.PLAY_OFF_STATUS, -1, 191, -1, -1, 192, -1, 193, -1, 194, -1, 195, -1, -1, 196, -1, 197, -1, -1, 198, -1, -1, BonusPlayerService.PLAYER_KILL_STATUS, -1, -1, 200, -1, -1, BonusPlayerService.DOWNLOAD_IN_PROCESS_STATUS, -1, 202, -1, -1, 203, -1, -1, 204, -1, BonusPlayerService.DOWNLOAD_FINISH_STATUS, -1, 206, -1, 207, -1, -1, 208, -1, 209, -1, 210, -1, -1, 211, -1, 212, -1, -1, 213, -1, 214, -1, -1, 215, -1, -1, 216, -1, 217, -1, -1, 218, -1, -1, 219, -1, -1, 220, 221, -1, -1, -1, 222, -1, 223, -1, 224, -1, 225, -1, 226, -1, -1, 227, -1, -1, 228, -1, -1, 229, -1, 230, -1, 231, -1, -1, 232, -1, -1, 233, -1, 234, -1, 235, -1, 236, -1, -1, 237, -1, 238, -1, -1, 239, -1, -1, -1, -1, -1};
    private final String[] allResNames;
    String[] firstSurAyaNumInPage;
    Resources res;
    private final String[] sursTitleNames;

    public int reverseNumPager(int i) {
        return (i - 604) * (-1);
    }

    public UtilsQPage(Context context) {
        this.res = context.getResources();
        this.allResNames = this.res.getStringArray(R.array.stranica_cont_names);
        this.sursTitleNames = this.res.getStringArray(R.array.Suri_names_perevod);
        this.firstSurAyaNumInPage = this.res.getStringArray(R.array.quran_paper_pages_start_aya);
    }

    public int[] getSuraNumFromNumPage(int i) {
        return string_SurAya_toArrInt(this.res.getStringArray(this.res.getIdentifier(AYAH_IN_PAGES_RES_NAME + i, "array", "ing.galgaev.quran"))[r4.length - 1]);
    }

    public static int[] splitSuraAya(String str) {
        String[] split = str.split(",");
        int[] iArr = new int[split.length];
        for (int i = 0; i < split.length; i++) {
            iArr[i] = Integer.parseInt(split[i]);
        }
        return iArr;
    }

    public static int[] string_SurAya_toArrInt(String str) {
        int indexOf = str.indexOf(",");
        return new int[]{Integer.parseInt(str.substring(0, indexOf)), Integer.parseInt(str.substring(indexOf + 1))};
    }

    public String getStartEndAyaOnePage(int i) {
        String[] stringArray = this.res.getStringArray(this.res.getIdentifier(AYAH_IN_PAGES_RES_NAME + i, "array", "ing.galgaev.quran"));
        int length = stringArray.length;
        String str = stringArray[1];
        String str2 = stringArray[length - 1];
        int[] string_SurAya_toArrInt = string_SurAya_toArrInt(str);
        int[] string_SurAya_toArrInt2 = string_SurAya_toArrInt(str2);
        StringBuilder sb = new StringBuilder();
        if (string_SurAya_toArrInt[0] == string_SurAya_toArrInt2[0]) {
            sb.append(this.sursTitleNames[string_SurAya_toArrInt[0] - 1] + UtilsTime.PROBEL + string_SurAya_toArrInt[1] + "-" + string_SurAya_toArrInt2[1]);
        } else {
            sb.append(this.sursTitleNames[string_SurAya_toArrInt[0] - 1] + "-" + this.sursTitleNames[string_SurAya_toArrInt2[0] - 1]);
        }
        return sb.toString();
    }

    public int[] getStartSuraAyaOnPage(int i) {
        return string_SurAya_toArrInt(this.res.getStringArray(this.res.getIdentifier(AYAH_IN_PAGES_RES_NAME + reverseNumPager(i), "array", "ing.galgaev.quran"))[1]);
    }

    public int getPageNumBySuraAya(int i, int i2) {
        for (int i3 = 1; i3 < 604; i3++) {
            int[] string_SurAya_toArrInt = string_SurAya_toArrInt(this.firstSurAyaNumInPage[i3]);
            if (i > 111) {
                return 604;
            }
            if (i <= string_SurAya_toArrInt[0]) {
                if (!((i2 > string_SurAya_toArrInt[1] - 1) & (i == string_SurAya_toArrInt[0]))) {
                    return i3;
                }
            }
        }
        return 1;
    }

    private void makeResFromLogs_programm() {
        int[] intArray = this.res.getIntArray(R.array.kol_ayatov);
        char c = 0;
        int i = 0;
        while (i < 604) {
            String[] strArr = this.firstSurAyaNumInPage;
            String str = strArr[i];
            String str2 = i != 603 ? strArr[i + 1] : "115,1";
            int[] string_SurAya_toArrInt = string_SurAya_toArrInt(str);
            int[] string_SurAya_toArrInt2 = string_SurAya_toArrInt(str2);
            int i2 = string_SurAya_toArrInt[c];
            int i3 = string_SurAya_toArrInt[1];
            int i4 = intArray[i2 - 1];
            StringBuilder sb = new StringBuilder();
            if (i2 == string_SurAya_toArrInt2[c]) {
                while (i3 < string_SurAya_toArrInt2[1]) {
                    sb.append("<item>" + i2 + "," + i3 + "</item>");
                    i3++;
                }
            } else {
                int i5 = string_SurAya_toArrInt2[c] - i2;
                int[] iArr = new int[i5 + 1];
                iArr[c] = (i4 - string_SurAya_toArrInt[1]) + 1;
                for (int i6 = 1; i6 < i5; i6++) {
                    iArr[i6] = intArray[(i6 - 1) + i2];
                }
                iArr[i5] = string_SurAya_toArrInt2[1] - 1;
                int i7 = 0;
                while (i7 < iArr.length) {
                    int i8 = iArr[i7];
                    for (int i9 = 0; i9 < i8; i9++) {
                        sb.append("<item>" + (i2 + i7) + "," + (i3 + i9) + "</item>");
                    }
                    i7++;
                    i3 = 1;
                }
            }
            StringBuilder sb2 = new StringBuilder();
            sb2.append("<string-array name=\"stranica_cont");
            i++;
            sb2.append(i);
            sb2.append("\">  <item><![CDATA[]]></item>\t ");
            sb2.append(sb.toString());
            sb2.append("</string-array>");
            Log.d(DB_GBookmarks.LOG_TAG, sb2.toString());
            c = 0;
        }
    }
}
