package app.sakina.reader.screens;

import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.SeekBar;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.Switch;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import app.sakina.reader.R;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.ThemeFontsConfig;
import app.sakina.reader.dialogs.DialogMushaf;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.settings.SettingsVisibility;

public class QuickFontsActivity extends FragmentActivity implements View.OnClickListener, CompoundButton.OnCheckedChangeListener {
    private static final String LAST_CHOOSED_TEXT = "lastFontPrefChoose";
    static final String OT_KOGO = "otKogoPrishel";
    static final int SWITCH_ARABIC = 100;
    static final int SWITCH_PEREVOD = 200;
    public static final String TITLES_FULL = "imenaFull";
    public static final String TITLES_SHORT = "imenaShort";
    Boolean ArabVisibility;
    Boolean PerevodVisibility;
    Boolean TransVisibility;
    private boolean arabicIsEnable;
    float intervalArabic;
    float intervalPerevod;
    float intervalTrans;
    private boolean perevodIsEnable;
    LinearLayout prefer_panel;
    String prishol_Ot;
    RadioButton radioArabic;
    RadioButton radioPerevod;
    RadioButton radioTrans;
    String[] razdel;
    String[] razdel_Names;
    int rzmArabic;
    int rzmPerevod;
    int rzmTrans;
    SharedPreferences sPref;
    SeekBar seekBarLineSpace;
    SeekBar seekBarTextIndent;
    SeekBar seekBarTextSize;
    Typeface shriftArabic;
    Typeface shriftPerevod;
    Typeface shriftTrans;
    private Spinner spinColors;
    private Spinner spinFonts;
    private ArrayAdapter<?> spinerColorAdapter;
    private ArrayAdapter<?> spinnerFontsAdapter;
    Switch switch_Visibil;
    private boolean transIsEnable;
    TextView tvTextIndent;
    TextView tvTextLineSpace;
    TextView tvTextSize;
    int valueFontInterval;
    int valueFontSize;
    int valueTextIndent;
    private String verMushaf;
    private String verPerevod;
    private String verTafsir;
    final String LOG_TAG = BookmarksDb.LOG_TAG;
    private String adresFont = SettingsFonts.RU_FONT_NN;
    private String keyFont = SettingsFonts.FONT_KEY_PEREVOD;
    private String colorKey = SettingsFonts.COLOR_KEY_PEREVOD;
    private String gdeColorSpiner = "Смысловой перевод";
    private boolean perviiPuskSpineraColor = true;
    private boolean perviiPuskSpineraFonts = true;
    boolean isCreatedUI = false;
    int[] colors = {R.color.font_0, R.color.font_1, R.color.font_2, R.color.font_3, R.color.font_4, R.color.font_5, R.color.font_6, R.color.font_7, R.color.font_8, R.color.font_9, R.color.font_10, R.color.font_11, R.color.font_12, R.color.font_13, R.color.font_14, R.color.font_15, R.color.font_16, R.color.font_17, R.color.font_18};

    public static boolean isLocalWorkPref(String str) {
        return ((str.hashCode() == 1653067775 && str.equals(LAST_CHOOSED_TEXT)) ? (char) 0 : (char) 65535) == 0;
    }

    private boolean textShortNameTextEnanble(RadioButton radioButton, String str) {
        if (str.equals("")) {
            radioButton.setText("");
            radioButton.setEnabled(false);
            return false;
        }
        radioButton.setText(str);
        radioButton.setOnClickListener(this);
        return true;
    }

    private void dostupnostElementovUI() {
        if (this.prishol_Ot.equals("pref_Quran_Visual")) {
            this.switch_Visibil.setVisibility(8);
            this.spinColors.setVisibility(8);
            this.seekBarTextIndent.setVisibility(8);
            this.tvTextIndent.setVisibility(8);
        }
    }

    @Override
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.dialog_fonts_spin_ext);
        Intent intent = getIntent();
        this.prishol_Ot = intent.getStringExtra("otKogoPrishel");
        this.razdel = intent.getStringArrayExtra(TITLES_SHORT);
        this.razdel_Names = intent.getStringArrayExtra(TITLES_FULL);
        this.sPref = getSharedPreferences(this.prishol_Ot, 0);
        this.verMushaf = this.sPref.getString("Choose_Quran_text", DialogMushaf.Mushaf.Q_UTHMAN_ME.key);
        this.verPerevod = this.sPref.getString("Choose_Perevod", DialogMushaf.Mushaf.P_KULIEV_OLD.key);
        this.verTafsir = this.sPref.getString("Choose_Tafsir", DialogMushaf.Mushaf.T_SAADI_RU.key);
        loadAllPref();
        this.prefer_panel = (LinearLayout) findViewById(R.id.Layout_If_Visibility);
        this.prefer_panel.setVisibility(4);
        this.radioArabic = (RadioButton) findViewById(R.id.radioArabic);
        this.arabicIsEnable = textShortNameTextEnanble(this.radioArabic, this.razdel[0]);
        this.radioPerevod = (RadioButton) findViewById(R.id.radioPerevod);
        this.perevodIsEnable = textShortNameTextEnanble(this.radioPerevod, this.razdel[1]);
        this.radioTrans = (RadioButton) findViewById(R.id.radioTrans);
        this.transIsEnable = textShortNameTextEnanble(this.radioTrans, this.razdel[2]);
        this.switch_Visibil = (Switch) findViewById(R.id.switchVisibility);
        this.valueFontInterval = (int) this.intervalPerevod;
        this.seekBarLineSpace = (SeekBar) findViewById(R.id.seekLineSpace);
        this.tvTextLineSpace = (TextView) findViewById(R.id.tvTextLineSpace);
        mejStrochInterval(this.intervalPerevod);
        this.seekBarLineSpace.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                int i2 = i + 5;
                TextView textView = QuickFontsActivity.this.tvTextLineSpace;
                StringBuilder sb = new StringBuilder();
                sb.append("Межстрочный интервал ");
                double d = i2;
                Double.isNaN(d);
                double d2 = d / 10.0d;
                sb.append(d2);
                textView.setText(sb.toString());
                AppLog.d(BookmarksDb.LOG_TAG, " valueFontInterval " + d2 + " size " + i2);
                QuickFontsActivity.this.valueFontInterval = i2;
            }

            @Override
            public void onStopTrackingTouch(SeekBar seekBar) {
                SharedPreferences.Editor edit = QuickFontsActivity.this.sPref.edit();
                if (QuickFontsActivity.this.radioArabic.isChecked()) {
                    edit.putInt(SettingsFonts.INTERVAL_KEY_ARAB, QuickFontsActivity.this.valueFontInterval);
                }
                if (QuickFontsActivity.this.radioPerevod.isChecked()) {
                    edit.putInt(SettingsFonts.INTERVAL_KEY_PEREVOD, QuickFontsActivity.this.valueFontInterval);
                }
                if (QuickFontsActivity.this.radioTrans.isChecked()) {
                    edit.putInt(SettingsFonts.INTERVAL_KEY_TAFSIR, QuickFontsActivity.this.valueFontInterval);
                }
                edit.commit();
            }
        });
        this.seekBarTextSize = (SeekBar) findViewById(R.id.sbTextSize);
        this.tvTextSize = (TextView) findViewById(R.id.tvTextSize);
        razmerTexta(this.rzmPerevod);
        this.valueFontSize = this.rzmPerevod;
        this.seekBarTextSize.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                QuickFontsActivity.this.tvTextSize.setText("Размер текста " + (seekBar.getProgress() + 10));
                QuickFontsActivity.this.valueFontSize = i + 10;
            }

            @Override
            public void onStopTrackingTouch(SeekBar seekBar) {
                SharedPreferences.Editor edit = QuickFontsActivity.this.sPref.edit();
                if (QuickFontsActivity.this.radioArabic.isChecked()) {
                    edit.putInt(SettingsFonts.SIZE_KEY_ARAB, QuickFontsActivity.this.valueFontSize);
                }
                if (QuickFontsActivity.this.radioPerevod.isChecked()) {
                    edit.putInt(SettingsFonts.SIZE_KEY_PEREVOD, QuickFontsActivity.this.valueFontSize);
                }
                if (QuickFontsActivity.this.radioTrans.isChecked()) {
                    edit.putInt(SettingsFonts.SIZE_KEY_TAFSIR, QuickFontsActivity.this.valueFontSize);
                }
                edit.commit();
            }
        });
        this.tvTextIndent = (TextView) findViewById(R.id.tvTextIndent);
        this.seekBarTextIndent = (SeekBar) findViewById(R.id.sbTextIndent);
        this.seekBarTextIndent.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                QuickFontsActivity.this.tvTextIndent.setText("Отступ текста " + seekBar.getProgress());
                QuickFontsActivity.this.valueTextIndent = i;
            }

            @Override
            public void onStopTrackingTouch(SeekBar seekBar) {
                SharedPreferences.Editor edit = QuickFontsActivity.this.sPref.edit();
                edit.putInt(SettingsFonts.FONT_KEY_INDENT_GROUP, QuickFontsActivity.this.valueTextIndent);
                edit.commit();
            }
        });
        setSpinnerColorsUI();
        setSpinnerFontsUI();
        dostupnostElementovUI();
    }

    private void pervayaUstanovkaDlyaUI() {
        int i;
        float f;
        this.keyFont = this.sPref.getString(LAST_CHOOSED_TEXT, SettingsFonts.FONT_KEY_PEREVOD);
        Boolean bool = true;
        int i2 = this.valueTextIndent;
        if (this.keyFont.equals(SettingsFonts.FONT_KEY_ARAB)) {
            this.radioArabic.setChecked(true);
            this.colorKey = SettingsFonts.COLOR_KEY_ARAB;
            this.gdeColorSpiner = this.razdel_Names[0];
            bool = this.ArabVisibility;
            i = this.rzmArabic;
            f = this.intervalArabic;
            resetSpiners(this.verMushaf);
        } else if (this.keyFont.equals(SettingsFonts.FONT_KEY_PEREVOD)) {
            this.radioPerevod.setChecked(true);
            this.colorKey = SettingsFonts.COLOR_KEY_PEREVOD;
            this.gdeColorSpiner = this.razdel_Names[1];
            bool = this.PerevodVisibility;
            i = this.rzmPerevod;
            f = this.intervalPerevod;
            resetSpiners(this.verPerevod);
        } else if (this.keyFont.equals(SettingsFonts.FONT_KEY_TAFSIR)) {
            this.radioTrans.setChecked(true);
            this.colorKey = SettingsFonts.COLOR_KEY_TAFSIR;
            this.gdeColorSpiner = this.razdel_Names[2];
            bool = this.TransVisibility;
            i = this.rzmTrans;
            f = this.intervalTrans;
            resetSpiners(this.verTafsir);
        } else {
            i = 16;
            f = 1.0f;
        }
        this.switch_Visibil.setChecked(bool.booleanValue());
        if (bool.booleanValue()) {
            this.prefer_panel.setVisibility(0);
            razmerTexta(i);
            mejStrochInterval(f);
            otstupTexta(i2);
        } else {
            this.prefer_panel.setVisibility(4);
        }
        this.switch_Visibil.setOnCheckedChangeListener(this);
    }

    private void setSpinnerColorsUI() {
        this.spinColors = (Spinner) findViewById(R.id.spinnerColor);
        this.spinerColorAdapter = new ArrayAdapter<String>(this, R.layout.spinner_dropdown_font_color_item, getResources().getStringArray(R.array.color_title)) {
            @Override
            public View getDropDownView(int i, View view, ViewGroup viewGroup) {
                View dropDownView = super.getDropDownView(i, view, viewGroup);
                TextView textView = (TextView) dropDownView;
                AppLog.d(BookmarksDb.LOG_TAG, "=-=-=-= сработал spinner COLOR Adapter " + i);
                if (i == 0) {
                    textView.setOnClickListener(new View.OnClickListener() {
                        @Override
                        public void onClick(View view2) {
                            QuickFontsActivity.this.startUserColorSelect(QuickFontsActivity.this.prishol_Ot, QuickFontsActivity.this.colorKey);
                            QuickFontsActivity.this.finish();
                        }
                    });
                    textView.setTypeface(textView.getTypeface(), 1);
                    textView.setBackgroundResource(R.drawable.visual_help_polos_color);
                } else {
                    textView.setBackgroundResource(QuickFontsActivity.this.colors[i]);
                    textView.setTextColor(-1);
                }
                return dropDownView;
            }
        };
        this.spinerColorAdapter.setDropDownViewResource(R.layout.spinner_dropdown_font_color_item);
        this.spinColors.setAdapter((SpinnerAdapter) this.spinerColorAdapter);
        this.spinColors.setSelection(5);
        this.spinColors.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
            @Override
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            @Override
            public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
                AppLog.d(BookmarksDb.LOG_TAG, "=-=-=-= сработал spinner  COLOR onItemSelected " + i);
                TextView textView = (TextView) adapterView.getChildAt(0);
                if (textView != null) {
                    textView.setText("Цвет : " + QuickFontsActivity.this.gdeColorSpiner);
                    textView.setBackgroundColor(QuickFontsActivity.this.sPref.getInt(QuickFontsActivity.this.colorKey, ThemeFontsConfig.DAY_FONT_COLOR));
                    textView.setTextSize(16.0f);
                }
                if (!QuickFontsActivity.this.perviiPuskSpineraColor && i != 0) {
                    SharedPreferences.Editor edit = QuickFontsActivity.this.sPref.edit();
                    edit.putInt(QuickFontsActivity.this.colorKey, QuickFontsActivity.this.getResources().getColor(QuickFontsActivity.this.colors[i]));
                    edit.commit();
                    AppLog.d(BookmarksDb.LOG_TAG, "colors[position] " + QuickFontsActivity.this.colors[i]);
                    ((TextView) adapterView.getChildAt(0)).setBackgroundColor(QuickFontsActivity.this.sPref.getInt(QuickFontsActivity.this.colorKey, ThemeFontsConfig.DAY_FONT_COLOR));
                }
                QuickFontsActivity.this.perviiPuskSpineraColor = false;
            }
        });
    }

    private void setSpinnerFontsUI() {
        this.spinFonts = (Spinner) findViewById(R.id.spinnerFonts);
        pervayaUstanovkaDlyaUI();
        this.spinFonts.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() {
            @Override
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            @Override
            public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
                AppLog.d(BookmarksDb.LOG_TAG, "сработал spinner FONT onItemSelected " + i);
                TextView textView = (TextView) adapterView.getChildAt(0);
                if (textView != null) {
                    textView.setTextSize(18.0f);
                }
                if (!QuickFontsActivity.this.perviiPuskSpineraFonts) {
                    SharedPreferences.Editor edit = QuickFontsActivity.this.sPref.edit();
                    if (i == 0) {
                        edit.putString(QuickFontsActivity.this.keyFont, "");
                    } else {
                        edit.putString(QuickFontsActivity.this.keyFont, QuickFontsActivity.this.adresFont + i + ".ttf");
                    }
                    edit.commit();
                    AppLog.d(BookmarksDb.LOG_TAG, "FONT " + QuickFontsActivity.this.adresFont + i + ".ttf");
                }
                QuickFontsActivity.this.perviiPuskSpineraFonts = false;
            }
        });
    }

    private void setDataAdapterFonts(int i) {
        String[] stringArray;
        if (i == 100) {
            stringArray = getResources().getStringArray(R.array.fonts_names_arabic);
        } else {
            stringArray = getResources().getStringArray(R.array.fonts_names_cyrillic);
        }
        this.spinnerFontsAdapter = new ArrayAdapter<String>(this, R.layout.spinner_dropdown_font_typeface_item, stringArray) {
            @Override
            public View getDropDownView(int i2, View view, ViewGroup viewGroup) {
                View dropDownView = super.getDropDownView(i2, view, viewGroup);
                TextView textView = (TextView) dropDownView;
                AppLog.d(BookmarksDb.LOG_TAG, "сработал spinner FONT Adapter " + i2);
                if (i2 != 0) {
                    textView.setTypeface(Typeface.createFromAsset(QuickFontsActivity.this.getAssets(), QuickFontsActivity.this.adresFont + i2 + ".ttf"));
                }
                if (i2 % 2 == 1) {
                    textView.setBackgroundColor(-12369085);
                } else {
                    textView.setBackgroundColor(-13421773);
                }
                return dropDownView;
            }
        };
        this.spinnerFontsAdapter.setDropDownViewResource(R.layout.spinner_dropdown_font_typeface_item);
        this.spinFonts.setAdapter((SpinnerAdapter) this.spinnerFontsAdapter);
    }

    private void razmerTexta(int i) {
        this.seekBarTextSize.setProgress(i - 10);
        this.tvTextSize.setText("Размер текста " + i);
    }

    private void mejStrochInterval(float f) {
        this.tvTextLineSpace.setText("Межстрочный интервал " + f);
        this.seekBarLineSpace.setProgress((int) ((f * 10.0f) - 5.0f));
    }

    private void otstupTexta(int i) {
        this.tvTextIndent.setText("Отступ текста " + this.valueTextIndent);
        this.seekBarTextIndent.setProgress(this.valueTextIndent);
    }

    @Override
    public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
        if (z) {
            this.prefer_panel.setVisibility(0);
        } else {
            this.prefer_panel.setVisibility(4);
        }
        SharedPreferences.Editor edit = this.sPref.edit();
        if (this.radioArabic.isChecked()) {
            edit.putBoolean(SettingsVisibility.ARAB_VIS, z);
        }
        if (this.radioPerevod.isChecked()) {
            edit.putBoolean(SettingsVisibility.TRANSLATE_VIS, z);
        }
        if (this.radioTrans.isChecked()) {
            edit.putBoolean(SettingsVisibility.TAFSIR_VIS, z);
        }
        edit.commit();
        loadVisibilPref();
        if (this.razdel[2].equals("Тафсир")) {
            if ((!this.ArabVisibility.booleanValue()) && (!this.PerevodVisibility.booleanValue())) {
                if (this.keyFont.equals(SettingsFonts.FONT_KEY_ARAB)) {
                    edit.putBoolean(SettingsVisibility.TRANSLATE_VIS, true);
                }
                if (this.keyFont.equals(SettingsFonts.FONT_KEY_PEREVOD)) {
                    edit.putBoolean(SettingsVisibility.ARAB_VIS, true);
                }
                edit.commit();
                return;
            }
            return;
        }
        if ((!this.ArabVisibility.booleanValue()) && (!this.TransVisibility.booleanValue())) {
            if (this.keyFont.equals(SettingsFonts.FONT_KEY_ARAB)) {
                edit.putBoolean(SettingsVisibility.TAFSIR_VIS, true);
            }
            if (this.keyFont.equals(SettingsFonts.FONT_KEY_TAFSIR)) {
                edit.putBoolean(SettingsVisibility.ARAB_VIS, true);
            }
            edit.commit();
        }
    }

    @Override
    public void onClick(View view) {
        AppLog.d(BookmarksDb.LOG_TAG, "сработал онКлик");
        SharedPreferences.Editor edit = this.sPref.edit();
        int id = view.getId();
        if (id == R.id.radioArabic) {
            loadAllPref();
            this.keyFont = SettingsFonts.FONT_KEY_ARAB;
            this.colorKey = SettingsFonts.COLOR_KEY_ARAB;
            this.gdeColorSpiner = this.razdel_Names[0];
            this.switch_Visibil.setChecked(this.ArabVisibility.booleanValue());
            resetSpiners(this.verMushaf);
            razmerTexta(this.rzmArabic);
            mejStrochInterval(this.intervalArabic);
            if (this.ArabVisibility.booleanValue()) {
                this.prefer_panel.setVisibility(0);
            } else {
                this.prefer_panel.setVisibility(4);
            }
        } else if (id == R.id.radioPerevod) {
            loadAllPref();
            this.keyFont = SettingsFonts.FONT_KEY_PEREVOD;
            this.colorKey = SettingsFonts.COLOR_KEY_PEREVOD;
            this.gdeColorSpiner = this.razdel_Names[1];
            this.switch_Visibil.setChecked(this.PerevodVisibility.booleanValue());
            resetSpiners(this.verPerevod);
            razmerTexta(this.rzmPerevod);
            mejStrochInterval(this.intervalPerevod);
            if (this.PerevodVisibility.booleanValue()) {
                this.prefer_panel.setVisibility(0);
            } else {
                this.prefer_panel.setVisibility(4);
            }
        } else if (id == R.id.radioTrans) {
            loadAllPref();
            this.keyFont = SettingsFonts.FONT_KEY_TAFSIR;
            this.colorKey = SettingsFonts.COLOR_KEY_TAFSIR;
            this.gdeColorSpiner = this.razdel_Names[2];
            this.switch_Visibil.setChecked(this.TransVisibility.booleanValue());
            resetSpiners(this.verTafsir);
            razmerTexta(this.rzmTrans);
            mejStrochInterval(this.intervalTrans);
            if (this.TransVisibility.booleanValue()) {
                this.prefer_panel.setVisibility(0);
            } else {
                this.prefer_panel.setVisibility(4);
            }
        }
        edit.putString(LAST_CHOOSED_TEXT, this.keyFont);
        edit.commit();
    }

    boolean isArabicText(String str) {
        return DialogMushaf.isArabicText(str);
    }

    private void resetSpiners(String str) {
        String[] stringArray;
        AppLog.d(BookmarksDb.LOG_TAG, "resetSpiners() ");
        this.perviiPuskSpineraColor = true;
        this.perviiPuskSpineraFonts = true;
        this.spinColors.setAdapter((SpinnerAdapter) this.spinerColorAdapter);
        if (isArabicText(str)) {
            this.adresFont = SettingsFonts.Q_FONT_NN;
            stringArray = getResources().getStringArray(R.array.fonts_values_arabic);
            setDataAdapterFonts(100);
        } else {
            this.adresFont = SettingsFonts.RU_FONT_NN;
            stringArray = getResources().getStringArray(R.array.fonts_values_ru);
            setDataAdapterFonts(200);
        }
        int length = stringArray.length;
        int i = 0;
        for (int i2 = 0; i2 < length && !stringArray[i2].equals(this.sPref.getString(this.keyFont, "")); i2++) {
            i++;
        }
        this.spinFonts.setSelection(i);
    }

    void startUserColorSelect(String str, String str2) {
        Intent intent = new Intent();
        intent.setClass(this, ColorChooserActivity.class);
        intent.putExtra("otKogoPrishel", str);
        intent.putExtra("newColorView", str2);
        startActivity(intent);
    }

    private void loadVisibilPref() {
        this.TransVisibility = Boolean.valueOf(this.sPref.getBoolean(SettingsVisibility.TAFSIR_VIS, true));
        this.ArabVisibility = Boolean.valueOf(this.sPref.getBoolean(SettingsVisibility.ARAB_VIS, true));
        this.PerevodVisibility = Boolean.valueOf(this.sPref.getBoolean(SettingsVisibility.TRANSLATE_VIS, true));
    }

    private void loadAllPref() {
        loadVisibilPref();
        this.valueTextIndent = this.sPref.getInt(SettingsFonts.FONT_KEY_INDENT_GROUP, 0);
        this.rzmArabic = this.sPref.getInt(SettingsFonts.SIZE_KEY_ARAB, 21);
        this.rzmPerevod = this.sPref.getInt(SettingsFonts.SIZE_KEY_PEREVOD, 17);
        this.rzmTrans = this.sPref.getInt(SettingsFonts.SIZE_KEY_TAFSIR, 17);
        this.intervalArabic = this.sPref.getInt(SettingsFonts.INTERVAL_KEY_ARAB, 10) / 10.0f;
        this.intervalPerevod = this.sPref.getInt(SettingsFonts.INTERVAL_KEY_PEREVOD, 10) / 10.0f;
        this.intervalTrans = this.sPref.getInt(SettingsFonts.INTERVAL_KEY_TAFSIR, 10) / 10.0f;
        this.shriftArabic = SettingsFonts.changeShrift(this, this.sPref, SettingsFonts.FONT_KEY_ARAB, SettingsFonts.Q_FONT_1);
        this.shriftPerevod = SettingsFonts.changeShrift(this, this.sPref, SettingsFonts.FONT_KEY_PEREVOD, null);
        this.shriftTrans = SettingsFonts.changeShrift(this, this.sPref, SettingsFonts.FONT_KEY_TAFSIR, null);
    }
}
