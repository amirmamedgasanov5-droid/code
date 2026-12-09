package ing.galgaev.quran.adapters;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.Spinner;
import android.widget.TextView;
import androidx.core.view.ViewCompat;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.AudioDlg_Activity;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.objects.ChtecObj;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/* loaded from: classes.dex */
public class QuranChteciSpinnerAdapter extends ArrayAdapter<ChtecObj> {
    private boolean bez_interval;
    CompoundButton.OnCheckedChangeListener clickStarListner;
    View.OnClickListener clickTextlistner;
    private boolean isFromView;
    private ArrayList<ChtecObj> listState;
    private Context mContext;
    private QuranChteciSpinnerAdapter myAdapter;
    private String prefKey;
    SharedPreferences sPref;
    Spinner spinner;
    Set<String> stars;

    public QuranChteciSpinnerAdapter(Context context, SharedPreferences sharedPreferences, boolean z, List<ChtecObj> list, Spinner spinner) {
        super(context, 0, list);
        this.isFromView = false;
        this.clickTextlistner = new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.QuranChteciSpinnerAdapter.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                int intValue = ((Integer) view.getTag()).intValue();
                if (!QuranChteciSpinnerAdapter.this.isFromView) {
                    QuranChteciSpinnerAdapter.this.spinner.setSelection(intValue);
                }
                View rootView = view.getRootView();
                rootView.dispatchKeyEvent(new KeyEvent(0, 4));
                rootView.dispatchKeyEvent(new KeyEvent(1, 4));
            }
        };
        this.clickStarListner = new CompoundButton.OnCheckedChangeListener() { // from class: ing.galgaev.quran.adapters.QuranChteciSpinnerAdapter.2
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z2) {
                int intValue = ((Integer) compoundButton.getTag()).intValue();
                Log.e("QuranG isFromView", QuranChteciSpinnerAdapter.this.isFromView + "");
                ((ChtecObj) QuranChteciSpinnerAdapter.this.listState.get(intValue)).setSelected(z2);
                String valueOf = String.valueOf(intValue);
                SharedPreferences.Editor edit = QuranChteciSpinnerAdapter.this.sPref.edit();
                if (!QuranChteciSpinnerAdapter.this.stars.contains(valueOf)) {
                    QuranChteciSpinnerAdapter.this.stars.add(valueOf);
                } else {
                    QuranChteciSpinnerAdapter.this.stars.remove(valueOf);
                }
                edit.putStringSet(QuranChteciSpinnerAdapter.this.prefKey, QuranChteciSpinnerAdapter.this.stars);
                edit.apply();
            }
        };
        this.mContext = context;
        this.bez_interval = z;
        this.listState = (ArrayList) list;
        this.myAdapter = this;
        this.sPref = sharedPreferences;
        this.spinner = spinner;
        if (z) {
            this.prefKey = AudioDlg_Activity.STARTS_BEZiNTRVL;
        } else {
            this.prefKey = AudioDlg_Activity.IZBRANNIE_CHTECI;
        }
        this.stars = sharedPreferences.getStringSet(this.prefKey, new LinkedHashSet());
    }

    public void myRefreshAdapter(List<ChtecObj> list) {
        this.listState = (ArrayList) list;
        notifyDataSetChanged();
    }

    @Override // android.widget.ArrayAdapter, android.widget.BaseAdapter, android.widget.SpinnerAdapter
    public View getDropDownView(int i, View view, ViewGroup viewGroup) {
        return getCustomView(i, view, viewGroup);
    }

    @Override // android.widget.ArrayAdapter, android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        return getCustomView(i, view, viewGroup);
    }

    public View getCustomView(int i, View view, ViewGroup viewGroup) {
        ViewHolder viewHolder;
        if (view == null) {
            view = LayoutInflater.from(this.mContext).inflate(R.layout.spinner_star_item, (ViewGroup) null);
            viewHolder = new ViewHolder();
            viewHolder.mTextView = (TextView) view.findViewById(R.id.text);
            viewHolder.mCheckBox = (CheckBox) view.findViewById(R.id.checkbox);
            view.setTag(viewHolder);
        } else {
            viewHolder = (ViewHolder) view.getTag();
        }
        viewHolder.mTextView.setText(this.listState.get(i).getTitle());
        this.isFromView = true;
        if (this.listState.get(i).isSelected()) {
            viewHolder.mCheckBox.setChecked(true);
            viewHolder.mTextView.setTextColor(-1020653);
            viewHolder.mTextView.setTypeface(Typeface.DEFAULT_BOLD);
        } else {
            viewHolder.mCheckBox.setChecked(false);
            viewHolder.mTextView.setTextColor(ViewCompat.MEASURED_STATE_MASK);
            viewHolder.mTextView.setTypeface(Typeface.DEFAULT);
        }
        this.isFromView = false;
        viewHolder.mCheckBox.setTag(Integer.valueOf(i));
        viewHolder.mCheckBox.setOnCheckedChangeListener(this.clickStarListner);
        viewHolder.mTextView.setTag(Integer.valueOf(i));
        viewHolder.mTextView.setOnClickListener(this.clickTextlistner);
        return view;
    }

    private class ViewHolder {
        private CheckBox mCheckBox;
        private TextView mTextView;

        private ViewHolder() {
        }
    }
}
