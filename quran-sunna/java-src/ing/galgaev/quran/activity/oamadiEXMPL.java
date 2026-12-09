package ing.galgaev.quran.activity;

import android.content.Context;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.CheckBox;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.fragment.app.FragmentActivity;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.objects.pref_cb;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class oamadiEXMPL extends FragmentActivity {
    private MyCustomAdapter dataAdapter;

    private void checkButtonClick() {
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.pref_listview_check_main);
        displayListView();
        checkButtonClick();
    }

    private void displayListView() {
        ArrayList arrayList = new ArrayList();
        arrayList.add(new pref_cb("AFG", "Afghanistan", false));
        arrayList.add(new pref_cb("ALB", "Albania", true));
        arrayList.add(new pref_cb("DZA", "Algeria", false));
        arrayList.add(new pref_cb("ASM", "American Samoa", true));
        arrayList.add(new pref_cb("AND", "Andorra", true));
        arrayList.add(new pref_cb("AGO", "Angola", false));
        arrayList.add(new pref_cb("AIA", "Anguilla", false));
        this.dataAdapter = new MyCustomAdapter(this, R.layout.pref_list_item, arrayList);
        ListView listView = (ListView) findViewById(R.id.lv_Check);
        listView.setAdapter((ListAdapter) this.dataAdapter);
        listView.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: ing.galgaev.quran.activity.oamadiEXMPL.1
            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
                pref_cb pref_cbVar = (pref_cb) adapterView.getItemAtPosition(i);
                Toast.makeText(oamadiEXMPL.this.getApplicationContext(), "Clicked on Row: " + pref_cbVar.getName(), 1).show();
            }
        });
    }

    private class MyCustomAdapter extends ArrayAdapter<pref_cb> {
        private ArrayList<pref_cb> countryList;

        public MyCustomAdapter(Context context, int i, ArrayList<pref_cb> arrayList) {
            super(context, i, arrayList);
            this.countryList = new ArrayList<>();
            this.countryList.addAll(arrayList);
        }

        private class ViewHolder {
            CheckBox cbGalka;
            TextView tvOpisanie;

            private ViewHolder() {
            }
        }

        @Override // android.widget.ArrayAdapter, android.widget.Adapter
        public View getView(int i, View view, ViewGroup viewGroup) {
            ViewHolder viewHolder;
            Log.d(DB_GBookmarks.LOG_TAG, String.valueOf(i));
            if (view == null) {
                view = ((LayoutInflater) oamadiEXMPL.this.getSystemService("layout_inflater")).inflate(R.layout.pref_list_item, (ViewGroup) null);
                viewHolder = new ViewHolder();
                viewHolder.tvOpisanie = (TextView) view.findViewById(R.id.prefTV);
                viewHolder.cbGalka = (CheckBox) view.findViewById(R.id.prefCB);
                view.setTag(viewHolder);
                viewHolder.cbGalka.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.activity.oamadiEXMPL.MyCustomAdapter.1
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view2) {
                        CheckBox checkBox = (CheckBox) view2;
                        pref_cb pref_cbVar = (pref_cb) checkBox.getTag();
                        Toast.makeText(oamadiEXMPL.this.getApplicationContext(), "Clicked on Checkbox: " + ((Object) checkBox.getText()) + " is " + checkBox.isChecked(), 1).show();
                        pref_cbVar.setSelected(checkBox.isChecked());
                    }
                });
            } else {
                viewHolder = (ViewHolder) view.getTag();
            }
            pref_cb pref_cbVar = this.countryList.get(i);
            viewHolder.tvOpisanie.setText(" (" + pref_cbVar.getCode() + ")");
            viewHolder.cbGalka.setText(pref_cbVar.getName());
            viewHolder.cbGalka.setChecked(pref_cbVar.isSelected());
            viewHolder.cbGalka.setTag(pref_cbVar);
            return view;
        }
    }
}
