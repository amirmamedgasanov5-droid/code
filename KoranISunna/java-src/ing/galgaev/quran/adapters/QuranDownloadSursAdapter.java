package ing.galgaev.quran.adapters;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.CheckBox;
import ing.galgaev.quran.R;
import ing.galgaev.quran.common.UtilsTime;
import ing.galgaev.quran.objects.SelectableRow_Obj;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class QuranDownloadSursAdapter extends ArrayAdapter<SelectableRow_Obj> {
    View.OnClickListener cb_click_listner;
    private Context ctx;
    public ArrayList<SelectableRow_Obj> loadsurList;

    public QuranDownloadSursAdapter(Context context, int i, ArrayList<SelectableRow_Obj> arrayList) {
        super(context, i, arrayList);
        this.cb_click_listner = new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.QuranDownloadSursAdapter.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                CheckBox checkBox = (CheckBox) view;
                ((SelectableRow_Obj) checkBox.getTag()).setSelected(checkBox.isChecked());
            }
        };
        this.ctx = context;
        this.loadsurList = new ArrayList<>();
        this.loadsurList.addAll(arrayList);
    }

    private class ViewHolder {
        CheckBox cb_name;

        private ViewHolder() {
        }
    }

    @Override // android.widget.ArrayAdapter, android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        ViewHolder viewHolder;
        if (view == null) {
            view = ((LayoutInflater) this.ctx.getSystemService("layout_inflater")).inflate(R.layout.quran_download_audio_sura_item, (ViewGroup) null);
            viewHolder = new ViewHolder();
            viewHolder.cb_name = (CheckBox) view.findViewById(R.id.checkBox1);
            view.setTag(viewHolder);
            viewHolder.cb_name.setOnClickListener(this.cb_click_listner);
        } else {
            viewHolder = (ViewHolder) view.getTag();
        }
        SelectableRow_Obj selectableRow_Obj = this.loadsurList.get(i);
        viewHolder.cb_name.setText((selectableRow_Obj.getPos() + 1) + UtilsTime.PROBEL + selectableRow_Obj.getName());
        viewHolder.cb_name.setChecked(selectableRow_Obj.isSelected());
        viewHolder.cb_name.setTag(selectableRow_Obj);
        return view;
    }
}
