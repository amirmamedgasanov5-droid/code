package app.sakina.reader;

import android.app.Activity;
import android.appwidget.AppWidgetManager;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.View;
import android.widget.RadioGroup;

public class TickerWidgetSetupActivity extends Activity {
    public static final String PREFS_NAME = "app.sakina.reader.TickerWidget";
    public static final String PREF_PREFIX_KEY = "appwidget_";
    int mAppWidgetId = 0;
    View.OnClickListener mOnClickListener = new View.OnClickListener() {
        @Override
        public void onClick(View view) {
            TickerWidgetSetupActivity widgetRunLineConfigureActivity = TickerWidgetSetupActivity.this;
            TickerWidget.updateAppWidget(widgetRunLineConfigureActivity, AppWidgetManager.getInstance(widgetRunLineConfigureActivity), TickerWidgetSetupActivity.this.mAppWidgetId);
            Intent intent = new Intent();
            intent.putExtra("appWidgetId", TickerWidgetSetupActivity.this.mAppWidgetId);
            TickerWidgetSetupActivity.this.setResult(-1, intent);
            TickerWidgetSetupActivity.this.finish();
        }
    };
    RadioGroup.OnCheckedChangeListener radioGroupListner = new RadioGroup.OnCheckedChangeListener() {
        @Override
        public void onCheckedChanged(RadioGroup radioGroup, int i) {
            TickerWidgetSetupActivity widgetRunLineConfigureActivity = TickerWidgetSetupActivity.this;
            switch (i) {
                case R.id.radioHair /* 2131296843 */:
                    TickerWidgetSetupActivity.saveTitlePref(widgetRunLineConfigureActivity, widgetRunLineConfigureActivity.mAppWidgetId, ReminderWidget.WG_QURAN_STARS);
                    break;
                case R.id.radioHijra /* 2131296844 */:
                    TickerWidgetSetupActivity.saveTitlePref(widgetRunLineConfigureActivity, widgetRunLineConfigureActivity.mAppWidgetId, ReminderWidget.WG_HIJRA);
                    break;
                case R.id.radioNames /* 2131296845 */:
                    TickerWidgetSetupActivity.saveTitlePref(widgetRunLineConfigureActivity, widgetRunLineConfigureActivity.mAppWidgetId, ReminderWidget.WG_NAMES);
                    break;
                case R.id.radioTranslate /* 2131296850 */:
                    TickerWidgetSetupActivity.saveTitlePref(widgetRunLineConfigureActivity, widgetRunLineConfigureActivity.mAppWidgetId, ReminderWidget.WG_QURAN);
                    break;
                case R.id.radioUlama /* 2131296851 */:
                    TickerWidgetSetupActivity.saveTitlePref(widgetRunLineConfigureActivity, widgetRunLineConfigureActivity.mAppWidgetId, ReminderWidget.WG_ULYAMA);
                    break;
            }
            TickerWidget.updateAppWidget(widgetRunLineConfigureActivity, AppWidgetManager.getInstance(widgetRunLineConfigureActivity), TickerWidgetSetupActivity.this.mAppWidgetId);
            Intent intent = new Intent();
            intent.putExtra("appWidgetId", TickerWidgetSetupActivity.this.mAppWidgetId);
            TickerWidgetSetupActivity.this.setResult(-1, intent);
            TickerWidgetSetupActivity.this.finish();
        }
    };

    static void saveTitlePref(Context context, int i, String str) {
        SharedPreferences.Editor edit = context.getSharedPreferences(PREFS_NAME, 0).edit();
        edit.putString(PREF_PREFIX_KEY + i, str);
        edit.apply();
    }

    static void deleteTitlePref(Context context, int i) {
        SharedPreferences.Editor edit = context.getSharedPreferences(PREFS_NAME, 0).edit();
        edit.remove(PREF_PREFIX_KEY + i);
        edit.apply();
    }

    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setResult(0);
        setContentView(R.layout.reminder_widget_run_line_configure);
        findViewById(R.id.add_button).setOnClickListener(this.mOnClickListener);
        ((RadioGroup) findViewById(R.id.rgWidget_choose)).setOnCheckedChangeListener(this.radioGroupListner);
        Bundle extras = getIntent().getExtras();
        if (extras != null) {
            this.mAppWidgetId = extras.getInt("appWidgetId", 0);
        }
        if (this.mAppWidgetId == 0) {
            finish();
        }
    }
}
