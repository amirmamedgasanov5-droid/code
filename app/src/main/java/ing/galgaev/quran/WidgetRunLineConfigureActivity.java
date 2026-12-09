package ing.galgaev.quran;

import android.app.Activity;
import android.appwidget.AppWidgetManager;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.View;
import android.widget.RadioGroup;

/* loaded from: classes.dex */
public class WidgetRunLineConfigureActivity extends Activity {
    public static final String PREFS_NAME = "ing.galgaev.quran.WidgetRunLine";
    public static final String PREF_PREFIX_KEY = "appwidget_";
    int mAppWidgetId = 0;
    View.OnClickListener mOnClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.WidgetRunLineConfigureActivity.1
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            WidgetRunLineConfigureActivity widgetRunLineConfigureActivity = WidgetRunLineConfigureActivity.this;
            WidgetRunLine.updateAppWidget(widgetRunLineConfigureActivity, AppWidgetManager.getInstance(widgetRunLineConfigureActivity), WidgetRunLineConfigureActivity.this.mAppWidgetId);
            Intent intent = new Intent();
            intent.putExtra("appWidgetId", WidgetRunLineConfigureActivity.this.mAppWidgetId);
            WidgetRunLineConfigureActivity.this.setResult(-1, intent);
            WidgetRunLineConfigureActivity.this.finish();
        }
    };
    RadioGroup.OnCheckedChangeListener radioGroupListner = new RadioGroup.OnCheckedChangeListener() { // from class: ing.galgaev.quran.WidgetRunLineConfigureActivity.2
        @Override // android.widget.RadioGroup.OnCheckedChangeListener
        public void onCheckedChanged(RadioGroup radioGroup, int i) {
            WidgetRunLineConfigureActivity widgetRunLineConfigureActivity = WidgetRunLineConfigureActivity.this;
            switch (i) {
                case R.id.radioHair /* 2131296843 */:
                    WidgetRunLineConfigureActivity.saveTitlePref(widgetRunLineConfigureActivity, widgetRunLineConfigureActivity.mAppWidgetId, Widget.WG_QURAN_STARS);
                    break;
                case R.id.radioHijra /* 2131296844 */:
                    WidgetRunLineConfigureActivity.saveTitlePref(widgetRunLineConfigureActivity, widgetRunLineConfigureActivity.mAppWidgetId, Widget.WG_HIJRA);
                    break;
                case R.id.radioNames /* 2131296845 */:
                    WidgetRunLineConfigureActivity.saveTitlePref(widgetRunLineConfigureActivity, widgetRunLineConfigureActivity.mAppWidgetId, Widget.WG_NAMES);
                    break;
                case R.id.radioTranslate /* 2131296850 */:
                    WidgetRunLineConfigureActivity.saveTitlePref(widgetRunLineConfigureActivity, widgetRunLineConfigureActivity.mAppWidgetId, Widget.WG_QURAN);
                    break;
                case R.id.radioUlama /* 2131296851 */:
                    WidgetRunLineConfigureActivity.saveTitlePref(widgetRunLineConfigureActivity, widgetRunLineConfigureActivity.mAppWidgetId, Widget.WG_ULYAMA);
                    break;
            }
            WidgetRunLine.updateAppWidget(widgetRunLineConfigureActivity, AppWidgetManager.getInstance(widgetRunLineConfigureActivity), WidgetRunLineConfigureActivity.this.mAppWidgetId);
            Intent intent = new Intent();
            intent.putExtra("appWidgetId", WidgetRunLineConfigureActivity.this.mAppWidgetId);
            WidgetRunLineConfigureActivity.this.setResult(-1, intent);
            WidgetRunLineConfigureActivity.this.finish();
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

    @Override // android.app.Activity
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
