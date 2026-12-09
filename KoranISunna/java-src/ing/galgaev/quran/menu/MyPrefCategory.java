package ing.galgaev.quran.menu;

import android.R;
import android.content.Context;
import android.preference.PreferenceCategory;
import android.util.AttributeSet;
import android.view.View;
import android.widget.TextView;

/* loaded from: classes.dex */
public class MyPrefCategory extends PreferenceCategory {
    public MyPrefCategory(Context context) {
        super(context);
    }

    public MyPrefCategory(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public MyPrefCategory(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    @Override // android.preference.Preference
    protected void onBindView(View view) {
        super.onBindView(view);
        ((TextView) view.findViewById(R.id.title)).setTextColor(-12303292);
    }
}
