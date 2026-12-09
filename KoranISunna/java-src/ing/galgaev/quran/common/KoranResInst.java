package ing.galgaev.quran.common;

import android.content.Context;
import android.content.res.Resources;
import android.util.TypedValue;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.database.DB_Local_Text;
import ing.galgaev.quran.dialog.DialogMushaf;
import ing.galgaev.quran.menu.MenuF_Fonts;
import java.util.HashMap;
import java.util.Map;

/* loaded from: classes.dex */
public class KoranResInst {
    public static final String ARR = "array";
    public static final String PACK = "ing.galgaev.quran";
    private static KoranResInst instance;
    public Map<String, String[][]> cacheAllMushafMAP;
    public Map<String, String[]> cacheOneSuraMAP;
    private Context ctx;
    DB_Local_Text dbTexts;
    private int indexAYA;
    private int indexSURA;
    private int[] kol_aya_v_surah;
    private int[] kol_aya_v_surah_mushaf6;
    private int numberSURA;
    private Resources res;
    private String[] sur_names_arab;
    private String[] sur_names_rus;
    private String[] sur_names_transcript;
    TahrirGlobal tahrir;
    private String[] text_array_Arabic;
    private String[] text_array_Perevod;
    private String[] text_array_Tafsir;
    private int last_Sura_Index = -1;
    int[] perevodADR = {R.array.ru_kuliev1, R.array.ru_kuliev2, R.array.ru_kuliev3, R.array.ru_kuliev4, R.array.ru_kuliev5, R.array.ru_kuliev6, R.array.ru_kuliev7, R.array.ru_kuliev8, R.array.ru_kuliev9, R.array.ru_kuliev10, R.array.ru_kuliev11, R.array.ru_kuliev12, R.array.ru_kuliev13, R.array.ru_kuliev14, R.array.ru_kuliev15, R.array.ru_kuliev16, R.array.ru_kuliev17, R.array.ru_kuliev18, R.array.ru_kuliev19, R.array.ru_kuliev20, R.array.ru_kuliev21, R.array.ru_kuliev22, R.array.ru_kuliev23, R.array.ru_kuliev24, R.array.ru_kuliev25, R.array.ru_kuliev26, R.array.ru_kuliev27, R.array.ru_kuliev28, R.array.ru_kuliev29, R.array.ru_kuliev30, R.array.ru_kuliev31, R.array.ru_kuliev32, R.array.ru_kuliev33, R.array.ru_kuliev34, R.array.ru_kuliev35, R.array.ru_kuliev36, R.array.ru_kuliev37, R.array.ru_kuliev38, R.array.ru_kuliev39, R.array.ru_kuliev40, R.array.ru_kuliev41, R.array.ru_kuliev42, R.array.ru_kuliev43, R.array.ru_kuliev44, R.array.ru_kuliev45, R.array.ru_kuliev46, R.array.ru_kuliev47, R.array.ru_kuliev48, R.array.ru_kuliev49, R.array.ru_kuliev50, R.array.ru_kuliev51, R.array.ru_kuliev52, R.array.ru_kuliev53, R.array.ru_kuliev54, R.array.ru_kuliev55, R.array.ru_kuliev56, R.array.ru_kuliev57, R.array.ru_kuliev58, R.array.ru_kuliev59, R.array.ru_kuliev60, R.array.ru_kuliev61, R.array.ru_kuliev62, R.array.ru_kuliev63, R.array.ru_kuliev64, R.array.ru_kuliev65, R.array.ru_kuliev66, R.array.ru_kuliev67, R.array.ru_kuliev68, R.array.ru_kuliev69, R.array.ru_kuliev70, R.array.ru_kuliev71, R.array.ru_kuliev72, R.array.ru_kuliev73, R.array.ru_kuliev74, R.array.ru_kuliev75, R.array.ru_kuliev76, R.array.ru_kuliev77, R.array.ru_kuliev78, R.array.ru_kuliev79, R.array.ru_kuliev80, R.array.ru_kuliev81, R.array.ru_kuliev82, R.array.ru_kuliev83, R.array.ru_kuliev84, R.array.ru_kuliev85, R.array.ru_kuliev86, R.array.ru_kuliev87, R.array.ru_kuliev88, R.array.ru_kuliev89, R.array.ru_kuliev90, R.array.ru_kuliev91, R.array.ru_kuliev92, R.array.ru_kuliev93, R.array.ru_kuliev94, R.array.ru_kuliev95, R.array.ru_kuliev96, R.array.ru_kuliev97, R.array.ru_kuliev98, R.array.ru_kuliev99, R.array.ru_kuliev100, R.array.ru_kuliev101, R.array.ru_kuliev102, R.array.ru_kuliev103, R.array.ru_kuliev104, R.array.ru_kuliev105, R.array.ru_kuliev106, R.array.ru_kuliev107, R.array.ru_kuliev108, R.array.ru_kuliev109, R.array.ru_kuliev110, R.array.ru_kuliev111, R.array.ru_kuliev112, R.array.ru_kuliev113, R.array.ru_kuliev114};
    int[] suraSimpleADR = {R.array.SuraSimpleExch1, R.array.SuraSimpleExch2, R.array.SuraSimpleExch3, R.array.SuraSimpleExch4, R.array.SuraSimpleExch5, R.array.SuraSimpleExch6, R.array.SuraSimpleExch7, R.array.SuraSimpleExch8, R.array.SuraSimpleExch9, R.array.SuraSimpleExch10, R.array.SuraSimpleExch11, R.array.SuraSimpleExch12, R.array.SuraSimpleExch13, R.array.SuraSimpleExch14, R.array.SuraSimpleExch15, R.array.SuraSimpleExch16, R.array.SuraSimpleExch17, R.array.SuraSimpleExch18, R.array.SuraSimpleExch19, R.array.SuraSimpleExch20, R.array.SuraSimpleExch21, R.array.SuraSimpleExch22, R.array.SuraSimpleExch23, R.array.SuraSimpleExch24, R.array.SuraSimpleExch25, R.array.SuraSimpleExch26, R.array.SuraSimpleExch27, R.array.SuraSimpleExch28, R.array.SuraSimpleExch29, R.array.SuraSimpleExch30, R.array.SuraSimpleExch31, R.array.SuraSimpleExch32, R.array.SuraSimpleExch33, R.array.SuraSimpleExch34, R.array.SuraSimpleExch35, R.array.SuraSimpleExch36, R.array.SuraSimpleExch37, R.array.SuraSimpleExch38, R.array.SuraSimpleExch39, R.array.SuraSimpleExch40, R.array.SuraSimpleExch41, R.array.SuraSimpleExch42, R.array.SuraSimpleExch43, R.array.SuraSimpleExch44, R.array.SuraSimpleExch45, R.array.SuraSimpleExch46, R.array.SuraSimpleExch47, R.array.SuraSimpleExch48, R.array.SuraSimpleExch49, R.array.SuraSimpleExch50, R.array.SuraSimpleExch51, R.array.SuraSimpleExch52, R.array.SuraSimpleExch53, R.array.SuraSimpleExch54, R.array.SuraSimpleExch55, R.array.SuraSimpleExch56, R.array.SuraSimpleExch57, R.array.SuraSimpleExch58, R.array.SuraSimpleExch59, R.array.SuraSimpleExch60, R.array.SuraSimpleExch61, R.array.SuraSimpleExch62, R.array.SuraSimpleExch63, R.array.SuraSimpleExch64, R.array.SuraSimpleExch65, R.array.SuraSimpleExch66, R.array.SuraSimpleExch67, R.array.SuraSimpleExch68, R.array.SuraSimpleExch69, R.array.SuraSimpleExch70, R.array.SuraSimpleExch71, R.array.SuraSimpleExch72, R.array.SuraSimpleExch73, R.array.SuraSimpleExch74, R.array.SuraSimpleExch75, R.array.SuraSimpleExch76, R.array.SuraSimpleExch77, R.array.SuraSimpleExch78, R.array.SuraSimpleExch79, R.array.SuraSimpleExch80, R.array.SuraSimpleExch81, R.array.SuraSimpleExch82, R.array.SuraSimpleExch83, R.array.SuraSimpleExch84, R.array.SuraSimpleExch85, R.array.SuraSimpleExch86, R.array.SuraSimpleExch87, R.array.SuraSimpleExch88, R.array.SuraSimpleExch89, R.array.SuraSimpleExch90, R.array.SuraSimpleExch91, R.array.SuraSimpleExch92, R.array.SuraSimpleExch93, R.array.SuraSimpleExch94, R.array.SuraSimpleExch95, R.array.SuraSimpleExch96, R.array.SuraSimpleExch97, R.array.SuraSimpleExch98, R.array.SuraSimpleExch99, R.array.SuraSimpleExch100, R.array.SuraSimpleExch101, R.array.SuraSimpleExch102, R.array.SuraSimpleExch103, R.array.SuraSimpleExch104, R.array.SuraSimpleExch105, R.array.SuraSimpleExch106, R.array.SuraSimpleExch107, R.array.SuraSimpleExch108, R.array.SuraSimpleExch109, R.array.SuraSimpleExch110, R.array.SuraSimpleExch111, R.array.SuraSimpleExch112, R.array.SuraSimpleExch113, R.array.SuraSimpleExch114};
    int[] suraUthman = {R.array.SuraUthmani1, R.array.SuraUthmani2, R.array.SuraUthmani3, R.array.SuraUthmani4, R.array.SuraUthmani5, R.array.SuraUthmani6, R.array.SuraUthmani7, R.array.SuraUthmani8, R.array.SuraUthmani9, R.array.SuraUthmani10, R.array.SuraUthmani11, R.array.SuraUthmani12, R.array.SuraUthmani13, R.array.SuraUthmani14, R.array.SuraUthmani15, R.array.SuraUthmani16, R.array.SuraUthmani17, R.array.SuraUthmani18, R.array.SuraUthmani19, R.array.SuraUthmani20, R.array.SuraUthmani21, R.array.SuraUthmani22, R.array.SuraUthmani23, R.array.SuraUthmani24, R.array.SuraUthmani25, R.array.SuraUthmani26, R.array.SuraUthmani27, R.array.SuraUthmani28, R.array.SuraUthmani29, R.array.SuraUthmani30, R.array.SuraUthmani31, R.array.SuraUthmani32, R.array.SuraUthmani33, R.array.SuraUthmani34, R.array.SuraUthmani35, R.array.SuraUthmani36, R.array.SuraUthmani37, R.array.SuraUthmani38, R.array.SuraUthmani39, R.array.SuraUthmani40, R.array.SuraUthmani41, R.array.SuraUthmani42, R.array.SuraUthmani43, R.array.SuraUthmani44, R.array.SuraUthmani45, R.array.SuraUthmani46, R.array.SuraUthmani47, R.array.SuraUthmani48, R.array.SuraUthmani49, R.array.SuraUthmani50, R.array.SuraUthmani51, R.array.SuraUthmani52, R.array.SuraUthmani53, R.array.SuraUthmani54, R.array.SuraUthmani55, R.array.SuraUthmani56, R.array.SuraUthmani57, R.array.SuraUthmani58, R.array.SuraUthmani59, R.array.SuraUthmani60, R.array.SuraUthmani61, R.array.SuraUthmani62, R.array.SuraUthmani63, R.array.SuraUthmani64, R.array.SuraUthmani65, R.array.SuraUthmani66, R.array.SuraUthmani67, R.array.SuraUthmani68, R.array.SuraUthmani69, R.array.SuraUthmani70, R.array.SuraUthmani71, R.array.SuraUthmani72, R.array.SuraUthmani73, R.array.SuraUthmani74, R.array.SuraUthmani75, R.array.SuraUthmani76, R.array.SuraUthmani77, R.array.SuraUthmani78, R.array.SuraUthmani79, R.array.SuraUthmani80, R.array.SuraUthmani81, R.array.SuraUthmani82, R.array.SuraUthmani83, R.array.SuraUthmani84, R.array.SuraUthmani85, R.array.SuraUthmani86, R.array.SuraUthmani87, R.array.SuraUthmani88, R.array.SuraUthmani89, R.array.SuraUthmani90, R.array.SuraUthmani91, R.array.SuraUthmani92, R.array.SuraUthmani93, R.array.SuraUthmani94, R.array.SuraUthmani95, R.array.SuraUthmani96, R.array.SuraUthmani97, R.array.SuraUthmani98, R.array.SuraUthmani99, R.array.SuraUthmani100, R.array.SuraUthmani101, R.array.SuraUthmani102, R.array.SuraUthmani103, R.array.SuraUthmani104, R.array.SuraUthmani105, R.array.SuraUthmani106, R.array.SuraUthmani107, R.array.SuraUthmani108, R.array.SuraUthmani109, R.array.SuraUthmani110, R.array.SuraUthmani111, R.array.SuraUthmani112, R.array.SuraUthmani113, R.array.SuraUthmani114};
    int[] suraUthman_meQuran = {R.array.SuraUthmaniMe1, R.array.SuraUthmaniMe2, R.array.SuraUthmaniMe3, R.array.SuraUthmaniMe4, R.array.SuraUthmaniMe5, R.array.SuraUthmaniMe6, R.array.SuraUthmaniMe7, R.array.SuraUthmaniMe8, R.array.SuraUthmaniMe9, R.array.SuraUthmaniMe10, R.array.SuraUthmaniMe11, R.array.SuraUthmaniMe12, R.array.SuraUthmaniMe13, R.array.SuraUthmaniMe14, R.array.SuraUthmaniMe15, R.array.SuraUthmaniMe16, R.array.SuraUthmaniMe17, R.array.SuraUthmaniMe18, R.array.SuraUthmaniMe19, R.array.SuraUthmaniMe20, R.array.SuraUthmaniMe21, R.array.SuraUthmaniMe22, R.array.SuraUthmaniMe23, R.array.SuraUthmaniMe24, R.array.SuraUthmaniMe25, R.array.SuraUthmaniMe26, R.array.SuraUthmaniMe27, R.array.SuraUthmaniMe28, R.array.SuraUthmaniMe29, R.array.SuraUthmaniMe30, R.array.SuraUthmaniMe31, R.array.SuraUthmaniMe32, R.array.SuraUthmaniMe33, R.array.SuraUthmaniMe34, R.array.SuraUthmaniMe35, R.array.SuraUthmaniMe36, R.array.SuraUthmaniMe37, R.array.SuraUthmaniMe38, R.array.SuraUthmaniMe39, R.array.SuraUthmaniMe40, R.array.SuraUthmaniMe41, R.array.SuraUthmaniMe42, R.array.SuraUthmaniMe43, R.array.SuraUthmaniMe44, R.array.SuraUthmaniMe45, R.array.SuraUthmaniMe46, R.array.SuraUthmaniMe47, R.array.SuraUthmaniMe48, R.array.SuraUthmaniMe49, R.array.SuraUthmaniMe50, R.array.SuraUthmaniMe51, R.array.SuraUthmaniMe52, R.array.SuraUthmaniMe53, R.array.SuraUthmaniMe54, R.array.SuraUthmaniMe55, R.array.SuraUthmaniMe56, R.array.SuraUthmaniMe57, R.array.SuraUthmaniMe58, R.array.SuraUthmaniMe59, R.array.SuraUthmaniMe60, R.array.SuraUthmaniMe61, R.array.SuraUthmaniMe62, R.array.SuraUthmaniMe63, R.array.SuraUthmaniMe64, R.array.SuraUthmaniMe65, R.array.SuraUthmaniMe66, R.array.SuraUthmaniMe67, R.array.SuraUthmaniMe68, R.array.SuraUthmaniMe69, R.array.SuraUthmaniMe70, R.array.SuraUthmaniMe71, R.array.SuraUthmaniMe72, R.array.SuraUthmaniMe73, R.array.SuraUthmaniMe74, R.array.SuraUthmaniMe75, R.array.SuraUthmaniMe76, R.array.SuraUthmaniMe77, R.array.SuraUthmaniMe78, R.array.SuraUthmaniMe79, R.array.SuraUthmaniMe80, R.array.SuraUthmaniMe81, R.array.SuraUthmaniMe82, R.array.SuraUthmaniMe83, R.array.SuraUthmaniMe84, R.array.SuraUthmaniMe85, R.array.SuraUthmaniMe86, R.array.SuraUthmaniMe87, R.array.SuraUthmaniMe88, R.array.SuraUthmaniMe89, R.array.SuraUthmaniMe90, R.array.SuraUthmaniMe91, R.array.SuraUthmaniMe92, R.array.SuraUthmaniMe93, R.array.SuraUthmaniMe94, R.array.SuraUthmaniMe95, R.array.SuraUthmaniMe96, R.array.SuraUthmaniMe97, R.array.SuraUthmaniMe98, R.array.SuraUthmaniMe99, R.array.SuraUthmaniMe100, R.array.SuraUthmaniMe101, R.array.SuraUthmaniMe102, R.array.SuraUthmaniMe103, R.array.SuraUthmaniMe104, R.array.SuraUthmaniMe105, R.array.SuraUthmaniMe106, R.array.SuraUthmaniMe107, R.array.SuraUthmaniMe108, R.array.SuraUthmaniMe109, R.array.SuraUthmaniMe110, R.array.SuraUthmaniMe111, R.array.SuraUthmaniMe112, R.array.SuraUthmaniMe113, R.array.SuraUthmaniMe114};

    public static synchronized KoranResInst getInstance(Context context) {
        KoranResInst koranResInst;
        synchronized (KoranResInst.class) {
            if (instance == null) {
                instance = new KoranResInst(context.getApplicationContext());
                Log.d(DB_GBookmarks.LOG_TAG, "Создан Новый объект KoranResInst");
            } else {
                Log.d(DB_GBookmarks.LOG_TAG, "Вернули существующий объект - KoranResInst");
            }
            koranResInst = instance;
        }
        return koranResInst;
    }

    private KoranResInst(Context context) {
        this.ctx = context;
        this.res = this.ctx.getResources();
        suraNames();
        this.tahrir = new TahrirGlobal(this.ctx);
        this.dbTexts = new DB_Local_Text(this.ctx);
        this.cacheAllMushafMAP = new HashMap();
        this.cacheOneSuraMAP = new HashMap();
    }

    public int getTahrirFontID(String str) {
        return this.tahrir.getFontIDbyName(str);
    }

    public static int convertSpToPixels(Context context, int i) {
        return (int) TypedValue.applyDimension(2, i, context.getResources().getDisplayMetrics());
    }

    public static int convertPixelToSp(Context context, int i) {
        return Math.round(i / context.getResources().getDisplayMetrics().scaledDensity);
    }

    public String[] getOneSuraTextByNameKey(String str, int i) {
        if (DialogMushaf.isTextFromRes(str)) {
            Resources resources = this.res;
            return resources.getStringArray(resources.getIdentifier(str + i, "array", "ing.galgaev.quran"));
        }
        return getOneSuraFromDB(str, i);
    }

    public String[] getOneSuraFromDB(String str, int i) {
        String str2 = str + i;
        if (this.cacheOneSuraMAP.containsKey(str2)) {
            return this.cacheOneSuraMAP.get(str2);
        }
        String[] suraArStringByNameDB = this.dbTexts.getSuraArStringByNameDB(str, i);
        this.cacheOneSuraMAP.put(str2, suraArStringByNameDB);
        return suraArStringByNameDB;
    }

    public String[] getTextByNameKey(String str, int i) {
        if (DialogMushaf.isTextFromRes(str)) {
            Resources resources = this.res;
            return resources.getStringArray(resources.getIdentifier(str + i, "array", "ing.galgaev.quran"));
        }
        if (this.cacheAllMushafMAP.containsKey(str)) {
            return this.cacheAllMushafMAP.get(str)[i - 1];
        }
        return getAllMushafFromDB(str, i);
    }

    public String[] getAllMushafFromDB(String str, int i) {
        this.cacheAllMushafMAP.put(str, this.dbTexts.getMushafAllStringByNameDB(str));
        return this.cacheAllMushafMAP.get(str)[i - 1];
    }

    public void clearCache() {
        this.cacheOneSuraMAP.clear();
        this.cacheAllMushafMAP.clear();
    }

    private void suraNames() {
        this.sur_names_arab = this.ctx.getResources().getStringArray(R.array.Suri_names_arab);
        this.sur_names_transcript = this.ctx.getResources().getStringArray(R.array.Suri_names_transcription);
        this.sur_names_rus = this.ctx.getResources().getStringArray(R.array.Suri_names_perevod);
        this.kol_aya_v_surah = this.ctx.getResources().getIntArray(R.array.kol_ayatov);
        this.kol_aya_v_surah_mushaf6 = this.ctx.getResources().getIntArray(R.array.kol_ayatov_mushaf6);
    }

    public static String replaceHarf(String str) {
        return str.replace("رَٰ", "رَ\u200cٰ").replace("زَٰ", "زَ\u200cٰ").replace("دَٰ", "دَ\u200cٰ").replace("ذَٰ", "ذَ\u200cٰ").replace("وَٰ", "وَ\u200cٰ").replace("رَّٰ", "رَّ\u200bٰ").replace("زَّٰ", "زَّ\u200bٰ").replace("دَّٰ", "دَّ\u200bٰ").replace("ذَّٰ", "ذَّ\u200bٰ").replace("وَّٰ", "وَّ\u200bٰ").replace("َٰ", "َـٰ");
    }

    public String[] getSursTitles_Arabic() {
        return this.sur_names_arab;
    }

    public String getSurTitleOne_Arabic(int i) {
        return this.sur_names_arab[i];
    }

    public String[] getSursTitles_Perevod() {
        return this.sur_names_rus;
    }

    public String getSurTitleOne_Perevod(int i) {
        return this.sur_names_rus[i];
    }

    public String[] getSursTitles_Transliteration() {
        return this.sur_names_transcript;
    }

    public String getSurTitleOne_Transliteration(int i) {
        return this.sur_names_transcript[i];
    }

    public int[] getKol_aya_v_surah() {
        return this.kol_aya_v_surah;
    }

    public int[] getKol_aya_v_surah_mushaf6() {
        return this.kol_aya_v_surah_mushaf6;
    }

    public static boolean isLongAlifFont(String str) {
        return !str.equals(MenuF_Fonts.Q_FONT_8);
    }

    public String getStringARABIC(boolean z) {
        if (z) {
            return replaceHarf(this.text_array_Arabic[this.indexAYA]);
        }
        return this.text_array_Arabic[this.indexAYA];
    }

    public String getStringPEREVOD() {
        return this.text_array_Perevod[this.indexAYA];
    }

    public String getStringTAFSIR() {
        return this.text_array_Tafsir[this.indexAYA];
    }

    public void setSuraPos(int i) {
        this.numberSURA = i;
        this.indexSURA = i - 1;
        getKoranResources();
    }

    public void setAyaIndex(int i) {
        this.indexAYA = i;
    }

    public void setSura_AyaPos(int i, int i2) {
        this.numberSURA = i;
        this.indexSURA = i - 1;
        this.indexAYA = i2;
        getKoranResources();
    }

    public int getSuraPos() {
        return this.numberSURA;
    }

    public int getAyaNum() {
        return this.indexAYA + 1;
    }

    public int getAyaIndex() {
        return this.indexAYA;
    }

    public void str_numSURA_z_numAYA(String str) {
        int indexOf = str.indexOf(",");
        setSuraN(str.substring(0, indexOf));
        setAyaN(str.substring(indexOf + 1, str.length()));
        getKoranResources(false);
    }

    private void setSuraN(String str) {
        setSuraN(Integer.parseInt(str));
    }

    private void setSuraN(int i) {
        this.numberSURA = i;
        this.indexSURA = i - 1;
    }

    private void setAyaN(String str) {
        setAyaN(Integer.parseInt(str));
    }

    private void setAyaN(int i) {
        this.indexAYA = i - 1;
    }

    /* renamed from: get_Сomments_Sura_Aya_ChapterNames, reason: contains not printable characters */
    public String m8get_omments_Sura_Aya_ChapterNames() {
        return "<![CDATA[<font color=\"#914951\"></font><br/>&nbsp;&nbsp;<small><small><font face=\"serif\" ><i>" + this.sur_names_transcript[this.indexSURA] + " - " + this.sur_names_rus[this.indexSURA] + (" : аят " + (this.indexAYA + 1)) + "</i></font></small></small>]]>";
    }

    public String get_Sura_Aya_ChapterNames() {
        return this.sur_names_transcript[this.indexSURA] + " - " + this.sur_names_rus[this.indexSURA] + (" : аят " + (this.indexAYA + 1));
    }

    private void getKoranResources() {
        getKoranResources(true);
    }

    private void getKoranResources(boolean z) {
        int i = this.last_Sura_Index;
        int i2 = this.indexSURA;
        if (i != i2) {
            this.text_array_Arabic = this.res.getStringArray(this.suraUthman_meQuran[i2]);
            this.text_array_Perevod = this.res.getStringArray(this.perevodADR[this.indexSURA]);
            if (z) {
                this.text_array_Tafsir = getOneSuraFromDB(DB_Local_Text.DB_NAME_SAADI_RU, this.numberSURA);
            }
            this.last_Sura_Index = this.indexSURA;
        }
    }
}
