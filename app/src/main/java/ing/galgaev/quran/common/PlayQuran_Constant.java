package ing.galgaev.quran.common;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.media.MediaExtractor;
import android.media.MediaFormat;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import java.io.File;
import java.io.IOException;

/* loaded from: classes.dex */
public class PlayQuran_Constant {
    public static final int BEZINT_ADD_MORE_CHTECI_INX = 22;
    public static final int BEZINT_ADD_MORE_CHTECI_NOT_FULLSET_BEGIN_INX = 26;
    public static final String SIMPLE_ADR = "SIMPLE";
    public String[] chteci_DB_names;
    public String[] chteci_random;
    public String[] chteci_values;
    public String[] chteci_values_bezinterval;
    private Context ctx;
    public String[] ru_new_timings_Names_massive;
    public String[] ru_tafsir_new_timings_Names_massive;
    public String[] ru_tafsir_timings_Names_massive;
    public String[] ru_timings_Names_massive;
    public static int[] CHTECposReconverted = {4, 7, 8, 9, 11, 13, 19, 21, 22, 23, 25, 27, 28, 30, 31, 33, 34, 35, 36, 39, 40, 46, 49, 50, 52, 56, 61, 66, 67, 69, 70, 71};
    static int[] adrJuzAr = {R.array.juze_start_1, R.array.juze_start_2, R.array.juze_start_3, R.array.juze_start_4, R.array.juze_start_5, R.array.juze_start_6, R.array.juze_start_7, R.array.juze_start_8, R.array.juze_start_9, R.array.juze_start_10, R.array.juze_start_11, R.array.juze_start_12, R.array.juze_start_13, R.array.juze_start_14, R.array.juze_start_15, R.array.juze_start_16, R.array.juze_start_17, R.array.juze_start_18, R.array.juze_start_19, R.array.juze_start_20, R.array.juze_start_21, R.array.juze_start_22, R.array.juze_start_23, R.array.juze_start_24, R.array.juze_start_25, R.array.juze_start_26, R.array.juze_start_27, R.array.juze_start_28, R.array.juze_start_29, R.array.juze_start_30};

    public int oshiblis_mp3_Juze(int i, int i2) {
        if ((i == 3) && (i2 == 92)) {
            return 4;
        }
        if ((i == 5) && (i2 == 82)) {
            return 6;
        }
        if ((i == 9) && (i2 == 93)) {
            return 10;
        }
        return (i == 45) & (i2 > 32) ? 26 : -1;
    }

    public void findBadSampleRate() {
        String path_vaiQuran = VaiFolder.getPath_vaiQuran(this.ctx);
        int i = 0;
        while (true) {
            int[] iArr = CHTECposReconverted;
            if (i >= iArr.length) {
                return;
            }
            int i2 = iArr[i];
            File file = new File(path_vaiQuran + this.ctx.getResources().getStringArray(R.array.chteci_value)[i2 - 1]);
            if (file.exists()) {
                Log.d(DB_GBookmarks.LOG_TAG, "Есть папка " + file.getName());
                deleteBadFiles(file);
            }
            i++;
        }
    }

    void deleteBadFiles(File file) {
        File[] listFiles = file.listFiles();
        if (listFiles == null || listFiles.length <= 1) {
            return;
        }
        for (File file2 : listFiles) {
            if (getSampleRate(file2.getPath()) < 32000) {
                file2.delete();
            }
        }
    }

    int getSampleRate(String str) {
        MediaExtractor mediaExtractor = new MediaExtractor();
        try {
            mediaExtractor.setDataSource(str);
            MediaFormat trackFormat = mediaExtractor.getTrackFormat(0);
            trackFormat.getInteger("bitrate");
            int integer = trackFormat.getInteger("sample-rate");
            Log.d(DB_GBookmarks.LOG_TAG, str + " Частота дискретизации " + integer);
            return integer;
        } catch (IOException e) {
            e.printStackTrace();
            return 0;
        } catch (NullPointerException e2) {
            e2.printStackTrace();
            return 0;
        }
    }

    public PlayQuran_Constant(Context context) {
        this.ctx = context;
        loadChteciStringArrays();
    }

    public static Bitmap getDefaultPlayerIcon(Context context) {
        try {
            return BitmapFactory.decodeResource(context.getResources(), R.drawable.icon_last, new BitmapFactory.Options());
        } catch (Error | Exception unused) {
            return null;
        }
    }

    private void loadChteciStringArrays() {
        Resources resources = this.ctx.getResources();
        this.chteci_DB_names = resources.getStringArray(R.array.chteci_db_timings);
        this.chteci_random = resources.getStringArray(R.array.chteci_random_read);
        this.ru_timings_Names_massive = resources.getStringArray(R.array.kulime_adr_massive);
        this.ru_new_timings_Names_massive = resources.getStringArray(R.array.kulinew_adr_massive);
        this.ru_tafsir_timings_Names_massive = resources.getStringArray(R.array.tafime_adr_massive);
        this.ru_tafsir_new_timings_Names_massive = resources.getStringArray(R.array.tafnewime_adr_massive);
        this.chteci_values_bezinterval = resources.getStringArray(R.array.chteci_value_bezinterval);
        this.chteci_values = resources.getStringArray(R.array.chteci_value);
    }

    public int getChtecIndex(boolean z, String str) {
        String[] strArr;
        if (z) {
            strArr = this.chteci_values_bezinterval;
        } else {
            strArr = this.chteci_values;
        }
        Log.d(Log.MY_LOGS, "ИЩУ  чтеца среди количества " + strArr.length);
        int length = strArr.length;
        int i = 0;
        int i2 = 0;
        while (true) {
            if (i >= length) {
                break;
            }
            String str2 = strArr[i];
            Log.d(Log.MY_LOGS, " чтец " + str2 + " нужен " + str);
            if (str2.equals(str)) {
                Log.d(Log.MY_LOGS, "НАШЕЛ Такого чтеца" + i2);
                break;
            }
            i2++;
            i++;
        }
        if (i2 > strArr.length - 1) {
            return -1;
        }
        return i2;
    }

    public String getImyaChteca(boolean z, int i) {
        if (i == -1) {
            return "";
        }
        return this.ctx.getResources().getStringArray(z ? R.array.chteci_timings_title_lv : R.array.chteci_title_lv)[i];
    }

    private void perechitatAyaTime() {
        for (int i : this.ctx.getResources().getIntArray(R.array.kulimeCUT)) {
            Log.d("TimesLog", "<item>" + (i - 522734) + "</item>");
        }
    }

    public int juze_number(int i, int i2) {
        int i3 = 0;
        while (i3 < 29) {
            if (i > 77) {
                return 30;
            }
            if ((i == 2) && (i2 > 252)) {
                return 3;
            }
            if ((i == 4) && (i2 > 147)) {
                return 6;
            }
            int oshiblis_mp3_Juze = oshiblis_mp3_Juze(i, i2);
            if (oshiblis_mp3_Juze != -1) {
                Log.d(DB_GBookmarks.LOG_TAG, "Неправильно Нарезали МП3 Файл не тот джуз " + i + "," + i2);
                return oshiblis_mp3_Juze;
            }
            int i4 = this.ctx.getResources().getIntArray(adrJuzAr[i3])[0];
            int i5 = i3 + 1;
            int[] intArray = this.ctx.getResources().getIntArray(adrJuzAr[i5]);
            int i6 = intArray[0];
            if (!((i > i4) & (i > i6))) {
                if (!((i >= i4) & (i < i6))) {
                    int i7 = intArray[1];
                    if ((i == i6) & (i >= i4)) {
                        if (i2 >= i7) {
                            return i3 + 2;
                        }
                    }
                }
                return i5;
            }
            i3 = i5;
        }
        return 0;
    }

    public String tafsirFile_number(int i, int i2) {
        if (i == 2) {
            if (i2 < 12) {
                return "002_001-011";
            }
            if (i2 < 24) {
                return "002_012-023";
            }
            if (i2 < 33) {
                return "002_024-032";
            }
            if (i2 < 47) {
                return "002_033-046";
            }
            if (i2 < 74) {
                return "002_047-073";
            }
            if (i2 < 88) {
                return "002_074-087";
            }
            if (i2 < 105) {
                return "002_088-104";
            }
            if (i2 < 120) {
                return "002_105-119";
            }
            if (i2 < 136) {
                return "002_120-135";
            }
            if (i2 < 142) {
                return "002_136-141";
            }
            if (i2 < 148) {
                return "002_142-147";
            }
            if (i2 < 157) {
                return "002_148-156";
            }
            if (i2 < 165) {
                return "002_157-164";
            }
            if (i2 < 176) {
                return "002_165-175";
            }
            if (i2 < 183) {
                return "002_176-182";
            }
            if (i2 < 195) {
                return "002_183-194";
            }
            if (i2 < 200) {
                return "002_194-199";
            }
            if (i2 < 213) {
                return "002_200-212";
            }
            if (i2 < 220) {
                return "002_213-219";
            }
            if (i2 < 229) {
                return "002_220-228";
            }
            if (i2 < 237) {
                return "002_229-236";
            }
            if (i2 < 253) {
                return "002_237-252";
            }
            if (i2 < 260) {
                return "002_253-259";
            }
            if (i2 < 274) {
                return "002_260-273";
            }
            if (i2 < 287) {
                return "002_274-286";
            }
        }
        if (i == 3) {
            if (i2 < 26) {
                return "003_001-025";
            }
            if (i2 < 55) {
                return "003_026-054";
            }
            if (i2 < 83) {
                return "003_055-082";
            }
            if (i2 < 113) {
                return "003_083-112";
            }
            if (i2 < 135) {
                return "003_112-134";
            }
            if (i2 < 153) {
                return "003_134-152";
            }
            if (i2 < 166) {
                return "003_153-165";
            }
            if (i2 < 185) {
                return "003_166-184";
            }
            if (i2 < 201) {
                return "003_185-200";
            }
        }
        if (i == 4) {
            if (i2 < 11) {
                return "004_001-010";
            }
            if (i2 < 13) {
                return "004_011-012";
            }
            if (i2 < 24) {
                return "004_013-023";
            }
            if (i2 < 35) {
                return "004_024-034";
            }
            if (i2 < 45) {
                return "004_035-044";
            }
            if (i2 < 63) {
                return "004_045-062";
            }
            if (i2 < 76) {
                return "004_063-075";
            }
            if (i2 < 84) {
                return "004_076-083";
            }
            if (i2 < 94) {
                return "004_084-093";
            }
            if (i2 < 102) {
                return "004_094-101";
            }
            if (i2 < 112) {
                return "004_102-111";
            }
            if (i2 < 132) {
                return "004_112-132";
            }
            if (i2 < 144) {
                return "004_133-143";
            }
            if (i2 < 163) {
                return "004_144-162";
            }
            if (i2 < 177) {
                return "004_163-176";
            }
        }
        if (i == 5) {
            if (i2 < 5) {
                return "005_001-004";
            }
            if (i2 < 14) {
                return "005_005-013";
            }
            if (i2 < 32) {
                return "005_014-031";
            }
            if (i2 < 49) {
                return "005_032-048";
            }
            if (i2 < 64) {
                return "005_049-063";
            }
            if (i2 < 85) {
                return "005_064-084";
            }
            if (i2 < 101) {
                return "005_085-100";
            }
            if (i2 < 121) {
                return "005_101-120";
            }
        }
        if (i == 6) {
            if (i2 < 20) {
                return "006_001-019";
            }
            if (i2 < 42) {
                return "006_020-041";
            }
            if (i2 < 62) {
                return "006_042-061";
            }
            if (i2 < 82) {
                return "006_062-081";
            }
            if (i2 < 97) {
                return "006_082-096";
            }
            if (i2 < 110) {
                return "006_097-109";
            }
            if (i2 < 126) {
                return "006_110-125";
            }
            if (i2 < 141) {
                return "006_126-140";
            }
            if (i2 < 151) {
                return "006_141-150";
            }
            if (i2 < 166) {
                return "006_151-165";
            }
        }
        if (i == 7) {
            if (i2 < 28) {
                return "007_001-027";
            }
            if (i2 < 44) {
                return "007_028-043";
            }
            if (i2 < 60) {
                return "007_044-059";
            }
            if (i2 < 80) {
                return "007_060-079";
            }
            if (i2 < 102) {
                return "007_080-101";
            }
            if (i2 < 136) {
                return "007_102-135";
            }
            if (i2 < 154) {
                return "007_136-153";
            }
            if (i2 < 169) {
                return "007_154-168";
            }
            if (i2 < 188) {
                return "007_169-187";
            }
            if (i2 < 207) {
                return "007_188-206";
            }
        }
        if (i == 8) {
            if (i2 < 24) {
                return "008_01-23";
            }
            if (i2 < 41) {
                return "008_24-40";
            }
            if (i2 < 60) {
                return "008_41-59";
            }
            if (i2 < 76) {
                return "008_60-75";
            }
        }
        if (i == 9) {
            if (i2 < 21) {
                return "009_001-020";
            }
            if (i2 < 32) {
                return "009_021-031";
            }
            if (i2 < 44) {
                return "009_032-043";
            }
            if (i2 < 62) {
                return "009_044-061";
            }
            if (i2 < 80) {
                return "009_062-079";
            }
            if (i2 < 100) {
                return "009_080-099";
            }
            if (i2 < 112) {
                return "009_100-111";
            }
            if (i2 < 130) {
                return "009_112-129";
            }
        }
        if (i == 10) {
            if (i2 < 18) {
                return "010_001-017";
            }
            if (i2 < 34) {
                return "010_018-033";
            }
            if (i2 < 58) {
                return "010_034-057";
            }
            if (i2 < 79) {
                return "010_058-078";
            }
            if (i2 < 110) {
                return "010_079-109";
            }
        }
        if (i == 11) {
            if (i2 < 21) {
                return "011_001-020";
            }
            if (i2 < 49) {
                return "011_021-048";
            }
            if (i2 < 74) {
                return "011_049-073";
            }
            if (i2 < 96) {
                return "011_074-095";
            }
            if (i2 < 124) {
                return "011_096-123";
            }
        }
        if (i == 12) {
            if (i2 < 26) {
                return "012_001-025";
            }
            if (i2 < 47) {
                return "012_026-046";
            }
            if (i2 < 77) {
                return "012_047-076";
            }
            if (i2 < 107) {
                return "012_077-106";
            }
            if (i2 < 112) {
                return "012_107-111";
            }
        }
        if (i == 13) {
            if (i2 < 15) {
                return "013_01-14";
            }
            if (i2 < 31) {
                return "013_15-30";
            }
            if (i2 < 44) {
                return "013_31-43";
            }
        }
        if (i == 14) {
            if (i2 < 16) {
                return "014_01-15";
            }
            if (i2 < 34) {
                return "014_16-33";
            }
            if (i2 < 53) {
                return "014_34-52";
            }
        }
        if (i == 15) {
            if (i2 < 39) {
                return "015_1-38";
            }
            if (i2 < 100) {
                return "015_39-99";
            }
        }
        if (i == 16) {
            if (i2 < 28) {
                return "016_001-027";
            }
            if (i2 < 56) {
                return "016_028-055";
            }
            if (i2 < 81) {
                return "016_056-080";
            }
            if (i2 < 98) {
                return "016_081-097";
            }
            if (i2 < 129) {
                return "016_098-128";
            }
        }
        if (i == 17) {
            if (i2 < 24) {
                return "017_001-023";
            }
            if (i2 < 45) {
                return "017_024-044";
            }
            if (i2 < 66) {
                return "017_045-065";
            }
            if (i2 < 88) {
                return "017_066-087";
            }
            if (i2 < 112) {
                return "017_088-111";
            }
        }
        if (i == 18) {
            if (i2 < 21) {
                return "018_001-020";
            }
            if (i2 < 37) {
                return "018_021-036";
            }
            if (i2 < 55) {
                return "018_037-054";
            }
            if (i2 < 82) {
                return "018_055-081";
            }
            if (i2 < 89) {
                return "018_082-088";
            }
            if (i2 < 111) {
                return "018_089-110";
            }
        }
        if (i == 19) {
            if (i2 < 30) {
                return "019_01-29";
            }
            if (i2 < 51) {
                return "019_30-50";
            }
            if (i2 < 69) {
                return "019_51-68";
            }
            if (i2 < 99) {
                return "019_69-98";
            }
        }
        if (i == 20) {
            if (i2 < 33) {
                return "020_001-032";
            }
            if (i2 < 64) {
                return "020_033-063";
            }
            if (i2 < 86) {
                return "020_064-085";
            }
            if (i2 < 115) {
                return "020_086-114";
            }
            if (i2 < 136) {
                return "020_115-135";
            }
        }
        if (i == 21) {
            if (i2 < 21) {
                return "021_001-020";
            }
            if (i2 < 36) {
                return "021_021-035";
            }
            if (i2 < 52) {
                return "021_036-051";
            }
            if (i2 < 87) {
                return "021_052-086";
            }
            if (i2 < 113) {
                return "021_087-112";
            }
        }
        if (i == 22) {
            if (i2 < 19) {
                return "022_01-18";
            }
            if (i2 < 40) {
                return "022_19-39";
            }
            if (i2 < 59) {
                return "022_40-58";
            }
            if (i2 < 79) {
                return "022_59-78";
            }
        }
        if (i == 23) {
            if (i2 < 27) {
                return "023_001-026";
            }
            if (i2 < 57) {
                return "023_027-056";
            }
            if (i2 < 84) {
                return "023_057-083";
            }
            if (i2 < 119) {
                return "023_084-118";
            }
        }
        if (i == 24) {
            if (i2 < 25) {
                return "024_01-24";
            }
            if (i2 < 36) {
                return "024_25-35";
            }
            if (i2 < 53) {
                return "024_36-52";
            }
            if (i2 < 65) {
                return "024_53-64";
            }
        }
        if (i == 25) {
            if (i2 < 19) {
                return "025_01-18";
            }
            if (i2 < 41) {
                return "025_19-40";
            }
            if (i2 < 63) {
                return "025_41-62";
            }
            if (i2 < 78) {
                return "025_63-77";
            }
        }
        if (i == 26) {
            if (i2 < 43) {
                return "026_001-042";
            }
            if (i2 < 114) {
                return "026_043-113";
            }
            if (i2 < 186) {
                return "026_114-185";
            }
            if (i2 < 228) {
                return "026_186-227";
            }
        }
        if (i == 27) {
            if (i2 < 21) {
                return "027_01-20";
            }
            if (i2 < 44) {
                return "027_21-43";
            }
            if (i2 < 66) {
                return "027_44-65";
            }
            if (i2 < 94) {
                return "027_66-93";
            }
        }
        if (i == 28) {
            if (i2 < 26) {
                return "028_01-25";
            }
            if (i2 < 51) {
                return "028_26-50";
            }
            if (i2 < 69) {
                return "028_51-68";
            }
            if (i2 < 89) {
                return "028_69-88";
            }
        }
        if (i == 29) {
            if (i2 < 24) {
                return "029_01-23";
            }
            if (i2 < 46) {
                return "029_24-45";
            }
            if (i2 < 70) {
                return "029_46-69";
            }
        }
        if (i == 30) {
            if (i2 < 32) {
                return "030_01-31";
            }
            if (i2 < 61) {
                return "030_32-60";
            }
        }
        if (i == 31) {
            if (i2 < 19) {
                return "031_01-18";
            }
            if (i2 < 35) {
                return "031_19-34";
            }
        }
        if (i == 32) {
            return "032";
        }
        if (i == 33) {
            if (i2 < 19) {
                return "033_01-18";
            }
            if (i2 < 37) {
                return "033_19-36";
            }
            if (i2 < 50) {
                return "033_37-49";
            }
            if (i2 < 74) {
                return "033_50-73";
            }
        }
        if (i == 34) {
            if (i2 < 20) {
                return "034_01-19";
            }
            if (i2 < 37) {
                return "034_20-36";
            }
            if (i2 < 55) {
                return "034_37-54";
            }
        }
        if (i == 35) {
            if (i2 < 24) {
                return "035_01-23";
            }
            if (i2 < 46) {
                return "035_24-45";
            }
        }
        if (i == 36) {
            if (i2 < 40) {
                return "036_01-39";
            }
            if (i2 < 84) {
                return "036_40-83";
            }
        }
        if (i == 37) {
            if (i2 < 61) {
                return "037_001-060";
            }
            if (i2 < 127) {
                return "037_061-126";
            }
            if (i2 < 183) {
                return "037_127-182";
            }
        }
        if (i == 38) {
            if (i2 < 41) {
                return "038_01-40";
            }
            if (i2 < 89) {
                return "038_41-88";
            }
        }
        if (i == 39) {
            if (i2 < 17) {
                return "039_01-16";
            }
            if (i2 < 36) {
                return "039_17-35";
            }
            if (i2 < 59) {
                return "039_36-58";
            }
            if (i2 < 76) {
                return "039_59-75";
            }
        }
        if (i == 40) {
            if (i2 < 16) {
                return "040_01-15";
            }
            if (i2 < 34) {
                return "040_16-33";
            }
            if (i2 < 61) {
                return "040_34-60";
            }
            if (i2 < 86) {
                return "040_61-85";
            }
        }
        if (i == 41) {
            if (i2 < 32) {
                return "041_01-31";
            }
            if (i2 < 55) {
                return "041_32-54";
            }
        }
        if (i == 42) {
            if (i2 < 24) {
                return "042_01-23";
            }
            if (i2 < 54) {
                return "042_24-53";
            }
        }
        if (i == 43) {
            if (i2 < 46) {
                return "043_01-45";
            }
            if (i2 < 90) {
                return "043_46-89";
            }
        }
        if (i == 44) {
            return "044";
        }
        if (i == 45) {
            return "045";
        }
        if (i == 46) {
            if (i2 < 17) {
                return "046_01-16";
            }
            if (i2 < 36) {
                return "046_17-35";
            }
        }
        if (i == 47) {
            if (i2 < 20) {
                return "047_01-19";
            }
            if (i2 < 39) {
                return "047_20-38";
            }
        }
        if (i == 48) {
            if (i2 < 25) {
                return "048_01-24";
            }
            if (i2 < 30) {
                return "048_25-29";
            }
        }
        if (i == 49) {
            return "049";
        }
        if (i == 50) {
            return "050";
        }
        if (i == 51) {
            if (i2 < 37) {
                return "051_01-36";
            }
            if (i2 < 61) {
                return "051_37-60";
            }
        }
        if (i == 52) {
            return "052";
        }
        if (i == 53) {
            if (i2 < 29) {
                return "053_01-28";
            }
            if (i2 < 63) {
                return "053_29-62";
            }
        }
        if (i == 54) {
            return "054";
        }
        if (i == 55) {
            return "055";
        }
        if (i == 56) {
            if (i2 < 62) {
                return "056_01-61";
            }
            if (i2 < 97) {
                return "056_62-96";
            }
        }
        if (i == 57) {
            if (i2 < 19) {
                return "057_01-18";
            }
            if (i2 < 30) {
                return "057_19-29";
            }
        }
        if (i == 58) {
            return "058";
        }
        if (i == 59) {
            if (i2 < 11) {
                return "059_01-10";
            }
            if (i2 < 25) {
                return "059_11-24";
            }
        }
        Log.d(DB_GBookmarks.LOG_TAG, " TAFSIR NAME SIMPLE!!!!!!!!!!!!!!!!!!!!!! ");
        return SIMPLE_ADR;
    }

    public static String tafsir_NEW_File_number(int i, int i2) {
        if (i == 2) {
            if (i2 < 11) {
                return "002_1-10";
            }
            if (i2 < 27) {
                return "002_11-26";
            }
            if (i2 < 37) {
                return "002_27-36";
            }
            if (i2 < 51) {
                return "002_37-50";
            }
            if (i2 < 81) {
                return "002_51-80";
            }
            if (i2 < 93) {
                return "002_81-92";
            }
            if (i2 < 112) {
                return "002_93-111";
            }
            if (i2 < 130) {
                return "002_112-129";
            }
            if (i2 < 139) {
                return "002_130-138";
            }
            if (i2 < 144) {
                return "002_139-143";
            }
            if (i2 < 151) {
                return "002_144-150";
            }
            if (i2 < 160) {
                return "002_151-159";
            }
            if (i2 < 165) {
                return "002_160-164";
            }
            if (i2 < 175) {
                return "002_165-174";
            }
            if (i2 < 181) {
                return "002_175-180";
            }
            if (i2 < 189) {
                return "002_181-188";
            }
            if (i2 < 197) {
                return "002_189-196";
            }
            if (i2 < 205) {
                return "002_197-204";
            }
            if (i2 < 215) {
                return "002_205-214";
            }
            if (i2 < 221) {
                return "002_215-220";
            }
            if (i2 < 229) {
                return "002_221-228";
            }
            if (i2 < 235) {
                return "002_229-234";
            }
            if (i2 < 251) {
                return "002_235-250";
            }
            if (i2 < 259) {
                return "002_251-258";
            }
            if (i2 < 267) {
                return "002_259-266";
            }
            if (i2 < 280) {
                return "002_267-279";
            }
            if (i2 < 287) {
                return "002_280-286";
            }
        }
        if (i == 3) {
            if (i2 < 18) {
                return "003_1-17";
            }
            if (i2 < 36) {
                return "003_18-35";
            }
            if (i2 < 71) {
                return "003_36-70";
            }
            if (i2 < 82) {
                return "003_71-81";
            }
            if (i2 < 107) {
                return "003_82-106";
            }
            if (i2 < 128) {
                return "003_107-127";
            }
            if (i2 < 140) {
                return "003_128-139";
            }
            if (i2 < 154) {
                return "003_140-153";
            }
            if (i2 < 165) {
                return "003_154-164";
            }
            if (i2 < 176) {
                return "003_165-175";
            }
            if (i2 < 187) {
                return "003_176-186";
            }
            if (i2 < 201) {
                return "003_187-200";
            }
        }
        if (i == 4) {
            if (i2 < 11) {
                return "004_1-10";
            }
            if (i2 < 13) {
                return "004_11-12";
            }
            if (i2 < 18) {
                return "004_13-17";
            }
            if (i2 < 25) {
                return "004_18-24";
            }
            if (i2 < 35) {
                return "004_25-34";
            }
            if (i2 < 44) {
                return "004_35-43";
            }
            if (i2 < 55) {
                return "004_44-54";
            }
            if (i2 < 70) {
                return "004_55-69";
            }
            if (i2 < 79) {
                return "004_70-78";
            }
            if (i2 < 90) {
                return "004_79-89";
            }
            if (i2 < 94) {
                return "004_90-93";
            }
            if (i2 < 101) {
                return "004_94-100";
            }
            if (i2 < 109) {
                return "004_101-108";
            }
            if (i2 < 117) {
                return "004_109-116";
            }
            if (i2 < 128) {
                return "004_117-127";
            }
            if (i2 < 136) {
                return "004_128-135";
            }
            if (i2 < 147) {
                return "004_136-146";
            }
            if (i2 < 163) {
                return "004_147-162";
            }
            if (i2 < 177) {
                return "004_163-176";
            }
        }
        if (i == 5) {
            if (i2 < 4) {
                return "005_1-3";
            }
            if (i2 < 7) {
                return "005_4-6";
            }
            if (i2 < 18) {
                return "005_7-17";
            }
            if (i2 < 39) {
                return "005_18-38";
            }
            if (i2 < 48) {
                return "005_39-47";
            }
            if (i2 < 57) {
                return "005_48-56";
            }
            if (i2 < 75) {
                return "005_57-74";
            }
            if (i2 < 97) {
                return "005_75-96";
            }
            if (i2 < 121) {
                return "005_97-120";
            }
        }
        if (i == 6) {
            if (i2 < 19) {
                return "006_1-18";
            }
            if (i2 < 40) {
                return "006_19-39";
            }
            if (i2 < 58) {
                return "006_40-57";
            }
            if (i2 < 72) {
                return "006_58-71";
            }
            if (i2 < 91) {
                return "006_72-90";
            }
            if (i2 < 100) {
                return "006_91-99";
            }
            if (i2 < 114) {
                return "006_100-113";
            }
            if (i2 < 125) {
                return "006_114-124";
            }
            if (i2 < 138) {
                return "006_125-137";
            }
            if (i2 < 147) {
                return "006_138-146";
            }
            if (i2 < 166) {
                return "006_147-165";
            }
        }
        if (i == 7) {
            if (i2 < 31) {
                return "007_1-30";
            }
            if (i2 < 44) {
                return "007_31-43";
            }
            if (i2 < 57) {
                return "007_44-56";
            }
            if (i2 < 74) {
                return "007_57-73";
            }
            if (i2 < 90) {
                return "007_74-89";
            }
            if (i2 < 115) {
                return "007_90-114";
            }
            if (i2 < 138) {
                return "007_115-137";
            }
            if (i2 < 153) {
                return "007_138-152";
            }
            if (i2 < 164) {
                return "007_153-163";
            }
            if (i2 < 180) {
                return "007_164-179";
            }
            if (i2 < 197) {
                return "007_180-196";
            }
            if (i2 < 207) {
                return "007_197-206";
            }
        }
        if (i == 8) {
            if (i2 < 20) {
                return "008_1-19";
            }
            if (i2 < 38) {
                return "008_20-37";
            }
            if (i2 < 53) {
                return "008_38-52";
            }
            if (i2 < 76) {
                return "008_53-75";
            }
        }
        if (i == 9) {
            if (i2 < 19) {
                return "009_1-18";
            }
            if (i2 < 33) {
                return "009_19-32";
            }
            if (i2 < 42) {
                return "009_33-41";
            }
            if (i2 < 60) {
                return "009_42-59";
            }
            if (i2 < 71) {
                return "009_60-70";
            }
            if (i2 < 84) {
                return "009_71-83";
            }
            if (i2 < 101) {
                return "009_84-100";
            }
            if (i2 < 112) {
                return "009_101-111";
            }
            if (i2 < 130) {
                return "009_112-129";
            }
        }
        if (i == 10) {
            if (i2 < 24) {
                return "010_1-23";
            }
            if (i2 < 59) {
                return "010_24-58";
            }
            if (i2 < 93) {
                return "010_59-92";
            }
            if (i2 < 110) {
                return "010_93-109";
            }
        }
        if (i == 11) {
            if (i2 < 18) {
                return "011_1-17";
            }
            if (i2 < 36) {
                return "011_18-35";
            }
            if (i2 < 61) {
                return "011_36-60";
            }
            if (i2 < 87) {
                return "011_61-86";
            }
            if (i2 < 105) {
                return "011_87-104";
            }
            if (i2 < 124) {
                return "011_105-123";
            }
        }
        if (i == 12) {
            if (i2 < 22) {
                return "012_1-21";
            }
            if (i2 < 42) {
                return "012_22-41";
            }
            if (i2 < 58) {
                return "012_42-57";
            }
            if (i2 < 101) {
                return "012_58-100";
            }
            if (i2 < 112) {
                return "012_101-111";
            }
        }
        if (i == 13) {
            if (i2 < 17) {
                return "013_1-16";
            }
            if (i2 < 30) {
                return "013_17-29";
            }
            if (i2 < 44) {
                return "013_30-43";
            }
        }
        if (i == 14) {
            if (i2 < 20) {
                return "014_1-19";
            }
            if (i2 < 35) {
                return "014_20-34";
            }
            if (i2 < 53) {
                return "014_35-52";
            }
        }
        if (i == 15) {
            if (i2 < 39) {
                return "015_1-38";
            }
            if (i2 < 100) {
                return "015_39-99";
            }
        }
        if (i == 16) {
            if (i2 < 28) {
                return "016_1-27";
            }
            if (i2 < 45) {
                return "016_28-44";
            }
            if (i2 < 67) {
                return "016_45-66";
            }
            if (i2 < 84) {
                return "016_67-83";
            }
            if (i2 < 98) {
                return "016_84-97";
            }
            if (i2 < 129) {
                return "016_98-128";
            }
        }
        if (i == 17) {
            if (i2 < 26) {
                return "017_1-25";
            }
            if (i2 < 45) {
                return "017_26-44";
            }
            if (i2 < 60) {
                return "017_45-59";
            }
            if (i2 < 78) {
                return "017_60-77";
            }
            if (i2 < 112) {
                return "017_78-111";
            }
        }
        if (i == 18) {
            if (i2 < 21) {
                return "018_1-20";
            }
            if (i2 < 35) {
                return "018_21-34";
            }
            if (i2 < 60) {
                return "018_35-59";
            }
            if (i2 < 83) {
                return "018_60-82";
            }
            if (i2 < 111) {
                return "018_83-110";
            }
        }
        if (i == 19) {
            if (i2 < 27) {
                return "019_1-26";
            }
            if (i2 < 48) {
                return "019_27-47";
            }
            if (i2 < 68) {
                return "019_48-67";
            }
            if (i2 < 99) {
                return "019_68-98";
            }
        }
        if (i == 20) {
            if (i2 < 36) {
                return "020_1-35";
            }
            if (i2 < 56) {
                return "020_36-55";
            }
            if (i2 < 80) {
                return "020_56-79";
            }
            if (i2 < 115) {
                return "020_80-114";
            }
            if (i2 < 136) {
                return "020_115-135";
            }
        }
        if (i == 21) {
            if (i2 < 23) {
                return "021_1-22";
            }
            if (i2 < 51) {
                return "021_23-50";
            }
            if (i2 < 81) {
                return "021_51-80";
            }
            if (i2 < 113) {
                return "021_81-112";
            }
        }
        if (i == 22) {
            if (i2 < 17) {
                return "022_1-16";
            }
            if (i2 < 38) {
                return "022_17-37";
            }
            if (i2 < 52) {
                return "022_38-51";
            }
            if (i2 < 65) {
                return "022_52-64";
            }
            if (i2 < 79) {
                return "022_65-78";
            }
        }
        if (i == 23) {
            if (i2 < 30) {
                return "023_1-29";
            }
            if (i2 < 63) {
                return "023_30-62";
            }
            if (i2 < 84) {
                return "023_63-83";
            }
            if (i2 < 119) {
                return "023_84-118";
            }
        }
        if (i == 24) {
            if (i2 < 20) {
                return "024_1-19";
            }
            if (i2 < 32) {
                return "024_20-31";
            }
            if (i2 < 38) {
                return "024_32-37";
            }
            if (i2 < 53) {
                return "024_38-52";
            }
            if (i2 < 65) {
                return "024_53-64";
            }
        }
        if (i == 25) {
            if (i2 < 17) {
                return "025_1-16";
            }
            if (i2 < 35) {
                return "025_17-34";
            }
            if (i2 < 63) {
                return "025_35-62";
            }
            if (i2 < 78) {
                return "025_63-77";
            }
        }
        if (i == 26) {
            if (i2 < 52) {
                return "026_1-51";
            }
            if (i2 < 123) {
                return "026_52-122";
            }
            if (i2 < 202) {
                return "026_123-201";
            }
            if (i2 < 228) {
                return "026_202-227";
            }
        }
        if (i == 27) {
            if (i2 < 20) {
                return "027_1-19";
            }
            if (i2 < 45) {
                return "027_20-44";
            }
            if (i2 < 65) {
                return "027_45-64";
            }
            if (i2 < 94) {
                return "027_65-93";
            }
        }
        if (i == 28) {
            if (i2 < 29) {
                return "028_1-28";
            }
            if (i2 < 48) {
                return "028_29-47";
            }
            if (i2 < 56) {
                return "028_48-55";
            }
            if (i2 < 76) {
                return "028_56-75";
            }
            if (i2 < 89) {
                return "028_76-88";
            }
        }
        if (i == 29) {
            if (i2 < 31) {
                return "029_1-30";
            }
            if (i2 < 50) {
                return "029_31-49";
            }
            if (i2 < 70) {
                return "029_50-69";
            }
        }
        if (i == 30) {
            if (i2 < 25) {
                return "030_1-24";
            }
            if (i2 < 40) {
                return "030_25-39";
            }
            if (i2 < 61) {
                return "030_40-60";
            }
        }
        if (i == 31) {
            if (i2 < 20) {
                return "031_1-19";
            }
            if (i2 < 35) {
                return "031_20-34";
            }
        }
        if (i == 33) {
            if (i2 < 14) {
                return "033_1-13";
            }
            if (i2 < 32) {
                return "033_14-31";
            }
            if (i2 < 40) {
                return "033_32-39";
            }
            if (i2 < 54) {
                return "033_40-53";
            }
            if (i2 < 74) {
                return "033_54-73";
            }
        }
        if (i == 34) {
            if (i2 < 20) {
                return "034_1-19";
            }
            if (i2 < 34) {
                return "034_20-33";
            }
            if (i2 < 55) {
                return "034_34-54";
            }
        }
        if (i == 35) {
            if (i2 < 27) {
                return "035_1-26";
            }
            if (i2 < 46) {
                return "035_27-45";
            }
        }
        if (i == 36) {
            if (i2 < 36) {
                return "036_1-35";
            }
            if (i2 < 62) {
                return "036_36-61";
            }
            if (i2 < 84) {
                return "036_62-83";
            }
        }
        if (i == 37) {
            if (i2 < 55) {
                return "037_1-54";
            }
            if (i2 < 112) {
                return "037_55-111";
            }
            if (i2 < 183) {
                return "037_112-182";
            }
        }
        if (i == 38) {
            if (i2 < 30) {
                return "038_1-29";
            }
            if (i2 < 44) {
                return "038_30-43";
            }
            if (i2 < 89) {
                return "038_44-88";
            }
        }
        if (i == 39) {
            if (i2 < 9) {
                return "039_1-8";
            }
            if (i2 < 23) {
                return "039_9-22";
            }
            if (i2 < 36) {
                return "039_23-35";
            }
            if (i2 < 49) {
                return "039_36-48";
            }
            if (i2 < 66) {
                return "039_49-65";
            }
            if (i2 < 76) {
                return "039_66-75";
            }
        }
        if (i == 40) {
            if (i2 < 15) {
                return "040_1-14";
            }
            if (i2 < 47) {
                return "040_15-46";
            }
            if (i2 < 63) {
                return "040_47-62";
            }
            if (i2 < 86) {
                return "040_63-85";
            }
        }
        if (i == 41) {
            if (i2 < 32) {
                return "041_1-31";
            }
            if (i2 < 55) {
                return "041_32-54";
            }
        }
        if (i == 42) {
            if (i2 < 19) {
                return "042_1-18";
            }
            if (i2 < 38) {
                return "042_19-37";
            }
            if (i2 < 54) {
                return "042_38-53";
            }
        }
        if (i == 43) {
            if (i2 < 33) {
                return "043_1-32";
            }
            if (i2 < 60) {
                return "043_33-59";
            }
            if (i2 < 90) {
                return "043_60-89";
            }
        }
        if (i == 46) {
            if (i2 < 17) {
                return "046_1-16";
            }
            if (i2 < 36) {
                return "046_17-35";
            }
        }
        if (i == 47) {
            if (i2 < 20) {
                return "047_1-19";
            }
            if (i2 < 39) {
                return "047_20-38";
            }
        }
        if (i == 48) {
            if (i2 < 26) {
                return "048_1-25";
            }
            if (i2 < 30) {
                return "048_26-29";
            }
        }
        if (i == 51) {
            if (i2 < 38) {
                return "051_1-37";
            }
            if (i2 < 61) {
                return "051_38-60";
            }
        }
        if (i == 57) {
            if (i2 < 17) {
                return "057_1-16";
            }
            if (i2 < 30) {
                return "057_17-29";
            }
        }
        if (i == 59) {
            if (i2 < 11) {
                return "059_1-10";
            }
            if (i2 < 25) {
                return "059_11-24";
            }
        }
        Log.d(DB_GBookmarks.LOG_TAG, " TAFSIR_NEW NAME SIMPLE!!!!!!!!!!!!!!!!!!!!!! ");
        return SIMPLE_ADR;
    }
}
