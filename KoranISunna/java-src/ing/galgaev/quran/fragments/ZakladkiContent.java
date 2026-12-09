package ing.galgaev.quran.fragments;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import ing.galgaev.quran.R;

/* loaded from: classes.dex */
public class ZakladkiContent extends Fragment {
    private static final String KEY_DIVIDER_COLOR = "divider_color";
    private static final String KEY_INDICATOR_COLOR = "indicator_color";
    private static final String KEY_TITLE = "title";

    public static ZakladkiContent newInstance(CharSequence charSequence, int i, int i2) {
        Bundle bundle = new Bundle();
        bundle.putCharSequence("title", charSequence);
        bundle.putInt(KEY_INDICATOR_COLOR, i);
        bundle.putInt(KEY_DIVIDER_COLOR, i2);
        ZakladkiContent zakladkiContent = new ZakladkiContent();
        zakladkiContent.setArguments(bundle);
        return zakladkiContent;
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return layoutInflater.inflate(R.layout.zakladki_content_item, viewGroup, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        Bundle arguments = getArguments();
        if (arguments != null) {
            ((TextView) view.findViewById(R.id.item_title)).setText("Title: " + ((Object) arguments.getCharSequence("title")));
            int i = arguments.getInt(KEY_INDICATOR_COLOR);
            TextView textView = (TextView) view.findViewById(R.id.item_indicator_color);
            textView.setText("Indicator: #" + Integer.toHexString(i));
            textView.setTextColor(i);
            int i2 = arguments.getInt(KEY_DIVIDER_COLOR);
            TextView textView2 = (TextView) view.findViewById(R.id.item_divider_color);
            textView2.setText("Divider: #" + Integer.toHexString(i2));
            textView2.setTextColor(i2);
        }
    }
}
