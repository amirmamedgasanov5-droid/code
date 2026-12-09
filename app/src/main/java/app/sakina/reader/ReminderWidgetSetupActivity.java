package app.sakina.reader;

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

public class ReminderWidgetSetupActivity extends Activity {
    public static final String PREFS_NAME = "app.sakina.reader.ReminderWidget";
    public static final String PREF_BACKGROUND_KEY = "back_widget_";
    public static final String PREF_TEXT_KEY = "text_widget_";
    RadioGroup rb;
    Spinner spinBack;
    int mAppWidgetId = 0;
    View.OnClickListener addWidgetClick = new View.OnClickListener() {
        @Override
        public void onClick(View view) {
            ReminderWidgetSetupActivity widgetConfigureActivity = ReminderWidgetSetupActivity.this;
            ReminderWidget.updateAppWidget(widgetConfigureActivity, AppWidgetManager.getInstance(widgetConfigureActivity), ReminderWidgetSetupActivity.this.mAppWidgetId);
            Intent intent = new Intent();
            intent.putExtra("appWidgetId", ReminderWidgetSetupActivity.this.mAppWidgetId);
            ReminderWidgetSetupActivity.this.setResult(-1, intent);
            ReminderWidgetSetupActivity.this.finish();
        }
    };
    RadioGroup.OnCheckedChangeListener radioGroupListner = new RadioGroup.OnCheckedChangeListener() {
        @Override
        public void onCheckedChanged(RadioGroup radioGroup, int i) {
            ReminderWidgetSetupActivity widgetConfigureActivity = ReminderWidgetSetupActivity.this;
            switch (i) {
                case R.id.radioAskarStars /* 2131296828 */:
                    ReminderWidgetSetupActivity.saveTextVerPref(widgetConfigureActivity, widgetConfigureActivity.mAppWidgetId, ReminderWidget.WG_AZKAR_STAR);
                    break;
                case R.id.radioHijra /* 2131296844 */:
                    ReminderWidgetSetupActivity.saveTextVerPref(widgetConfigureActivity, widgetConfigureActivity.mAppWidgetId, ReminderWidget.WG_HIJRA);
                    break;
                case R.id.radioNames /* 2131296845 */:
                    ReminderWidgetSetupActivity.saveTextVerPref(widgetConfigureActivity, widgetConfigureActivity.mAppWidgetId, ReminderWidget.WG_NAMES);
                    break;
                case R.id.radioStars /* 2131296847 */:
                    ReminderWidgetSetupActivity.saveTextVerPref(widgetConfigureActivity, widgetConfigureActivity.mAppWidgetId, ReminderWidget.WG_QURAN_STARS);
                    break;
                case R.id.radioTranslate /* 2131296850 */:
                    ReminderWidgetSetupActivity.saveTextVerPref(widgetConfigureActivity, widgetConfigureActivity.mAppWidgetId, ReminderWidget.WG_QURAN);
                    break;
                case R.id.radioUlama /* 2131296851 */:
                    ReminderWidgetSetupActivity.saveTextVerPref(widgetConfigureActivity, widgetConfigureActivity.mAppWidgetId, ReminderWidget.WG_ULYAMA);
                    break;
            }
        }
    };
    AdapterView.OnItemSelectedListener spinBackClick = new AdapterView.OnItemSelectedListener() {
        @Override
        public void onNothingSelected(AdapterView<?> adapterView) {
        }

        @Override
        public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
            SharedPreferences.Editor edit = ReminderWidgetSetupActivity.this.getSharedPreferences(ReminderWidgetSetupActivity.PREFS_NAME, 0).edit();
            edit.putString(ReminderWidgetSetupActivity.PREF_BACKGROUND_KEY + ReminderWidgetSetupActivity.this.mAppWidgetId, String.valueOf(i));
            edit.apply();
        }
    };

    @Override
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
        if (string != null && !string.equals(ReminderWidget.WG_QURAN)) {
            if (string.equals(ReminderWidget.WG_QURAN_STARS)) {
                return new String[]{ReminderWidget.WG_QURAN_STARS, string2, ""};
            }
            if (string.equals(ReminderWidget.WG_ULYAMA)) {
                return new String[]{ReminderWidget.WG_ULYAMA, string2, ""};
            }
            if (string.equals(ReminderWidget.WG_AZKAR_STAR)) {
                return new String[]{ReminderWidget.WG_AZKAR_STAR, string2, ""};
            }
            if (string.equals(ReminderWidget.WG_NAMES)) {
                return new String[]{ReminderWidget.WG_NAMES, string2, ""};
            }
            if (string.equals(ReminderWidget.WG_HIJRA)) {
                return new String[]{ReminderWidget.WG_HIJRA, string2, ""};
            }
            return null;
        }
        return new String[]{ReminderWidget.WG_QURAN, string2, ""};
    }
}
