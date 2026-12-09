package ing.galgaev.quran.objects;

/* loaded from: classes.dex */
public class ModelShareQuran {
    String keyAyah;
    String keyPerevod;
    String keyTfs;
    int nAya;
    int nSura;
    String oneAyaTxt;
    String onePerevodTxt;
    String oneTafsirTxt;

    public ModelShareQuran(int i, int i2, String str, String str2, String str3, String str4, String str5, String str6) {
        this.nSura = i;
        this.nAya = i2;
        this.keyAyah = str;
        this.keyPerevod = str3;
        this.keyTfs = str5;
        this.oneAyaTxt = str2;
        this.onePerevodTxt = str4;
        this.oneTafsirTxt = str6;
    }

    public int get_nSura() {
        return this.nSura;
    }

    public int get_nAya() {
        return this.nAya;
    }

    public String getKeyAyah() {
        return this.keyAyah;
    }

    public String getKeyPerevod() {
        return this.keyPerevod;
    }

    public String getKeyTfs() {
        return this.keyTfs;
    }

    public String getOneTxtAya() {
        return this.oneAyaTxt;
    }

    public String getOneTxtPerevod() {
        return this.onePerevodTxt;
    }

    public void setTxtPerevod(String str) {
        this.onePerevodTxt = str;
    }

    public String getOneTxtTafsir() {
        return this.oneTafsirTxt;
    }
}
