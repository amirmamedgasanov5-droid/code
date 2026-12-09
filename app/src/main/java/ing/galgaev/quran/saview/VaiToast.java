package ing.galgaev.quran.saview;

import android.R;
import android.app.Activity;
import android.content.Context;
import android.text.Html;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import android.widget.Toast;

/* loaded from: classes.dex */
public class VaiToast {
    public static final int LONG_SHOW = 1;
    public static final int POS_BOTTOM = 80;
    public static final int POS_CENTRE = 17;
    public static final int POS_TOP = 48;
    public static final int SHORT_SHOW = 0;

    public VaiToast(Context context, String str) {
        makerToast(context, str, 17, 0, 1);
    }

    public VaiToast(Context context, String str, int i, int i2) {
        makerToast(context, str, i, i2, 1);
    }

    public VaiToast(Context context, String str, int i, int i2, int i3) {
        makerToast(context, str, i, i2, i3);
    }

    public void makerToast(Context context, String str, int i, int i2, int i3) {
        Toast makeText = Toast.makeText(context.getApplicationContext(), Html.fromHtml(str), i3);
        makeText.setGravity(i, 0, i2);
        TextView textView = (TextView) makeText.getView().findViewById(R.id.message);
        if (textView != null) {
            textView.setGravity(17);
            textView.setTextColor(-1);
        }
        ((ViewGroup) makeText.getView()).setBackgroundResource(ing.galgaev.quran.R.drawable.toast_back);
        makeText.show();
    }

    public VaiToast(Activity activity, String str, int i) {
        View inflate = activity.getLayoutInflater().inflate(ing.galgaev.quran.R.layout.custom_toast_layout, (ViewGroup) activity.findViewById(ing.galgaev.quran.R.id.toast_layout_root));
        TextView textView = (TextView) inflate.findViewById(ing.galgaev.quran.R.id.toastmsg);
        textView.setTextColor(-1);
        textView.setText(str);
        ((ImageView) inflate.findViewById(ing.galgaev.quran.R.id.image)).setImageResource(i);
        Toast toast = new Toast(activity.getApplicationContext());
        toast.setGravity(16, 0, 0);
        toast.setDuration(1);
        toast.setView(inflate);
        toast.show();
    }
}
