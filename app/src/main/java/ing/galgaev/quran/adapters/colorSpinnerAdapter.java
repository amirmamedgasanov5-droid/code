package ing.galgaev.quran.adapters;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.TextView;

/* loaded from: classes.dex */
public class colorSpinnerAdapter extends ArrayAdapter {
    public static boolean flag = false;
    private Context context;
    private String[] objects;
    private int textViewResourceId;

    public colorSpinnerAdapter(Context context, int i, String[] strArr) {
        super(context, i, strArr);
        this.context = context;
        this.textViewResourceId = i;
        this.objects = strArr;
    }

    @Override // android.widget.ArrayAdapter, android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        if (view == null) {
            view = View.inflate(this.context, this.textViewResourceId, null);
        }
        TextView textView = (TextView) view;
        if (flag) {
            textView.setText(this.objects[i]);
        } else {
            textView.setText("Выберите цвет");
            textView.setTextColor(-16711936);
        }
        return view;
    }
}
