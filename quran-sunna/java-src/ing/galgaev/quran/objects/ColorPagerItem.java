package ing.galgaev.quran.objects;

import androidx.fragment.app.Fragment;
import ing.galgaev.quran.fragments.ZakladkiContent;

/* loaded from: classes.dex */
public class ColorPagerItem {
    private final int mDividerColor;
    private final int mIndicatorColor;
    private final CharSequence mTitle;

    public ColorPagerItem(CharSequence charSequence, int i, int i2) {
        this.mTitle = charSequence;
        this.mIndicatorColor = i;
        this.mDividerColor = i2;
    }

    public Fragment createFragment() {
        return ZakladkiContent.newInstance(this.mTitle, this.mIndicatorColor, this.mDividerColor);
    }

    public CharSequence getTitle() {
        return this.mTitle;
    }

    public int getIndicatorColor() {
        return this.mIndicatorColor;
    }

    public int getDividerColor() {
        return this.mDividerColor;
    }
}
