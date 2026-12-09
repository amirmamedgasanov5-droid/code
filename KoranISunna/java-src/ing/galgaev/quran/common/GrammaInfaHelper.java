package ing.galgaev.quran.common;

import android.text.SpannableString;
import android.text.SpannableStringBuilder;
import android.text.TextPaint;
import android.text.style.ClickableSpan;
import android.view.View;
import ing.galgaev.quran.objects.GramFromdb;
import ing.galgaev.quran.objects.GramWordFinalResult;
import java.util.List;

/* loaded from: classes.dex */
public class GrammaInfaHelper {
    static final String NEW_LINE = System.getProperty("line.separator");
    static final String TYPE_ACC = "ACC";
    static final String TYPE_ADDR = "ADDR";
    static final String TYPE_AMD = "AMD";
    static final String TYPE_ANS = "ANS";
    static final String TYPE_ATT = "ATT";
    static final String TYPE_AVR = "AVR";
    static final String TYPE_CAUS = "CAUS";
    static final String TYPE_CERT = "CERT";
    static final String TYPE_CIRC = "CIRC";
    static final String TYPE_COM = "COM";
    static final String TYPE_COND = "COND";
    static final String TYPE_CONJ = "CONJ";
    static final String TYPE_DEM = "DEM";
    static final String TYPE_DET = "DET";
    static String TYPE_DIST = "DIST";
    static final String TYPE_EMPH = "EMPH";
    static final String TYPE_EQ = "EQ";
    static final String TYPE_EXH = "EXH";
    static final String TYPE_EXL = "EXL";
    static final String TYPE_EXP = "EXP";
    static final String TYPE_FUT = "FUT";
    static final String TYPE_IMPV = "IMPV";
    static final String TYPE_INC = "INC";
    static final String TYPE_INL = "INL";
    static final String TYPE_INT = "INT";
    static final String TYPE_INTG = "INTG";
    static final String TYPE_LOC = "LOC";
    static final String TYPE_N = "N";
    static final String TYPE_NEG = "NEG";
    static final String TYPE_NV = "NV";
    static final String TYPE_P = "P";
    static final String TYPE_PN = "PN";
    static String TYPE_PREV = "PREV";
    static final String TYPE_PRO = "PRO";
    static final String TYPE_PRON = "PRON";
    static final String TYPE_PRP = "PRP";
    static final String TYPE_REL = "REL";
    static final String TYPE_REM = "REM";
    static final String TYPE_RES = "RES";
    static final String TYPE_RET = "RET";
    static final String TYPE_RSLT = "RSLT";
    static final String TYPE_RU_ACC = "Предлог винительного падежа";
    static final String TYPE_RU_ADDR = "адресс";
    static final String TYPE_RU_AMD = "частица поправки";
    static final String TYPE_RU_ANS = "частица ответа";
    static final String TYPE_RU_ATT = "Внимание!";
    static final String TYPE_RU_AVR = "частица отрицания";
    static final String TYPE_RU_CAUS = "частица выражения причины";
    static final String TYPE_RU_CERT = "частица опеределенности";
    static final String TYPE_RU_CIRC = "обстоятельственная частица";
    static final String TYPE_RU_COM = "частица совместности";
    static final String TYPE_RU_COND = "имя прилагательное";
    static final String TYPE_RU_CONJ = "Соединительный союз";
    static final String TYPE_RU_DEM = "указательное местоимение";
    static final String TYPE_RU_DET = "определитель";
    static String TYPE_RU_DIST = "Расстояние";
    static final String TYPE_RU_EMPH = "префикс \"лям\" для усиления";
    static final String TYPE_RU_EQ = "частица уравнивания";
    static final String TYPE_RU_EXH = "частица исключения";
    static final String TYPE_RU_EXL = "частица пояснения";
    static final String TYPE_RU_EXP = "частица исключения";
    static final String TYPE_RU_FUT = "частица будущего времени";
    static final String TYPE_RU_IMPV = "повелительная частица \"лям\"";
    static final String TYPE_RU_INC = "частица начинания";
    static final String TYPE_RU_INL = "отдельные буквы в начале некоторых сур";
    static final String TYPE_RU_INT = "частица пояснения";
    static final String TYPE_RU_INTG = "вопросительная частица";
    static final String TYPE_RU_LEMMA_INGA = "Лемма/Производная: ";
    static final String TYPE_RU_LOC = "наречие места";
    static final String TYPE_RU_N = "имя существительное";
    static final String TYPE_RU_NEG = "частица отрицания";
    static final String TYPE_RU_NV = "глагол";
    static final String TYPE_RU_P = "предлог";
    static final String TYPE_RU_PN = "Имя собственное";
    static String TYPE_RU_PREV = " ";
    static final String TYPE_RU_PRO = "частица запрета";
    static final String TYPE_RU_PRON = "личное местоимение";
    static final String TYPE_RU_PRP = "частица цели";
    static final String TYPE_RU_REL = "относительное местоимение";
    static final String TYPE_RU_REM = "частица возобновления";
    static final String TYPE_RU_RES = "частица исключения";
    static final String TYPE_RU_RET = "частица отказа";
    static final String TYPE_RU_ROOT_INGA = "Корень: ";
    static final String TYPE_RU_RSLT = "частица главного предложения внутри сложноподчиненного";
    static final String TYPE_RU_SUB = "частица масдара";
    static final String TYPE_RU_SUP = "дополнительная частица";
    static final String TYPE_RU_SUR = "частица удивления";
    static final String TYPE_RU_T = "наречие времени";
    static final String TYPE_RU_V = "Глагол";
    static final String TYPE_RU_VOC = "частица обращения";
    static final String TYPE_SUB = "SUB";
    static final String TYPE_SUP = "SUP";
    static final String TYPE_SUR = "SUR";
    static final String TYPE_T = "T";
    static final String TYPE_V = "V";
    static final String TYPE_VOC = "VOC";
    List<GramFromdb> ayaWords;
    int contSubWords;
    int subWordsPos;
    GramFromdb wdb;
    SpannableStringBuilder ar = new SpannableStringBuilder();
    SpannableStringBuilder ruParts = new SpannableStringBuilder();
    SpannableStringBuilder ruInfa = new SpannableStringBuilder();

    private void setWordAction(int i, int i2) {
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    private void getType(String str, String str2) {
        char c;
        switch (str2.hashCode()) {
            case 78:
                if (str2.equals(TYPE_N)) {
                    c = 26;
                    break;
                }
                c = 65535;
                break;
            case 80:
                if (str2.equals(TYPE_P)) {
                    c = 29;
                    break;
                }
                c = 65535;
                break;
            case 84:
                if (str2.equals(TYPE_T)) {
                    c = '*';
                    break;
                }
                c = 65535;
                break;
            case 86:
                if (str2.equals(TYPE_V)) {
                    c = '+';
                    break;
                }
                c = 65535;
                break;
            case 2220:
                if (str2.equals(TYPE_EQ)) {
                    c = 15;
                    break;
                }
                c = 65535;
                break;
            case 2504:
                if (str2.equals(TYPE_NV)) {
                    c = 28;
                    break;
                }
                c = 65535;
                break;
            case 2558:
                if (str2.equals(TYPE_PN)) {
                    c = 30;
                    break;
                }
                c = 65535;
                break;
            case 64609:
                if (str2.equals(TYPE_ACC)) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case 64920:
                if (str2.equals(TYPE_AMD)) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case 64966:
                if (str2.equals(TYPE_ANS)) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case 65153:
                if (str2.equals(TYPE_ATT)) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case 65213:
                if (str2.equals(TYPE_AVR)) {
                    c = 5;
                    break;
                }
                c = 65535;
                break;
            case 66913:
                if (str2.equals(TYPE_COM)) {
                    c = '\t';
                    break;
                }
                c = 65535;
                break;
            case 67564:
                if (str2.equals(TYPE_DEM)) {
                    c = '\f';
                    break;
                }
                c = 65535;
                break;
            case 67571:
                if (str2.equals(TYPE_DET)) {
                    c = '\r';
                    break;
                }
                c = 65535;
                break;
            case 69109:
                if (str2.equals(TYPE_EXH)) {
                    c = 16;
                    break;
                }
                c = 65535;
                break;
            case 69113:
                if (str2.equals(TYPE_EXL)) {
                    c = 17;
                    break;
                }
                c = 65535;
                break;
            case 69117:
                if (str2.equals(TYPE_EXP)) {
                    c = 18;
                    break;
                }
                c = 65535;
                break;
            case 69989:
                if (str2.equals(TYPE_FUT)) {
                    c = 19;
                    break;
                }
                c = 65535;
                break;
            case 72638:
                if (str2.equals(TYPE_INC)) {
                    c = 21;
                    break;
                }
                c = 65535;
                break;
            case 72647:
                if (str2.equals(TYPE_INL)) {
                    c = 22;
                    break;
                }
                c = 65535;
                break;
            case 72655:
                if (str2.equals(TYPE_INT)) {
                    c = 23;
                    break;
                }
                c = 65535;
                break;
            case 75552:
                if (str2.equals(TYPE_LOC)) {
                    c = 25;
                    break;
                }
                c = 65535;
                break;
            case 77168:
                if (str2.equals(TYPE_NEG)) {
                    c = 27;
                    break;
                }
                c = 65535;
                break;
            case 79501:
                if (str2.equals(TYPE_PRO)) {
                    c = 31;
                    break;
                }
                c = 65535;
                break;
            case 79502:
                if (str2.equals(TYPE_PRP)) {
                    c = '!';
                    break;
                }
                c = 65535;
                break;
            case 81017:
                if (str2.equals(TYPE_REL)) {
                    c = '\"';
                    break;
                }
                c = 65535;
                break;
            case 81018:
                if (str2.equals(TYPE_REM)) {
                    c = '#';
                    break;
                }
                c = 65535;
                break;
            case 81024:
                if (str2.equals(TYPE_RES)) {
                    c = '$';
                    break;
                }
                c = 65535;
                break;
            case 81025:
                if (str2.equals(TYPE_RET)) {
                    c = '%';
                    break;
                }
                c = 65535;
                break;
            case 82464:
                if (str2.equals(TYPE_SUB)) {
                    c = '\'';
                    break;
                }
                c = 65535;
                break;
            case 82478:
                if (str2.equals(TYPE_SUP)) {
                    c = '(';
                    break;
                }
                c = 65535;
                break;
            case 82480:
                if (str2.equals(TYPE_SUR)) {
                    c = ')';
                    break;
                }
                c = 65535;
                break;
            case 85162:
                if (str2.equals(TYPE_VOC)) {
                    c = ',';
                    break;
                }
                c = 65535;
                break;
            case 2003953:
                if (str2.equals(TYPE_ADDR)) {
                    c = 0;
                    break;
                }
                c = 65535;
                break;
            case 2061180:
                if (str2.equals(TYPE_CAUS)) {
                    c = 6;
                    break;
                }
                c = 65535;
                break;
            case 2064932:
                if (str2.equals(TYPE_CERT)) {
                    c = 7;
                    break;
                }
                c = 65535;
                break;
            case 2068759:
                if (str2.equals(TYPE_CIRC)) {
                    c = '\b';
                    break;
                }
                c = 65535;
                break;
            case 2074402:
                if (str2.equals(TYPE_COND)) {
                    c = '\n';
                    break;
                }
                c = 65535;
                break;
            case 2074408:
                if (str2.equals(TYPE_CONJ)) {
                    c = 11;
                    break;
                }
                c = 65535;
                break;
            case 2132128:
                if (str2.equals(TYPE_EMPH)) {
                    c = 14;
                    break;
                }
                c = 65535;
                break;
            case 2251306:
                if (str2.equals(TYPE_IMPV)) {
                    c = 20;
                    break;
                }
                c = 65535;
                break;
            case 2252376:
                if (str2.equals(TYPE_INTG)) {
                    c = 24;
                    break;
                }
                c = 65535;
                break;
            case 2464609:
                if (str2.equals(TYPE_PRON)) {
                    c = ' ';
                    break;
                }
                c = 65535;
                break;
            case 2525065:
                if (str2.equals(TYPE_RSLT)) {
                    c = '&';
                    break;
                }
                c = 65535;
                break;
            default:
                c = 65535;
                break;
        }
        switch (c) {
            case 0:
                setTypeParams(str, TYPE_RU_ADDR, -983056, -1);
                break;
            case 1:
                setTypeParams(str, TYPE_RU_ACC, -65281, -1);
                break;
            case 2:
                setTypeParams(str, TYPE_RU_AMD, -4565549, -1);
                break;
            case 3:
                setTypeParams(str, TYPE_RU_ANS, -7114533, -1);
                break;
            case 4:
                setTypeParams(str, TYPE_RU_ATT, -7722014, -1);
                break;
            case 5:
                setTypeParams(str, "частица отрицания", -7077677, -1);
                break;
            case 6:
                setTypeParams(str, TYPE_RU_CAUS, -1828, -1);
                break;
            case 7:
                setTypeParams(str, TYPE_RU_CERT, -6972, -1);
                break;
            case '\b':
                setTypeParams(str, TYPE_RU_CIRC, -8531, -1);
                break;
            case '\t':
                setTypeParams(str, TYPE_RU_COM, -663885, -1);
                break;
            case '\n':
                setTypeParams(str, TYPE_RU_COND, -2180985, -1);
                break;
            case 11:
                setTypeParams(str, TYPE_RU_CONJ, -65536, -1);
                break;
            case '\f':
                setTypeParams(str, TYPE_RU_DEM, -7876870, -1);
                break;
            case '\r':
                setTypeParams(str, TYPE_RU_DET, -2894893, -1);
                break;
            case 14:
                setTypeParams(str, TYPE_RU_EMPH, -1146130, -1);
                break;
            case 15:
                setTypeParams(str, TYPE_RU_EQ, -1146130, -1);
                break;
            case 16:
                setTypeParams(str, "частица исключения", -1146130, -1);
                break;
            case 17:
                setTypeParams(str, "частица пояснения", -1146130, -1);
                break;
            case 18:
                setTypeParams(str, "частица исключения", -1146130, -1);
                break;
            case 19:
                setTypeParams(str, TYPE_RU_FUT, -2031617, -1);
                break;
            case 20:
                setTypeParams(str, TYPE_RU_IMPV, -5247250, -1);
                break;
            case 21:
                setTypeParams(str, TYPE_RU_INC, -8388652, -1);
                break;
            case 22:
                setTypeParams(str, TYPE_RU_INL, -12525360, -1);
                break;
            case 23:
                setTypeParams(str, "частица пояснения", -12004916, -1);
                break;
            case 24:
                setTypeParams(str, TYPE_RU_INTG, -16724271, -1);
                break;
            case 25:
                setTypeParams(str, TYPE_RU_LOC, -5185306, -1);
                break;
            case 26:
                setTypeParams(str, TYPE_RU_N, -5383962, -1);
                break;
            case 27:
                setTypeParams(str, "частица отрицания", -7876885, -1);
                break;
            case 28:
                setTypeParams(str, TYPE_RU_NV, -7876870, -1);
                break;
            case 29:
                setTypeParams(str, TYPE_RU_P, -16728065, -1);
                break;
            case 30:
                setTypeParams(str, TYPE_RU_PN, -10496, -1);
                break;
            case 31:
                setTypeParams(str, TYPE_RU_PRO, -1296, -1);
                break;
            case ' ':
                setTypeParams(str, TYPE_RU_PRON, -16, -1);
                break;
            case '!':
                setTypeParams(str, TYPE_RU_PRP, -332841, -1);
                break;
            case '\"':
                setTypeParams(str, TYPE_RU_REL, -331546, -1);
                break;
            case '#':
                setTypeParams(str, TYPE_RU_REM, -3851, -1);
                break;
            case '$':
                setTypeParams(str, "частица исключения", -1146130, -1);
                break;
            case '%':
                setTypeParams(str, TYPE_RU_RET, -6943, -1);
                break;
            case '&':
                setTypeParams(str, TYPE_RU_RSLT, -744352, -1);
                break;
            case '\'':
                setTypeParams(str, TYPE_RU_SUB, -2461482, -1);
                break;
            case '(':
                setTypeParams(str, TYPE_RU_SUP, -2461482, -1);
                break;
            case ')':
                setTypeParams(str, TYPE_RU_SUR, -2302756, -1);
                break;
            case '*':
                setTypeParams(str, TYPE_RU_T, -2894893, -1);
                break;
            case '+':
                setTypeParams(str, TYPE_RU_V, -1015680, -1);
                break;
            case ',':
                setTypeParams(str, TYPE_RU_VOC, -4144960, -1);
                break;
        }
    }

    public GrammaInfaHelper(List<GramFromdb> list) {
        this.ayaWords = list;
    }

    public GramWordFinalResult getWordInfo(int i) {
        GramWordFinalResult gramWordFinalResult = new GramWordFinalResult();
        this.wdb = this.ayaWords.get(i);
        this.contSubWords = this.wdb.getCont();
        this.subWordsPos = 0;
        this.ar.clear();
        this.ruParts.clear();
        this.ruInfa.clear();
        int i2 = this.contSubWords;
        if (i2 != 2) {
            if (i2 != 3) {
                if (i2 != 4) {
                    if (i2 == 5) {
                        getType(this.wdb.getAr5(), this.wdb.getPos5());
                    }
                    getType(this.wdb.getAr1(), this.wdb.getPos1());
                    if (this.wdb.getLemma() != null && this.wdb.getLemma().length() > 0) {
                        this.ruInfa.append((CharSequence) NEW_LINE).append((CharSequence) NEW_LINE).append((CharSequence) TYPE_RU_LEMMA_INGA).append((CharSequence) this.wdb.getLemma());
                    }
                    if (this.wdb.getRoot_ar() != null && this.wdb.getRoot_ar().length() > 0) {
                        this.ruInfa.append((CharSequence) NEW_LINE).append((CharSequence) TYPE_RU_ROOT_INGA).append((CharSequence) this.wdb.getRoot_ar());
                    }
                    this.ar.append((CharSequence) "\r");
                    gramWordFinalResult.wAr = this.ar;
                    gramWordFinalResult.partsRu = this.ruParts;
                    gramWordFinalResult.moreInfa = this.ruInfa;
                    return gramWordFinalResult;
                }
                getType(this.wdb.getAr4(), this.wdb.getPos4());
            }
            getType(this.wdb.getAr3(), this.wdb.getPos3());
        }
        getType(this.wdb.getAr2(), this.wdb.getPos2());
        getType(this.wdb.getAr1(), this.wdb.getPos1());
        if (this.wdb.getLemma() != null) {
            this.ruInfa.append((CharSequence) NEW_LINE).append((CharSequence) NEW_LINE).append((CharSequence) TYPE_RU_LEMMA_INGA).append((CharSequence) this.wdb.getLemma());
        }
        if (this.wdb.getRoot_ar() != null) {
            this.ruInfa.append((CharSequence) NEW_LINE).append((CharSequence) TYPE_RU_ROOT_INGA).append((CharSequence) this.wdb.getRoot_ar());
        }
        this.ar.append((CharSequence) "\r");
        gramWordFinalResult.wAr = this.ar;
        gramWordFinalResult.partsRu = this.ruParts;
        gramWordFinalResult.moreInfa = this.ruInfa;
        return gramWordFinalResult;
    }

    void setTypeParams(String str, String str2, int i, int i2) {
        SpannableString spannableString = new SpannableString(str);
        spannableString.setSpan(new VaiSpan(i), 0, str.length(), 16711680);
        this.ar.insert(0, (CharSequence) spannableString);
        if (this.subWordsPos != 0) {
            this.ruParts.append((CharSequence) " | ");
        }
        SpannableString spannableString2 = new SpannableString(str2);
        spannableString2.setSpan(new VaiSpan(i), 0, str2.length(), 33);
        this.ruParts.append((CharSequence) spannableString2);
        this.subWordsPos++;
    }

    private class VaiSpan extends ClickableSpan {
        int color;
        int nAya = 1;
        int nWord = 1;

        @Override // android.text.style.ClickableSpan
        public void onClick(View view) {
        }

        public VaiSpan(int i) {
            this.color = i;
        }

        @Override // android.text.style.ClickableSpan, android.text.style.CharacterStyle
        public void updateDrawState(TextPaint textPaint) {
            super.updateDrawState(textPaint);
            textPaint.setUnderlineText(false);
            textPaint.setColor(this.color);
        }
    }
}
