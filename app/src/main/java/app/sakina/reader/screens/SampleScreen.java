package app.sakina.reader.screens;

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
import app.sakina.reader.R;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.models.PrefCheckbox;
import java.util.ArrayList;

public class SampleScreen extends FragmentActivity {
    private MyCustomAdapter dataAdapter;

    private void checkButtonClick() {
    }

    @Override
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.pref_listview_check_main);
        displayListView();
        checkButtonClick();
    }

    private void displayListView() {
        ArrayList arrayList = new ArrayList();
        arrayList.add(new PrefCheckbox("AFG", "Afghanistan", false));
        arrayList.add(new PrefCheckbox("ALB", "Albania", true));
        arrayList.add(new PrefCheckbox("DZA", "Algeria", false));
        arrayList.add(new PrefCheckbox("ASM", "American Samoa", true));
        arrayList.add(new PrefCheckbox("AND", "Andorra", true));
        arrayList.add(new PrefCheckbox("AGO", "Angola", false));
        arrayList.add(new PrefCheckbox("AIA", "Anguilla", false));
        this.dataAdapter = new MyCustomAdapter(this, R.layout.pref_list_item, arrayList);
        ListView listView = (ListView) findViewById(R.id.lv_Check);
        listView.setAdapter((ListAdapter) this.dataAdapter);
        listView.setOnItemClickListener(new AdapterView.OnItemClickListener() {
            @Override
            public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
                PrefCheckbox pref_cbVar = (PrefCheckbox) adapterView.getItemAtPosition(i);
                Toast.makeText(SampleScreen.this.getApplicationContext(), "Clicked on Row: " + pref_cbVar.getName(), 1).show();
            }
        });
    }

    private class MyCustomAdapter extends ArrayAdapter<PrefCheckbox> {
        private ArrayList<PrefCheckbox> countryList;

        public MyCustomAdapter(Context context, int i, ArrayList<PrefCheckbox> arrayList) {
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

        @Override
        public View getView(int i, View view, ViewGroup viewGroup) {
            ViewHolder viewHolder;
            AppLog.d(BookmarksDb.LOG_TAG, String.valueOf(i));
            if (view == null) {
                view = ((LayoutInflater) SampleScreen.this.getSystemService("layout_inflater")).inflate(R.layout.pref_list_item, (ViewGroup) null);
                viewHolder = new ViewHolder();
                viewHolder.tvOpisanie = (TextView) view.findViewById(R.id.prefTV);
                viewHolder.cbGalka = (CheckBox) view.findViewById(R.id.prefCB);
                view.setTag(viewHolder);
                viewHolder.cbGalka.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View view2) {
                        CheckBox checkBox = (CheckBox) view2;
                        PrefCheckbox pref_cbVar = (PrefCheckbox) checkBox.getTag();
                        Toast.makeText(SampleScreen.this.getApplicationContext(), "Clicked on Checkbox: " + ((Object) checkBox.getText()) + " is " + checkBox.isChecked(), 1).show();
                        pref_cbVar.setSelected(checkBox.isChecked());
                    }
                });
            } else {
                viewHolder = (ViewHolder) view.getTag();
            }
            PrefCheckbox pref_cbVar = this.countryList.get(i);
            viewHolder.tvOpisanie.setText(" (" + pref_cbVar.getCode() + ")");
            viewHolder.cbGalka.setText(pref_cbVar.getName());
            viewHolder.cbGalka.setChecked(pref_cbVar.isSelected());
            viewHolder.cbGalka.setTag(pref_cbVar);
            return view;
        }
    }
}
