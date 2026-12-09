package ing.galgaev.quran.common;

import android.content.Context;
import ing.galgaev.quran.R;
import ing.galgaev.quran.dialog.DialogMushaf;

/* loaded from: classes.dex */
public class KoranResBase {
    String[] ArabicTXT;
    String[] PerevodTXT;
    String[] TafsirTXT;
    Context ctx;
    int numberAYA;
    int numberSURA;
    int[] perevodADR;
    int[] suraADR;
    int[] tafsirADR;

    public KoranResBase(Context context) {
        this.perevodADR = new int[]{R.array.ru_kuliev1, R.array.ru_kuliev2, R.array.ru_kuliev3, R.array.ru_kuliev4, R.array.ru_kuliev5, R.array.ru_kuliev6, R.array.ru_kuliev7, R.array.ru_kuliev8, R.array.ru_kuliev9, R.array.ru_kuliev10, R.array.ru_kuliev11, R.array.ru_kuliev12, R.array.ru_kuliev13, R.array.ru_kuliev14, R.array.ru_kuliev15, R.array.ru_kuliev16, R.array.ru_kuliev17, R.array.ru_kuliev18, R.array.ru_kuliev19, R.array.ru_kuliev20, R.array.ru_kuliev21, R.array.ru_kuliev22, R.array.ru_kuliev23, R.array.ru_kuliev24, R.array.ru_kuliev25, R.array.ru_kuliev26, R.array.ru_kuliev27, R.array.ru_kuliev28, R.array.ru_kuliev29, R.array.ru_kuliev30, R.array.ru_kuliev31, R.array.ru_kuliev32, R.array.ru_kuliev33, R.array.ru_kuliev34, R.array.ru_kuliev35, R.array.ru_kuliev36, R.array.ru_kuliev37, R.array.ru_kuliev38, R.array.ru_kuliev39, R.array.ru_kuliev40, R.array.ru_kuliev41, R.array.ru_kuliev42, R.array.ru_kuliev43, R.array.ru_kuliev44, R.array.ru_kuliev45, R.array.ru_kuliev46, R.array.ru_kuliev47, R.array.ru_kuliev48, R.array.ru_kuliev49, R.array.ru_kuliev50, R.array.ru_kuliev51, R.array.ru_kuliev52, R.array.ru_kuliev53, R.array.ru_kuliev54, R.array.ru_kuliev55, R.array.ru_kuliev56, R.array.ru_kuliev57, R.array.ru_kuliev58, R.array.ru_kuliev59, R.array.ru_kuliev60, R.array.ru_kuliev61, R.array.ru_kuliev62, R.array.ru_kuliev63, R.array.ru_kuliev64, R.array.ru_kuliev65, R.array.ru_kuliev66, R.array.ru_kuliev67, R.array.ru_kuliev68, R.array.ru_kuliev69, R.array.ru_kuliev70, R.array.ru_kuliev71, R.array.ru_kuliev72, R.array.ru_kuliev73, R.array.ru_kuliev74, R.array.ru_kuliev75, R.array.ru_kuliev76, R.array.ru_kuliev77, R.array.ru_kuliev78, R.array.ru_kuliev79, R.array.ru_kuliev80, R.array.ru_kuliev81, R.array.ru_kuliev82, R.array.ru_kuliev83, R.array.ru_kuliev84, R.array.ru_kuliev85, R.array.ru_kuliev86, R.array.ru_kuliev87, R.array.ru_kuliev88, R.array.ru_kuliev89, R.array.ru_kuliev90, R.array.ru_kuliev91, R.array.ru_kuliev92, R.array.ru_kuliev93, R.array.ru_kuliev94, R.array.ru_kuliev95, R.array.ru_kuliev96, R.array.ru_kuliev97, R.array.ru_kuliev98, R.array.ru_kuliev99, R.array.ru_kuliev100, R.array.ru_kuliev101, R.array.ru_kuliev102, R.array.ru_kuliev103, R.array.ru_kuliev104, R.array.ru_kuliev105, R.array.ru_kuliev106, R.array.ru_kuliev107, R.array.ru_kuliev108, R.array.ru_kuliev109, R.array.ru_kuliev110, R.array.ru_kuliev111, R.array.ru_kuliev112, R.array.ru_kuliev113, R.array.ru_kuliev114};
        this.suraADR = new int[]{R.array.SuraUthmani1, R.array.SuraUthmani2, R.array.SuraUthmani3, R.array.SuraUthmani4, R.array.SuraUthmani5, R.array.SuraUthmani6, R.array.SuraUthmani7, R.array.SuraUthmani8, R.array.SuraUthmani9, R.array.SuraUthmani10, R.array.SuraUthmani11, R.array.SuraUthmani12, R.array.SuraUthmani13, R.array.SuraUthmani14, R.array.SuraUthmani15, R.array.SuraUthmani16, R.array.SuraUthmani17, R.array.SuraUthmani18, R.array.SuraUthmani19, R.array.SuraUthmani20, R.array.SuraUthmani21, R.array.SuraUthmani22, R.array.SuraUthmani23, R.array.SuraUthmani24, R.array.SuraUthmani25, R.array.SuraUthmani26, R.array.SuraUthmani27, R.array.SuraUthmani28, R.array.SuraUthmani29, R.array.SuraUthmani30, R.array.SuraUthmani31, R.array.SuraUthmani32, R.array.SuraUthmani33, R.array.SuraUthmani34, R.array.SuraUthmani35, R.array.SuraUthmani36, R.array.SuraUthmani37, R.array.SuraUthmani38, R.array.SuraUthmani39, R.array.SuraUthmani40, R.array.SuraUthmani41, R.array.SuraUthmani42, R.array.SuraUthmani43, R.array.SuraUthmani44, R.array.SuraUthmani45, R.array.SuraUthmani46, R.array.SuraUthmani47, R.array.SuraUthmani48, R.array.SuraUthmani49, R.array.SuraUthmani50, R.array.SuraUthmani51, R.array.SuraUthmani52, R.array.SuraUthmani53, R.array.SuraUthmani54, R.array.SuraUthmani55, R.array.SuraUthmani56, R.array.SuraUthmani57, R.array.SuraUthmani58, R.array.SuraUthmani59, R.array.SuraUthmani60, R.array.SuraUthmani61, R.array.SuraUthmani62, R.array.SuraUthmani63, R.array.SuraUthmani64, R.array.SuraUthmani65, R.array.SuraUthmani66, R.array.SuraUthmani67, R.array.SuraUthmani68, R.array.SuraUthmani69, R.array.SuraUthmani70, R.array.SuraUthmani71, R.array.SuraUthmani72, R.array.SuraUthmani73, R.array.SuraUthmani74, R.array.SuraUthmani75, R.array.SuraUthmani76, R.array.SuraUthmani77, R.array.SuraUthmani78, R.array.SuraUthmani79, R.array.SuraUthmani80, R.array.SuraUthmani81, R.array.SuraUthmani82, R.array.SuraUthmani83, R.array.SuraUthmani84, R.array.SuraUthmani85, R.array.SuraUthmani86, R.array.SuraUthmani87, R.array.SuraUthmani88, R.array.SuraUthmani89, R.array.SuraUthmani90, R.array.SuraUthmani91, R.array.SuraUthmani92, R.array.SuraUthmani93, R.array.SuraUthmani94, R.array.SuraUthmani95, R.array.SuraUthmani96, R.array.SuraUthmani97, R.array.SuraUthmani98, R.array.SuraUthmani99, R.array.SuraUthmani100, R.array.SuraUthmani101, R.array.SuraUthmani102, R.array.SuraUthmani103, R.array.SuraUthmani104, R.array.SuraUthmani105, R.array.SuraUthmani106, R.array.SuraUthmani107, R.array.SuraUthmani108, R.array.SuraUthmani109, R.array.SuraUthmani110, R.array.SuraUthmani111, R.array.SuraUthmani112, R.array.SuraUthmani113, R.array.SuraUthmani114};
        this.tafsirADR = new int[0];
        this.ctx = context;
    }

    public KoranResBase(Context context, int i, int i2) {
        this.perevodADR = new int[]{R.array.ru_kuliev1, R.array.ru_kuliev2, R.array.ru_kuliev3, R.array.ru_kuliev4, R.array.ru_kuliev5, R.array.ru_kuliev6, R.array.ru_kuliev7, R.array.ru_kuliev8, R.array.ru_kuliev9, R.array.ru_kuliev10, R.array.ru_kuliev11, R.array.ru_kuliev12, R.array.ru_kuliev13, R.array.ru_kuliev14, R.array.ru_kuliev15, R.array.ru_kuliev16, R.array.ru_kuliev17, R.array.ru_kuliev18, R.array.ru_kuliev19, R.array.ru_kuliev20, R.array.ru_kuliev21, R.array.ru_kuliev22, R.array.ru_kuliev23, R.array.ru_kuliev24, R.array.ru_kuliev25, R.array.ru_kuliev26, R.array.ru_kuliev27, R.array.ru_kuliev28, R.array.ru_kuliev29, R.array.ru_kuliev30, R.array.ru_kuliev31, R.array.ru_kuliev32, R.array.ru_kuliev33, R.array.ru_kuliev34, R.array.ru_kuliev35, R.array.ru_kuliev36, R.array.ru_kuliev37, R.array.ru_kuliev38, R.array.ru_kuliev39, R.array.ru_kuliev40, R.array.ru_kuliev41, R.array.ru_kuliev42, R.array.ru_kuliev43, R.array.ru_kuliev44, R.array.ru_kuliev45, R.array.ru_kuliev46, R.array.ru_kuliev47, R.array.ru_kuliev48, R.array.ru_kuliev49, R.array.ru_kuliev50, R.array.ru_kuliev51, R.array.ru_kuliev52, R.array.ru_kuliev53, R.array.ru_kuliev54, R.array.ru_kuliev55, R.array.ru_kuliev56, R.array.ru_kuliev57, R.array.ru_kuliev58, R.array.ru_kuliev59, R.array.ru_kuliev60, R.array.ru_kuliev61, R.array.ru_kuliev62, R.array.ru_kuliev63, R.array.ru_kuliev64, R.array.ru_kuliev65, R.array.ru_kuliev66, R.array.ru_kuliev67, R.array.ru_kuliev68, R.array.ru_kuliev69, R.array.ru_kuliev70, R.array.ru_kuliev71, R.array.ru_kuliev72, R.array.ru_kuliev73, R.array.ru_kuliev74, R.array.ru_kuliev75, R.array.ru_kuliev76, R.array.ru_kuliev77, R.array.ru_kuliev78, R.array.ru_kuliev79, R.array.ru_kuliev80, R.array.ru_kuliev81, R.array.ru_kuliev82, R.array.ru_kuliev83, R.array.ru_kuliev84, R.array.ru_kuliev85, R.array.ru_kuliev86, R.array.ru_kuliev87, R.array.ru_kuliev88, R.array.ru_kuliev89, R.array.ru_kuliev90, R.array.ru_kuliev91, R.array.ru_kuliev92, R.array.ru_kuliev93, R.array.ru_kuliev94, R.array.ru_kuliev95, R.array.ru_kuliev96, R.array.ru_kuliev97, R.array.ru_kuliev98, R.array.ru_kuliev99, R.array.ru_kuliev100, R.array.ru_kuliev101, R.array.ru_kuliev102, R.array.ru_kuliev103, R.array.ru_kuliev104, R.array.ru_kuliev105, R.array.ru_kuliev106, R.array.ru_kuliev107, R.array.ru_kuliev108, R.array.ru_kuliev109, R.array.ru_kuliev110, R.array.ru_kuliev111, R.array.ru_kuliev112, R.array.ru_kuliev113, R.array.ru_kuliev114};
        this.suraADR = new int[]{R.array.SuraUthmani1, R.array.SuraUthmani2, R.array.SuraUthmani3, R.array.SuraUthmani4, R.array.SuraUthmani5, R.array.SuraUthmani6, R.array.SuraUthmani7, R.array.SuraUthmani8, R.array.SuraUthmani9, R.array.SuraUthmani10, R.array.SuraUthmani11, R.array.SuraUthmani12, R.array.SuraUthmani13, R.array.SuraUthmani14, R.array.SuraUthmani15, R.array.SuraUthmani16, R.array.SuraUthmani17, R.array.SuraUthmani18, R.array.SuraUthmani19, R.array.SuraUthmani20, R.array.SuraUthmani21, R.array.SuraUthmani22, R.array.SuraUthmani23, R.array.SuraUthmani24, R.array.SuraUthmani25, R.array.SuraUthmani26, R.array.SuraUthmani27, R.array.SuraUthmani28, R.array.SuraUthmani29, R.array.SuraUthmani30, R.array.SuraUthmani31, R.array.SuraUthmani32, R.array.SuraUthmani33, R.array.SuraUthmani34, R.array.SuraUthmani35, R.array.SuraUthmani36, R.array.SuraUthmani37, R.array.SuraUthmani38, R.array.SuraUthmani39, R.array.SuraUthmani40, R.array.SuraUthmani41, R.array.SuraUthmani42, R.array.SuraUthmani43, R.array.SuraUthmani44, R.array.SuraUthmani45, R.array.SuraUthmani46, R.array.SuraUthmani47, R.array.SuraUthmani48, R.array.SuraUthmani49, R.array.SuraUthmani50, R.array.SuraUthmani51, R.array.SuraUthmani52, R.array.SuraUthmani53, R.array.SuraUthmani54, R.array.SuraUthmani55, R.array.SuraUthmani56, R.array.SuraUthmani57, R.array.SuraUthmani58, R.array.SuraUthmani59, R.array.SuraUthmani60, R.array.SuraUthmani61, R.array.SuraUthmani62, R.array.SuraUthmani63, R.array.SuraUthmani64, R.array.SuraUthmani65, R.array.SuraUthmani66, R.array.SuraUthmani67, R.array.SuraUthmani68, R.array.SuraUthmani69, R.array.SuraUthmani70, R.array.SuraUthmani71, R.array.SuraUthmani72, R.array.SuraUthmani73, R.array.SuraUthmani74, R.array.SuraUthmani75, R.array.SuraUthmani76, R.array.SuraUthmani77, R.array.SuraUthmani78, R.array.SuraUthmani79, R.array.SuraUthmani80, R.array.SuraUthmani81, R.array.SuraUthmani82, R.array.SuraUthmani83, R.array.SuraUthmani84, R.array.SuraUthmani85, R.array.SuraUthmani86, R.array.SuraUthmani87, R.array.SuraUthmani88, R.array.SuraUthmani89, R.array.SuraUthmani90, R.array.SuraUthmani91, R.array.SuraUthmani92, R.array.SuraUthmani93, R.array.SuraUthmani94, R.array.SuraUthmani95, R.array.SuraUthmani96, R.array.SuraUthmani97, R.array.SuraUthmani98, R.array.SuraUthmani99, R.array.SuraUthmani100, R.array.SuraUthmani101, R.array.SuraUthmani102, R.array.SuraUthmani103, R.array.SuraUthmani104, R.array.SuraUthmani105, R.array.SuraUthmani106, R.array.SuraUthmani107, R.array.SuraUthmani108, R.array.SuraUthmani109, R.array.SuraUthmani110, R.array.SuraUthmani111, R.array.SuraUthmani112, R.array.SuraUthmani113, R.array.SuraUthmani114};
        this.tafsirADR = new int[0];
        this.ctx = context;
        this.numberSURA = i;
        this.numberAYA = i2;
        getKoranResources();
    }

    public String getStringARABIC() {
        return this.ArabicTXT[this.numberAYA];
    }

    public String getStringPEREVOD() {
        return this.PerevodTXT[this.numberAYA];
    }

    public String getStringTAFSIR() {
        return this.TafsirTXT[this.numberAYA];
    }

    public String[] getMassArabic() {
        return this.ArabicTXT;
    }

    public String[] getMassPerevod() {
        return this.PerevodTXT;
    }

    public String[] getMassTafsir() {
        return this.TafsirTXT;
    }

    public void setSuraPos(int i) {
        this.numberSURA = i;
        getKoranResources();
    }

    public void setAyaPos(int i) {
        this.numberAYA = i;
    }

    public void setSura_AyaPos(int i, int i2) {
        this.numberSURA = i;
        this.numberAYA = i2;
        getKoranResources();
    }

    public int getSuraPos() {
        return this.numberSURA;
    }

    public int getAyaPos() {
        return this.numberAYA;
    }

    public void str_suraNum_z_ayaNum(String str) {
        int indexOf = str.indexOf(",");
        this.numberSURA = Integer.parseInt(str.substring(0, indexOf));
        this.numberAYA = Integer.parseInt(str.substring(indexOf + 1, str.length()));
        getKoranResources();
    }

    public String get_Sura_Aya_ChapterNames() {
        return this.ctx.getResources().getStringArray(R.array.Suri_names_transcription)[this.numberSURA - 1] + " - " + this.ctx.getResources().getStringArray(R.array.Suri_names_perevod)[this.numberSURA - 1] + (" : аят " + (this.numberAYA + 1));
    }

    private void getKoranResourcesByNames() {
        String str = DialogMushaf.Mushaf.Q_UTHMAN.key;
        String str2 = DialogMushaf.Mushaf.P_KULIEV_OLD.key;
        String str3 = DialogMushaf.Mushaf.T_SAADI_RU.key;
        int identifier = this.ctx.getResources().getIdentifier(str3 + this.numberSURA, "array", "ing.galgaev.quran");
        int identifier2 = this.ctx.getResources().getIdentifier(str + this.numberSURA, "array", "ing.galgaev.quran");
        int identifier3 = this.ctx.getResources().getIdentifier(str2 + this.numberSURA, "array", "ing.galgaev.quran");
        this.ctx.getResources().getIdentifier("tafsir_key" + this.numberSURA, "array", "ing.galgaev.quran");
        this.ArabicTXT = this.ctx.getResources().getStringArray(identifier2);
        this.PerevodTXT = this.ctx.getResources().getStringArray(identifier3);
        this.TafsirTXT = this.ctx.getResources().getStringArray(identifier);
    }

    private void getKoranResources() {
        this.ArabicTXT = this.ctx.getResources().getStringArray(this.suraADR[this.numberSURA - 1]);
        this.PerevodTXT = this.ctx.getResources().getStringArray(this.perevodADR[this.numberSURA - 1]);
        this.TafsirTXT = this.ctx.getResources().getStringArray(this.tafsirADR[this.numberSURA - 1]);
    }
}
