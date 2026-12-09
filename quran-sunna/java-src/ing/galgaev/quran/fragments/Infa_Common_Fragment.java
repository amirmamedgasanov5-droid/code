package ing.galgaev.quran.fragments;

import android.os.Bundle;
import android.text.Html;
import android.text.method.LinkMovementMethod;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import ing.galgaev.quran.R;

/* loaded from: classes.dex */
public class Infa_Common_Fragment extends Fragment {
    public static final String DESCRIPTIONS = "descriptions";
    public static final String TOP_IMAGE = "top image";
    public static final String ZAGOLOVOK = "zagolovok";

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.infa_one_fragment, viewGroup, false);
        Bundle arguments = getArguments();
        if (arguments != null) {
            displayValues(inflate, arguments.getString(ZAGOLOVOK), arguments.getString("descriptions"), arguments.getInt("top image"));
        }
        return inflate;
    }

    private void displayValues(View view, String str, String str2, int i) {
        TextView textView = (TextView) view.findViewById(R.id.infaTitle);
        TextView textView2 = (TextView) view.findViewById(R.id.infaDescription);
        ImageView imageView = (ImageView) view.findViewById(R.id.infaTopImage);
        textView.setText(str);
        textView2.setText(Html.fromHtml(str2));
        textView2.setMovementMethod(LinkMovementMethod.getInstance());
        imageView.setImageResource(i);
    }
}
