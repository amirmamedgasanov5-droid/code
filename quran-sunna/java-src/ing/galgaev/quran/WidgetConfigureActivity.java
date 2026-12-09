package ing.galgaev.quran;

import android.app.Activity;
import android.appwidget.AppWidgetManager;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.View;
import android.widget.AdapterView;
import android.widget.RadioGroup;
import android.widget.Spinner;

/* loaded from: classes.dex */
public class WidgetConfigureActivity extends Activity {
    public static final String PREFS_NAME = "ing.galgaev.quran.Widget";
    public static final String PREF_BACKGROUND_KEY = "back_widget_";
    public static final String PREF_TEXT_KEY = "text_widget_";
    RadioGroup rb;
    Spinner spinBack;
    int mAppWidgetId = 0;
    View.OnClickListener addWidgetClick = new View.OnClickListener() { // from class: ing.galgaev.quran.WidgetConfigureActivity.1
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            WidgetConfigureActivity widgetConfigureActivity = WidgetConfigureActivity.this;
            Widget.updateAppWidget(widgetConfigureActivity, AppWidgetManager.getInstance(widgetConfigureActivity), WidgetConfigureActivity.this.mAppWidgetId);
            Intent intent = new Intent();
            intent.putExtra("appWidgetId", WidgetConfigureActivity.this.mAppWidgetId);
            WidgetConfigureActivity.this.setResult(-1, intent);
            WidgetConfigureActivity.this.finish();
        }
    };
    RadioGroup.OnCheckedChangeListener radioGroupListner = new RadioGroup.OnCheckedChangeListener() { // from class: ing.galgaev.quran.WidgetConfigureActivity.2
        @Override // android.widget.RadioGroup.OnCheckedChangeListener
        public void onCheckedChanged(RadioGroup radioGroup, int i) {
            WidgetConfigureActivity widgetConfigureActivity = WidgetConfigureActivity.this;
            switch (i) {
                case R.id.radioAskarStars /* 2131296828 */:
                    WidgetConfigureActivity.saveTextVerPref(widgetConfigureActivity, widgetConfigureActivity.mAppWidgetId, Widget.WG_AZKAR_STAR);
                    break;
                case R.id.radioHijra /* 2131296844 */:
                    WidgetConfigureActivity.saveTextVerPref(widgetConfigureActivity, widgetConfigureActivity.mAppWidgetId, Widget.WG_HIJRA);
                    break;
                case R.id.radioNames /* 2131296845 */:
                    WidgetConfigureActivity.saveTextVerPref(widgetConfigureActivity, widgetConfigureActivity.mAppWidgetId, Widget.WG_NAMES);
                    break;
                case R.id.radioStars /* 2131296847 */:
                    WidgetConfigureActivity.saveTextVerPref(widgetConfigureActivity, widgetConfigureActivity.mAppWidgetId, Widget.WG_QURAN_STARS);
                    break;
                case R.id.radioTranslate /* 2131296850 */:
                    WidgetConfigureActivity.saveTextVerPref(widgetConfigureActivity, widgetConfigureActivity.mAppWidgetId, Widget.WG_QURAN);
                    break;
                case R.id.radioUlama /* 2131296851 */:
                    WidgetConfigureActivity.saveTextVerPref(widgetConfigureActivity, widgetConfigureActivity.mAppWidgetId, Widget.WG_ULYAMA);
                    break;
            }
        }
    };
    AdapterView.OnItemSelectedListener spinBackClick = new AdapterView.OnItemSelectedListener() { // from class: ing.galgaev.quran.WidgetConfigureActivity.3
        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(AdapterView<?> adapterView) {
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
            SharedPreferences.Editor edit = WidgetConfigureActivity.this.getSharedPreferences(WidgetConfigureActivity.PREFS_NAME, 0).edit();
            edit.putString(WidgetConfigureActivity.PREF_BACKGROUND_KEY + WidgetConfigureActivity.this.mAppWidgetId, String.valueOf(i));
            edit.apply();
        }
    };

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setResult(0);
        setContentView(R.layout.reminder_widget_configure);
        findViewById(R.id.add_button).setOnClickListener(this.addWidgetClick);
        this.rb = (RadioGroup) findViewById(R.id.rgWidget_choose);
        this.rb.setOnCheckedChangeListener(this.radioGroupListner);
        this.spinBack = (Spinner) findViewById(R.id.spinnerWidBack);
        this.spinBack.setOnItemSelectedListener(this.spinBackClick);
        Bundle extras = getIntent().getExtras();
        if (extras != null) {
            this.mAppWidgetId = extras.getInt("appWidgetId", 0);
        }
        if (this.mAppWidgetId == 0) {
            finish();
        }
    }

    static void saveTextVerPref(Context context, int i, String str) {
        SharedPreferences.Editor edit = context.getSharedPreferences(PREFS_NAME, 0).edit();
        edit.putString(PREF_TEXT_KEY + i, str);
        edit.apply();
    }

    static void deleteTitlePref(Context context, int i) {
        SharedPreferences.Editor edit = context.getSharedPreferences(PREFS_NAME, 0).edit();
        edit.remove(PREF_TEXT_KEY + i);
        edit.remove(PREF_BACKGROUND_KEY + i);
        edit.apply();
    }

    public static String[] getPrefsInString(Context context, int i) {
        SharedPreferences sharedPreferences = context.getSharedPreferences(PREFS_NAME, 0);
        String string = sharedPreferences.getString(PREF_TEXT_KEY + i, null);
        String string2 = sharedPreferences.getString(PREF_BACKGROUND_KEY + i, null);
        if (string != null && !string.equals(Widget.WG_QURAN)) {
            if (string.equals(Widget.WG_QURAN_STARS)) {
                return new String[]{Widget.WG_QURAN_STARS, string2, ""};
            }
            if (string.equals(Widget.WG_ULYAMA)) {
                return new String[]{Widget.WG_ULYAMA, string2, ""};
            }
            if (string.equals(Widget.WG_AZKAR_STAR)) {
                return new String[]{Widget.WG_AZKAR_STAR, string2, ""};
            }
            if (string.equals(Widget.WG_NAMES)) {
                return new String[]{Widget.WG_NAMES, string2, ""};
            }
            if (string.equals(Widget.WG_HIJRA)) {
                return new String[]{Widget.WG_HIJRA, string2, ""};
            }
            return null;
        }
        return new String[]{Widget.WG_QURAN, string2, ""};
    }
}
