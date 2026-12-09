package ing.galgaev.quran.objects;

import android.text.SpannableStringBuilder;

/* loaded from: classes.dex */
public class GramWordFinalResult {
    public String lemma;
    public SpannableStringBuilder moreInfa;
    public SpannableStringBuilder partsRu;
    public String root;
    public SpannableStringBuilder wAr;

    public SpannableStringBuilder getMoreInfa() {
        return this.moreInfa;
    }

    public void setMoreInfa(SpannableStringBuilder spannableStringBuilder) {
        this.moreInfa = spannableStringBuilder;
    }

    public SpannableStringBuilder getPartsRuInfa() {
        return this.partsRu;
    }

    public void setPartsRuInfa(SpannableStringBuilder spannableStringBuilder) {
        this.partsRu = spannableStringBuilder;
    }

    public String getLemma() {
        return this.lemma;
    }

    public void setLemma(String str) {
        this.lemma = str;
    }

    public String getRoot() {
        return this.root;
    }

    public void setRoot(String str) {
        this.root = str;
    }
}
