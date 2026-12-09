package ing.galgaev.quran.activity;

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
import com.mta.tehreer.unicode.Script;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.common.ThemeFontsConfig;

/* loaded from: classes.dex */
public class PrefFastBack extends FragmentActivity {
    public static final int DAY_BACK_COLOR = -328966;
    public static final String KEY_FON = "fon_listmix";
    public static final int NIGHT_BACK_COLOR = -15263977;
    static final String mainPref = "ing.galgaev.quran_preferences";
    private ThemeFontsConfig fontsConf;
    boolean isDefault_back_mode;
    private boolean nightRead;
    String[] ninePatchArray;
    SharedPreferences sp_Menu;

    @Override // androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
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
            int i5 = Script.NUSHU;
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
        this.isDefault_back_mode = getSharedPreferences("ing.galgaev.quran_preferences", 0).getBoolean("is_default_background_choode_mode", true);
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
        listView.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: ing.galgaev.quran.activity.PrefFastBack.1
            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(AdapterView<?> adapterView, View view, int i8, long j) {
                if (PrefFastBack.this.nightRead) {
                    PrefFastBack.this.fontsConf.dayNightSwitch();
                    PrefFastBack.this.nightRead = false;
                }
                Log.d(DB_GBookmarks.LOG_TAG, "prefBackSimple setOnItemSelectedListener ");
                SharedPreferences.Editor edit = PrefFastBack.this.sp_Menu.edit();
                if (PrefFastBack.this.isDefault_back_mode) {
                    edit.putString(PrefFastBack.KEY_FON, "back_" + i8);
                } else {
                    edit.putString(PrefFastBack.KEY_FON, PrefFastBack.this.ninePatchArray[i8]);
                }
                edit.apply();
            }
        });
    }
}
