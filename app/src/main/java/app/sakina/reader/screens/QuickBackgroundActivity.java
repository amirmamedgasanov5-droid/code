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

public class QuickBackgroundActivity extends FragmentActivity {
    public static final int DAY_BACK_COLOR = -328966;
    public static final String KEY_FON = "fon_listmix";
    public static final int NIGHT_BACK_COLOR = -15263977;
    static final String mainPref = "app.sakina.reader_preferences";
    private ThemeFontsConfig fontsConf;
    boolean isDefault_back_mode;
    private boolean nightRead;
    String[] ninePatchArray;
    SharedPreferences sp_Menu;

    @Override
    protected void onCreate(Bundle bundle) {
        int i;
        super.onCreate(bundle);
        Display defaultDisplay = getWindowManager().getDefaultDisplay();
        Point point = new Point();
        defaultDisplay.getSize(point);
        int i2 = point.x;
        int i3 = point.y;
        requestWindowFeature(8);
        getWindow().setFlags(2, 2);
        getWindow().setFlags(1024, 1024);
        WindowManager.LayoutParams attributes = getWindow().getAttributes();
        attributes.height = i3;
        if (getResources().getConfiguration().orientation == 1) {
            attributes.width = i2 / 4;
        } else {
            int i4 = i2 / 8;
            int i5 = 140;
            if (i4 > 140) {
                i5 = i2 / 7;
            }
            attributes.width = i5;
        }
        attributes.alpha = 1.0f;
        attributes.dimAmount = 0.0f;
        attributes.gravity = GravityCompat.END;
        getWindow().setAttributes(attributes);
        setFinishOnTouchOutside(true);
        setContentView(R.layout.choose_ui_data_list);
        String stringExtra = getIntent().getStringExtra(StartQuranMode.WHAT_QURAN_KEY);
        int i6 = 0;
        this.sp_Menu = getSharedPreferences(stringExtra, 0);
        this.nightRead = this.sp_Menu.getBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false);
        this.fontsConf = new ThemeFontsConfig(this, stringExtra);
        ((TextView) findViewById(R.id.tvNameUIpref)).setText("Фон");
        ListView listView = (ListView) findViewById(R.id.lv_Check);
        this.isDefault_back_mode = getSharedPreferences("app.sakina.reader_preferences", 0).getBoolean("is_default_background_choode_mode", true);
        if (this.isDefault_back_mode) {
            i = R.array.background_title;
        } else {
            i = R.array.back_array_png9_title;
            this.ninePatchArray = getResources().getStringArray(R.array.back_array_png9_values);
        }
        listView.setChoiceMode(1);
        listView.setAdapter((ListAdapter) ArrayAdapter.createFromResource(this, i, android.R.layout.simple_list_item_single_choice));
        String string = this.sp_Menu.getString(KEY_FON, "back_0");
        int i7 = 0;
        while (true) {
            if (i7 > 50) {
                break;
            }
            if (string.equals("back_" + i7)) {
                i6 = i7;
                break;
            }
            i7++;
        }
        listView.setItemChecked(i6, true);
        listView.setOnItemClickListener(new AdapterView.OnItemClickListener() {
            @Override
            public void onItemClick(AdapterView<?> adapterView, View view, int i8, long j) {
                if (QuickBackgroundActivity.this.nightRead) {
                    QuickBackgroundActivity.this.fontsConf.dayNightSwitch();
                    QuickBackgroundActivity.this.nightRead = false;
                }
                AppLog.d(BookmarksDb.LOG_TAG, "prefBackSimple setOnItemSelectedListener ");
                SharedPreferences.Editor edit = QuickBackgroundActivity.this.sp_Menu.edit();
                if (QuickBackgroundActivity.this.isDefault_back_mode) {
                    edit.putString(QuickBackgroundActivity.KEY_FON, "back_" + i8);
                } else {
                    edit.putString(QuickBackgroundActivity.KEY_FON, QuickBackgroundActivity.this.ninePatchArray[i8]);
                }
                edit.apply();
            }
        });
    }
}
