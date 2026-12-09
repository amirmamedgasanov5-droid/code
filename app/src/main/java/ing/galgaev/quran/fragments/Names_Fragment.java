package ing.galgaev.quran.fragments;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import ing.galgaev.quran.R;

/* loaded from: classes.dex */
public class Names_Fragment extends Fragment {
    public static final String ARABIC = "namesAr";
    public static final String DESCRIPTIONS = "descriptions";
    public static final String RUSSIAN = "namesRu";
    public static final String TOP_IMAGE = "top image";
    public static final String TRANSCRIPT = "names_tr";
    public static String[] namesArabic;
    public static String[] namesRussia;
    public static String[] namesTrascript;
    int pageNumber;

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.infa_one_fragment, viewGroup, false);
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.pageNumber = arguments.getInt("numberOfPage");
            sobiraemSoderjanie(inflate, this.pageNumber);
        }
        return inflate;
    }

    private void sobiraemSoderjanie(View view, int i) {
        ((TextView) view.findViewById(R.id.infaTitle)).setText(i + "");
    }
}
