package ing.galgaev.quran.adapters;

import android.content.Context;
import android.content.SharedPreferences;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.CheckBox;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import ing.galgaev.quran.R;
import ing.galgaev.quran.dialog.DialogSoundVolume;
import ing.galgaev.quran.menu.MenuF_Visibility;
import ing.galgaev.quran.objects.Panel_Construction;
import ing.galgaev.quran.objects.Panel_Obj;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class ZubriLeftPaneAdapter extends BaseAdapter {
    Context ctx;
    private String[] itemNames;
    private LayoutInflater mInflater;
    private final SharedPreferences sPref;
    View.OnClickListener cb_click_listner = new View.OnClickListener() { // from class: ing.galgaev.quran.adapters.ZubriLeftPaneAdapter.1
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            CheckBox checkBox = (CheckBox) view;
            String prefName = ((Panel_Obj) checkBox.getTag()).getPrefName();
            if (prefName.equals(MenuF_Visibility.TRANSLATE_VIS) | prefName.equals(MenuF_Visibility.TAFSIR_VIS) | prefName.equals(MenuF_Visibility.ARAB_VIS)) {
                ZubriLeftPaneAdapter.this.otkluchitTextVnastroikah(prefName, checkBox.isChecked());
            }
            if ((prefName.equals(DialogSoundVolume.QURAN_ON_AUDIO) | prefName.equals(DialogSoundVolume.TRANSLATE_ON_AUDIO)) || prefName.equals(DialogSoundVolume.TAFSIR_ON_AUDIO)) {
                ZubriLeftPaneAdapter.this.otkluchitAudioVnastroikah(prefName, checkBox.isChecked());
            }
        }
    };
    private ArrayList<Panel_Obj> panel_ObjList = new Panel_Construction(3).getPanel_ObjsList();

    /* JADX INFO: Access modifiers changed from: private */
    public void otkluchitAudioVnastroikah(String str, boolean z) {
    }

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return i;
    }

    public ZubriLeftPaneAdapter(Context context) {
        this.mInflater = LayoutInflater.from(context);
        this.ctx = context;
        this.sPref = this.ctx.getSharedPreferences("pref_Quran_Zubri", 0);
        getFromRes();
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return this.panel_ObjList.size();
    }

    @Override // android.widget.Adapter
    public Object getItem(int i) {
        return Integer.valueOf(i);
    }

    @Override // android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        ViewHolder viewHolder;
        if (view == null) {
            view = this.mInflater.inflate(R.layout.listmix_leftpanel_item, (ViewGroup) null);
            viewHolder = new ViewHolder();
            viewHolder.icon = (ImageView) view.findViewById(R.id.iconLMlleftPanel);
            viewHolder.tv_itemName = (TextView) view.findViewById(R.id.tvLMlleftPanel);
            viewHolder.group_views = (LinearLayout) view.findViewById(R.id.linGroup);
            viewHolder.item_views = (RelativeLayout) view.findViewById(R.id.rlAll_Items);
            viewHolder.tv_GroupName = (TextView) view.findViewById(R.id.tvGroupName);
            viewHolder.checkBox = (CheckBox) view.findViewById(R.id.cbPanel_LM);
            viewHolder.checkBox.setOnClickListener(this.cb_click_listner);
            view.setTag(viewHolder);
        } else {
            viewHolder = (ViewHolder) view.getTag();
        }
        Panel_Obj panel_Obj = this.panel_ObjList.get(i);
        if (panel_Obj.isGroup()) {
            viewHolder.item_views.setVisibility(8);
            viewHolder.group_views.setVisibility(0);
            viewHolder.tv_GroupName.setText(panel_Obj.getName());
            viewHolder.tv_itemName.setText("NE_ZAKRIVAI");
        } else if (panel_Obj.isSelectable()) {
            viewHolder.group_views.setVisibility(8);
            viewHolder.item_views.setVisibility(0);
            viewHolder.checkBox.setVisibility(0);
            viewHolder.tv_itemName.setText(panel_Obj.getName());
            viewHolder.checkBox.setChecked(readPref(panel_Obj.getPrefName()));
            viewHolder.checkBox.setTag(panel_Obj);
            viewHolder.icon.setImageResource(panel_Obj.getIconId());
        } else {
            viewHolder.group_views.setVisibility(8);
            viewHolder.checkBox.setVisibility(8);
            viewHolder.item_views.setVisibility(0);
            viewHolder.icon.setImageResource(panel_Obj.getIconId());
            viewHolder.tv_itemName.setText(panel_Obj.getName());
        }
        return view;
    }

    private boolean readPref(String str) {
        return this.sPref.getBoolean(str, true);
    }

    static class ViewHolder {
        CheckBox checkBox;
        LinearLayout group_views;
        ImageView icon;
        RelativeLayout item_views;
        TextView tv_GroupName;
        TextView tv_itemName;

        ViewHolder() {
        }
    }

    private void getFromRes() {
        this.itemNames = this.ctx.getResources().getStringArray(R.array.left_panel_string);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void otkluchitTextVnastroikah(String str, boolean z) {
        if (z) {
            SharedPreferences.Editor edit = this.sPref.edit();
            edit.putBoolean(str, z);
            edit.commit();
            return;
        }
        if (str.equals(MenuF_Visibility.ARAB_VIS)) {
            this.sPref.edit().putBoolean(MenuF_Visibility.TRANSLATE_VIS, true).commit();
        }
        if (str.equals(MenuF_Visibility.TRANSLATE_VIS)) {
            this.sPref.edit().putBoolean(MenuF_Visibility.ARAB_VIS, true).commit();
        }
        SharedPreferences.Editor edit2 = this.sPref.edit();
        edit2.putBoolean(str, z);
        edit2.commit();
        notifyDataSetChanged();
    }
}
