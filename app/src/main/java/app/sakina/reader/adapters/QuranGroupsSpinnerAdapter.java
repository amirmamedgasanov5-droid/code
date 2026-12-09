package app.sakina.reader.adapters;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.TextView;
import app.sakina.reader.R;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.contracts.AdapterClickListener;
import app.sakina.reader.models.FavoriteGroupItem;
import java.util.ArrayList;
import java.util.List;

public class QuranGroupsSpinnerAdapter extends ArrayAdapter<FavoriteGroupItem> {
    private boolean isFromView;
    private ArrayList<FavoriteGroupItem> listState;
    private Context mContext;
    private QuranGroupsSpinnerAdapter myAdapter;
    AdapterClickListener myClickListner;

    public QuranGroupsSpinnerAdapter(Context context, int i, List<FavoriteGroupItem> list) {
        super(context, i, list);
        this.isFromView = false;
        this.mContext = context;
        this.myClickListner = (AdapterClickListener) context;
        this.listState = (ArrayList) list;
        this.myAdapter = this;
    }

    public void myRefreshAdapter(List<FavoriteGroupItem> list) {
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
            view = LayoutInflater.from(this.mContext).inflate(R.layout.spinner_chb_item, (ViewGroup) null);
            viewHolder = new ViewHolder();
            viewHolder.mTextView = (TextView) view.findViewById(R.id.text);
            viewHolder.mCheckBox = (CheckBox) view.findViewById(R.id.checkbox);
            view.setTag(viewHolder);
        } else {
            viewHolder = (ViewHolder) view.getTag();
        }
        viewHolder.mTextView.setText(this.listState.get(i).getTitle());
        this.isFromView = true;
        viewHolder.mCheckBox.setChecked(this.listState.get(i).isSelected());
        this.isFromView = false;
        viewHolder.mCheckBox.setTag(Integer.valueOf(i));
        viewHolder.mCheckBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
            @Override
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                int intValue = ((Integer) compoundButton.getTag()).intValue();
                if (QuranGroupsSpinnerAdapter.this.isFromView) {
                    return;
                }
                StringBuilder sb = new StringBuilder();
                sb.append(!QuranGroupsSpinnerAdapter.this.isFromView);
                sb.append("");
                AppLog.e("QuranG isFromView", sb.toString());
                ((FavoriteGroupItem) QuranGroupsSpinnerAdapter.this.listState.get(intValue)).setSelected(z);
                QuranGroupsSpinnerAdapter.this.myClickListner.simpleClick(intValue, compoundButton);
            }
        });
        return view;
    }

    private class ViewHolder {
        private CheckBox mCheckBox;
        private TextView mTextView;

        private ViewHolder() {
        }
    }
}
