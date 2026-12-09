package ing.galgaev.quran.objects;

import android.content.Context;
import android.graphics.Typeface;
import ing.galgaev.quran.dialog.DialogMushaf;

/* loaded from: classes.dex */
public class SOElement {
    static final String MAIL_ACADEMY = "hqaweb@gmail.com";
    static final String MAIL_ADEL = "abu-adel@mail.ru";
    static final String MAIL_KULIEV = "elmir.guliyev@gmail.com";
    static final String MAIL_MY = "al.vainah@gmail.com";
    static final String NO_MAIL = "NONE";
    static final String POST_PLUS = ",";
    static final String TITLE_ADEL = "<font color=\"#ade6ac\"><small><i>\"Ат-тафсир Аль-муяссар\"</i> - перевод абу Адель </i></small></font>";
    static final String TITLE_ASAADI_RU = "<font color=\"#7fe67a\"><small><i>Тафсир ас-Саади</i> - перевод Эльмир Кулиев</small></font>";
    static final String TITLE_KASIR_RU = "<font color=\"#85b7bc\"><small><i>\"Тафсир ибн Касира\"</i> - группа переводчиков";
    static final String TITLE_KULIEV = "<font color=\"#add8e6\"><small><i>\"Смысловой перевод\"</i> - Эльмир Кулиев</small></font>";
    static final String TITLE_KULIEV_NEW = "<font color=\"#add8e6\"><small><i>\"Смысловой перевод\"</i> - Кулиев </font><font color=\"#eee95a\">пред.версия 2017</small></font>";
    static final String TITLE_PEREVODEND = "</small></font>";
    static final String TITLE_PEREVODSTART = "&nbsp;&nbsp;<font color=\"#ffa200\"><small><i>";
    static final String TITLE_TFSEND = "</small></font>";
    static final String TITLE_TFSTART = "&nbsp;&nbsp;<font color=\"#7fe67a\"><small><i>";
    int color;
    Context ctx;
    float interval;
    boolean isArabicText;
    private boolean isPerevod;
    private boolean isTafsir;
    boolean isVisible;
    String mailTo;
    String mailWhatText;
    Typeface shrift;
    int size;
    String text;
    String textKey;
    String title;

    public SOElement(Context context, String str) {
        this.ctx = context;
        this.textKey = str;
        this.isArabicText = DialogMushaf.isArabicText(str);
        whoIs(str);
    }

    boolean setPerevod(boolean z) {
        this.isPerevod = z;
        this.isTafsir = !z;
        return z;
    }

    boolean setTafsir(boolean z) {
        this.isTafsir = z;
        this.isPerevod = !z;
        return z;
    }

    private void whoIs(String str) {
        DialogMushaf.Mushaf byKey = DialogMushaf.Mushaf.getByKey(str);
        switch (byKey) {
            case P_KULIEV_OLD:
                setPerevod(true);
                this.mailTo = NO_MAIL;
                this.title = TITLE_KULIEV;
                return;
            case P_KULIEV_NEW:
                setPerevod(true);
                this.mailTo = NO_MAIL;
                this.title = TITLE_KULIEV_NEW;
                return;
            case P_ADEL:
                setPerevod(true);
                this.mailTo = "abu-adel@mail.ru,hqaweb@gmail.com,al.vainah@gmail.com";
                this.mailWhatText = TITLE_ADEL;
                this.title = TITLE_ADEL;
                return;
            case P_MUSAYEV_AZ:
                setPerevod(true);
                this.mailTo = NO_MAIL;
                this.title = getColorPerevod(byKey.tit_id);
                return;
            case P_ENGLISH_KHAN_HILALI:
                setPerevod(true);
                this.mailTo = NO_MAIL;
                this.title = getColorPerevod(byKey.tit_id);
                return;
            case P_ENGLISH_SAHIN_INT:
                setPerevod(true);
                this.mailTo = NO_MAIL;
                this.title = getColorPerevod(byKey.tit_id);
                return;
            case T_SAADI_RU:
                setTafsir(true);
                this.mailTo = NO_MAIL;
                this.title = TITLE_ASAADI_RU;
                return;
            case T_KASIR_RU:
                setTafsir(true);
                this.mailTo = "hqaweb@gmail.com,al.vainah@gmail.com";
                this.mailWhatText = TITLE_KASIR_RU;
                this.title = TITLE_KASIR_RU;
                return;
            case T_SAADI_AR:
                setTafsir(true);
                this.mailTo = NO_MAIL;
                this.title = getColorTafsit(byKey.tit_id);
                return;
            case T_KASIR_AR:
                setTafsir(true);
                this.mailTo = NO_MAIL;
                this.title = getColorTafsit(byKey.tit_id);
                return;
            case T_BAGHAWY_AR:
                setTafsir(true);
                this.mailTo = NO_MAIL;
                this.title = getColorTafsit(byKey.tit_id);
                return;
            case T_MUYASSAR_AR:
                setTafsir(true);
                this.mailTo = NO_MAIL;
                this.title = getColorTafsit(byKey.tit_id);
                return;
            case T_QURTUBI_AR:
                setTafsir(true);
                this.mailTo = NO_MAIL;
                this.title = getColorTafsit(byKey.tit_id);
                break;
            case T_TABARI_AR:
                break;
            case T_TANWEER_AR:
                setTafsir(true);
                this.mailTo = NO_MAIL;
                this.title = getColorTafsit(byKey.tit_id);
                return;
            case T_WASEET_AR:
                setTafsir(true);
                this.mailTo = NO_MAIL;
                this.title = getColorTafsit(byKey.tit_id);
                return;
            default:
                return;
        }
        setTafsir(true);
        this.mailTo = NO_MAIL;
        this.title = getColorTafsit(byKey.tit_id);
    }

    private String getColorPerevod(int i) {
        return TITLE_TFSTART + this.ctx.getString(i) + "</small></font>";
    }

    private String getColorTafsit(int i) {
        return TITLE_PEREVODSTART + this.ctx.getString(i) + "</small></font>";
    }

    public boolean isPrivacy() {
        return this.textKey.equals(DialogMushaf.Mushaf.P_KULIEV_NEW.key);
    }

    public int getColor() {
        return this.color;
    }

    public void setColor(int i) {
        this.color = i;
    }

    public int getSize() {
        return this.size;
    }

    public void setSize(int i) {
        this.size = i;
    }

    public float getInterval() {
        return this.interval;
    }

    public void setInterval(float f) {
        this.interval = f;
    }

    public boolean isVisible() {
        return this.isVisible;
    }

    public void setVisible(boolean z) {
        this.isVisible = z;
    }

    public Typeface getShrift() {
        return this.shrift;
    }

    public void setShrift(Typeface typeface) {
        this.shrift = typeface;
    }

    public String getText() {
        return this.text;
    }

    public void setText(String str) {
        this.text = str;
    }

    public String getTitle() {
        return this.title;
    }

    public void setTitle(String str) {
        this.title = str;
    }

    public String getMailTo() {
        return this.mailTo;
    }

    public String getMailWhatText() {
        return this.mailWhatText;
    }

    public boolean isNoMail() {
        return this.mailTo.equals(NO_MAIL);
    }

    public boolean isPerevod() {
        return this.isPerevod;
    }

    public boolean isTafsir() {
        return this.isTafsir;
    }

    public boolean isArabicText() {
        return this.isArabicText;
    }

    public String getTextKey() {
        return this.textKey;
    }
}
