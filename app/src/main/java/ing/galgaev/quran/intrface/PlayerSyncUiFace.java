package ing.galgaev.quran.intrface;

import android.text.SpannableStringBuilder;
import java.util.List;

/* loaded from: classes.dex */
public interface PlayerSyncUiFace {
    void changeVisualCounter(int i);

    void changeWordColor(int i, int i2, SpannableStringBuilder spannableStringBuilder);

    void coloringListItem(int i);

    void notifyDataSetChanged();

    void refreshAllCountersUI();

    void removeColorListItem(int i, SpannableStringBuilder spannableStringBuilder);

    void resetAllListUI();

    void restoreCounter(List<?> list);

    void scrolLV(int i);

    void setGreyBackAllListItems();

    void setPlayingAyaNow(int i);

    void setWordIndx(int i, int i2);

    void wordBoxClear();
}
