package app.sakina.reader.screens;

import android.content.SharedPreferences;
import android.graphics.Point;
import android.os.Bundle;
import android.view.Display;
import android.view.View;
import android.view.WindowManager;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TextView;
import androidx.core.view.GravityCompat;
import androidx.fragment.app.FragmentActivity;
import app.sakina.reader.R;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.StartQuranMode;
import app.sakina.reader.core.ThemeFontsConfig;

public class ThemeListActivity extends FragmentActivity {
    ThemeFontsConfig fontsConf;
    private String prishol_Ot;
    SharedPreferences sp_Menu;

    @Override
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        Display defaultDisplay = getWindowManager().getDefaultDisplay();
        Point point = new Point();
        defaultDisplay.getSize(point);
        int i = point.x;
        int i2 = point.y;
        requestWindowFeature(8);
        getWindow().setFlags(1024, 1024);
        WindowManager.LayoutParams attributes = getWindow().getAttributes();
        attributes.height = i2;
        if (getResources().getConfiguration().orientation == 1) {
            attributes.width = i / 4;
        } else {
            int i3 = i / 8;
            int i4 = 140;
            if (i3 > 140) {
                i4 = i / 7;
            }
            attributes.width = i4;
        }
        attributes.alpha = 1.0f;
        attributes.gravity = GravityCompat.START;
        getWindow().setAttributes(attributes);
        setFinishOnTouchOutside(true);
        setContentView(R.layout.choose_ui_data_list);
        this.prishol_Ot = getIntent().getStringExtra(StartQuranMode.WHAT_QURAN_KEY);
        this.sp_Menu = getSharedPreferences(this.prishol_Ot, 0);
        String str = this.prishol_Ot;
        if (str != null) {
            this.fontsConf = new ThemeFontsConfig(this, str);
        } else {
            this.fontsConf = new ThemeFontsConfig(this);
        }
        ((TextView) findViewById(R.id.tvNameUIpref)).setText("Тема");
        ListView listView = (ListView) findViewById(R.id.lv_Check);
        listView.setChoiceMode(1);
        listView.setAdapter((ListAdapter) ArrayAdapter.createFromResource(this, R.array.theme_choose_title, android.R.layout.simple_list_item_single_choice));
        listView.setItemChecked(this.sp_Menu.getInt("number_theme", 0), true);
        listView.setOnItemClickListener(new AdapterView.OnItemClickListener() {
            @Override
            public void onItemClick(AdapterView<?> adapterView, View view, int i5, long j) {
                AppLog.d(BookmarksDb.LOG_TAG, "prefBackSimple setOnItemSelectedListener ");
                ThemeListActivity.this.fontsConf.chageTheme(i5);
            }
        });
    }
}
