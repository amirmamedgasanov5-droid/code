package ing.galgaev.quran.adapters;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.TextView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.intrface.MyAdapterClickListner;
import ing.galgaev.quran.objects.GroupStarObj;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class QuranGroupsSpinnerAdapter extends ArrayAdapter<GroupStarObj> {
    private boolean isFromView;
    private ArrayList<GroupStarObj> listState;
    private Context mContext;
    private QuranGroupsSpinnerAdapter myAdapter;
    MyAdapterClickListner myClickListner;

    /* JADX WARN: Multi-variable type inference failed */
    public QuranGroupsSpinnerAdapter(Context context, int i, List<GroupStarObj> list) {
        super(context, i, list);
        this.isFromView = false;
        this.mContext = context;
        this.myClickListner = (MyAdapterClickListner) context;
        this.listState = (ArrayList) list;
        this.myAdapter = this;
    }

    public void myRefreshAdapter(List<GroupStarObj> list) {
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
        viewHolder.mCheckBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ing.galgaev.quran.adapters.QuranGroupsSpinnerAdapter.1
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                int intValue = ((Integer) compoundButton.getTag()).intValue();
                if (QuranGroupsSpinnerAdapter.this.isFromView) {
                    return;
                }
                StringBuilder sb = new StringBuilder();
                sb.append(!QuranGroupsSpinnerAdapter.this.isFromView);
                sb.append("");
                Log.e("QuranG isFromView", sb.toString());
                ((GroupStarObj) QuranGroupsSpinnerAdapter.this.listState.get(intValue)).setSelected(z);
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
