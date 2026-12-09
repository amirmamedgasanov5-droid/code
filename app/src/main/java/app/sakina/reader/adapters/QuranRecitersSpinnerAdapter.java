package app.sakina.reader.adapters;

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
import app.sakina.reader.R;
import app.sakina.reader.screens.AudioDialogActivity;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.models.ReciterItem;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

public class QuranRecitersSpinnerAdapter extends ArrayAdapter<ReciterItem> {
    private boolean bez_interval;
    CompoundButton.OnCheckedChangeListener clickStarListner;
    View.OnClickListener clickTextlistner;
    private boolean isFromView;
    private ArrayList<ReciterItem> listState;
    private Context mContext;
    private QuranRecitersSpinnerAdapter myAdapter;
    private String prefKey;
    SharedPreferences sPref;
    Spinner spinner;
    Set<String> stars;

    public QuranRecitersSpinnerAdapter(Context context, SharedPreferences sharedPreferences, boolean z, List<ReciterItem> list, Spinner spinner) {
        super(context, 0, list);
        this.isFromView = false;
        this.clickTextlistner = new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                int intValue = ((Integer) view.getTag()).intValue();
                if (!QuranRecitersSpinnerAdapter.this.isFromView) {
                    QuranRecitersSpinnerAdapter.this.spinner.setSelection(intValue);
                }
                View rootView = view.getRootView();
                rootView.dispatchKeyEvent(new KeyEvent(0, 4));
                rootView.dispatchKeyEvent(new KeyEvent(1, 4));
            }
        };
        this.clickStarListner = new CompoundButton.OnCheckedChangeListener() {
            @Override
            public void onCheckedChanged(CompoundButton compoundButton, boolean z2) {
                int intValue = ((Integer) compoundButton.getTag()).intValue();
                AppLog.e("QuranG isFromView", QuranRecitersSpinnerAdapter.this.isFromView + "");
                ((ReciterItem) QuranRecitersSpinnerAdapter.this.listState.get(intValue)).setSelected(z2);
                String valueOf = String.valueOf(intValue);
                SharedPreferences.Editor edit = QuranRecitersSpinnerAdapter.this.sPref.edit();
                if (!QuranRecitersSpinnerAdapter.this.stars.contains(valueOf)) {
                    QuranRecitersSpinnerAdapter.this.stars.add(valueOf);
                } else {
                    QuranRecitersSpinnerAdapter.this.stars.remove(valueOf);
                }
                edit.putStringSet(QuranRecitersSpinnerAdapter.this.prefKey, QuranRecitersSpinnerAdapter.this.stars);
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
            this.prefKey = AudioDialogActivity.STARTS_BEZiNTRVL;
        } else {
            this.prefKey = AudioDialogActivity.IZBRANNIE_CHTECI;
        }
        this.stars = sharedPreferences.getStringSet(this.prefKey, new LinkedHashSet());
    }

    public void myRefreshAdapter(List<ReciterItem> list) {
        this.listState = (ArrayList) list;
        notifyDataSetChanged();
    }

    @Override
    public View getDropDownView(int i, View view, ViewGroup viewGroup) {
        return getCustomView(i, view, viewGroup);
    }

    @Override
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
