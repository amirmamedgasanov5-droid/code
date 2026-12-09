package ing.galgaev.quran.activity;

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
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.ThemeFontsConfig;
import ing.galgaev.quran.dialog.DialogMushaf;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.menu.MenuF_Visibility;

/* loaded from: classes.dex */
public class PrefFastFonts extends FragmentActivity implements View.OnClickListener, CompoundButton.OnCheckedChangeListener {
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
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    private String adresFont = MenuF_Fonts.RU_FONT_NN;
    private String keyFont = MenuF_Fonts.FONT_KEY_PEREVOD;
    private String colorKey = MenuF_Fonts.COLOR_KEY_PEREVOD;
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

    @Override // androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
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
        this.seekBarLineSpace.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ing.galgaev.quran.activity.PrefFastFonts.1
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                int i2 = i + 5;
                TextView textView = PrefFastFonts.this.tvTextLineSpace;
                StringBuilder sb = new StringBuilder();
                sb.append("Межстрочный интервал ");
                double d = i2;
                Double.isNaN(d);
                double d2 = d / 10.0d;
                sb.append(d2);
                textView.setText(sb.toString());
                Log.d(DB_GBookmarks.LOG_TAG, " valueFontInterval " + d2 + " size " + i2);
                PrefFastFonts.this.valueFontInterval = i2;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                SharedPreferences.Editor edit = PrefFastFonts.this.sPref.edit();
                if (PrefFastFonts.this.radioArabic.isChecked()) {
                    edit.putInt(MenuF_Fonts.INTERVAL_KEY_ARAB, PrefFastFonts.this.valueFontInterval);
                }
                if (PrefFastFonts.this.radioPerevod.isChecked()) {
                    edit.putInt(MenuF_Fonts.INTERVAL_KEY_PEREVOD, PrefFastFonts.this.valueFontInterval);
                }
                if (PrefFastFonts.this.radioTrans.isChecked()) {
                    edit.putInt(MenuF_Fonts.INTERVAL_KEY_TAFSIR, PrefFastFonts.this.valueFontInterval);
                }
                edit.commit();
            }
        });
        this.seekBarTextSize = (SeekBar) findViewById(R.id.sbTextSize);
        this.tvTextSize = (TextView) findViewById(R.id.tvTextSize);
        razmerTexta(this.rzmPerevod);
        this.valueFontSize = this.rzmPerevod;
        this.seekBarTextSize.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ing.galgaev.quran.activity.PrefFastFonts.2
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                PrefFastFonts.this.tvTextSize.setText("Размер текста " + (seekBar.getProgress() + 10));
                PrefFastFonts.this.valueFontSize = i + 10;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                SharedPreferences.Editor edit = PrefFastFonts.this.sPref.edit();
                if (PrefFastFonts.this.radioArabic.isChecked()) {
                    edit.putInt(MenuF_Fonts.SIZE_KEY_ARAB, PrefFastFonts.this.valueFontSize);
                }
                if (PrefFastFonts.this.radioPerevod.isChecked()) {
                    edit.putInt(MenuF_Fonts.SIZE_KEY_PEREVOD, PrefFastFonts.this.valueFontSize);
                }
                if (PrefFastFonts.this.radioTrans.isChecked()) {
                    edit.putInt(MenuF_Fonts.SIZE_KEY_TAFSIR, PrefFastFonts.this.valueFontSize);
                }
                edit.commit();
            }
        });
        this.tvTextIndent = (TextView) findViewById(R.id.tv_extIndent_res_0x7f090393);
        this.seekBarTextIndent = (SeekBar) findViewById(R.id.sbTextIndent);
        this.seekBarTextIndent.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ing.galgaev.quran.activity.PrefFastFonts.3
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                PrefFastFonts.this.tvTextIndent.setText("Отступ текста " + seekBar.getProgress());
                PrefFastFonts.this.valueTextIndent = i;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                SharedPreferences.Editor edit = PrefFastFonts.this.sPref.edit();
                edit.putInt(MenuF_Fonts.FONT_KEY_INDENT_GROUP, PrefFastFonts.this.valueTextIndent);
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
        this.keyFont = this.sPref.getString(LAST_CHOOSED_TEXT, MenuF_Fonts.FONT_KEY_PEREVOD);
        Boolean bool = true;
        int i2 = this.valueTextIndent;
        if (this.keyFont.equals(MenuF_Fonts.FONT_KEY_ARAB)) {
            this.radioArabic.setChecked(true);
            this.colorKey = MenuF_Fonts.COLOR_KEY_ARAB;
            this.gdeColorSpiner = this.razdel_Names[0];
            bool = this.ArabVisibility;
            i = this.rzmArabic;
            f = this.intervalArabic;
            resetSpiners(this.verMushaf);
        } else if (this.keyFont.equals(MenuF_Fonts.FONT_KEY_PEREVOD)) {
            this.radioPerevod.setChecked(true);
            this.colorKey = MenuF_Fonts.COLOR_KEY_PEREVOD;
            this.gdeColorSpiner = this.razdel_Names[1];
            bool = this.PerevodVisibility;
            i = this.rzmPerevod;
            f = this.intervalPerevod;
            resetSpiners(this.verPerevod);
        } else if (this.keyFont.equals(MenuF_Fonts.FONT_KEY_TAFSIR)) {
            this.radioTrans.setChecked(true);
            this.colorKey = MenuF_Fonts.COLOR_KEY_TAFSIR;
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
        this.spinerColorAdapter = new ArrayAdapter<String>(this, R.layout.spinner_dropdown_font_color_item, getResources().getStringArray(R.array.color_title)) { // from class: ing.galgaev.quran.activity.PrefFastFonts.4
            @Override // android.widget.ArrayAdapter, android.widget.BaseAdapter, android.widget.SpinnerAdapter
            public View getDropDownView(int i, View view, ViewGroup viewGroup) {
                View dropDownView = super.getDropDownView(i, view, viewGroup);
                TextView textView = (TextView) dropDownView;
                Log.d(DB_GBookmarks.LOG_TAG, "=-=-=-= сработал spinner COLOR Adapter " + i);
                if (i == 0) {
                    textView.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.activity.PrefFastFonts.4.1
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view2) {
                            PrefFastFonts.this.startUserColorSelect(PrefFastFonts.this.prishol_Ot, PrefFastFonts.this.colorKey);
                            PrefFastFonts.this.finish();
                        }
                    });
                    textView.setTypeface(textView.getTypeface(), 1);
                    textView.setBackgroundResource(R.drawable.visual_help_polos_color);
                } else {
                    textView.setBackgroundResource(PrefFastFonts.this.colors[i]);
                    textView.setTextColor(-1);
                }
                return dropDownView;
            }
        };
        this.spinerColorAdapter.setDropDownViewResource(R.layout.spinner_dropdown_font_color_item);
        this.spinColors.setAdapter((SpinnerAdapter) this.spinerColorAdapter);
        this.spinColors.setSelection(5);
        this.spinColors.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: ing.galgaev.quran.activity.PrefFastFonts.5
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
                Log.d(DB_GBookmarks.LOG_TAG, "=-=-=-= сработал spinner  COLOR onItemSelected " + i);
                TextView textView = (TextView) adapterView.getChildAt(0);
                if (textView != null) {
                    textView.setText("Цвет : " + PrefFastFonts.this.gdeColorSpiner);
                    textView.setBackgroundColor(PrefFastFonts.this.sPref.getInt(PrefFastFonts.this.colorKey, ThemeFontsConfig.DAY_FONT_COLOR));
                    textView.setTextSize(16.0f);
                }
                if (!PrefFastFonts.this.perviiPuskSpineraColor && i != 0) {
                    SharedPreferences.Editor edit = PrefFastFonts.this.sPref.edit();
                    edit.putInt(PrefFastFonts.this.colorKey, PrefFastFonts.this.getResources().getColor(PrefFastFonts.this.colors[i]));
                    edit.commit();
                    Log.d(DB_GBookmarks.LOG_TAG, "colors[position] " + PrefFastFonts.this.colors[i]);
                    ((TextView) adapterView.getChildAt(0)).setBackgroundColor(PrefFastFonts.this.sPref.getInt(PrefFastFonts.this.colorKey, ThemeFontsConfig.DAY_FONT_COLOR));
                }
                PrefFastFonts.this.perviiPuskSpineraColor = false;
            }
        });
    }

    private void setSpinnerFontsUI() {
        this.spinFonts = (Spinner) findViewById(R.id.spinnerFonts);
        pervayaUstanovkaDlyaUI();
        this.spinFonts.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: ing.galgaev.quran.activity.PrefFastFonts.6
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
                Log.d(DB_GBookmarks.LOG_TAG, "сработал spinner FONT onItemSelected " + i);
                TextView textView = (TextView) adapterView.getChildAt(0);
                if (textView != null) {
                    textView.setTextSize(18.0f);
                }
                if (!PrefFastFonts.this.perviiPuskSpineraFonts) {
                    SharedPreferences.Editor edit = PrefFastFonts.this.sPref.edit();
                    if (i == 0) {
                        edit.putString(PrefFastFonts.this.keyFont, "");
                    } else {
                        edit.putString(PrefFastFonts.this.keyFont, PrefFastFonts.this.adresFont + i + ".ttf");
                    }
                    edit.commit();
                    Log.d(DB_GBookmarks.LOG_TAG, "FONT " + PrefFastFonts.this.adresFont + i + ".ttf");
                }
                PrefFastFonts.this.perviiPuskSpineraFonts = false;
            }
        });
    }

    private void setDataAdapterFonts(int i) {
        String[] stringArray;
        if (i == 100) {
            stringArray = getResources().getStringArray(R.array.fonts_names_arabic);
        } else {
            stringArray = getResources().getStringArray(R.array.fonts_names__yrillic_res_0x7f0334d4);
        }
        this.spinnerFontsAdapter = new ArrayAdapter<String>(this, R.layout.spinner_dropdown_font_typeface_item, stringArray) { // from class: ing.galgaev.quran.activity.PrefFastFonts.7
            @Override // android.widget.ArrayAdapter, android.widget.BaseAdapter, android.widget.SpinnerAdapter
            public View getDropDownView(int i2, View view, ViewGroup viewGroup) {
                View dropDownView = super.getDropDownView(i2, view, viewGroup);
                TextView textView = (TextView) dropDownView;
                Log.d(DB_GBookmarks.LOG_TAG, "сработал spinner FONT Adapter " + i2);
                if (i2 != 0) {
                    textView.setTypeface(Typeface.createFromAsset(PrefFastFonts.this.getAssets(), PrefFastFonts.this.adresFont + i2 + ".ttf"));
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

    @Override // android.widget.CompoundButton.OnCheckedChangeListener
    public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
        if (z) {
            this.prefer_panel.setVisibility(0);
        } else {
            this.prefer_panel.setVisibility(4);
        }
        SharedPreferences.Editor edit = this.sPref.edit();
        if (this.radioArabic.isChecked()) {
            edit.putBoolean(MenuF_Visibility.ARAB_VIS, z);
        }
        if (this.radioPerevod.isChecked()) {
            edit.putBoolean(MenuF_Visibility.TRANSLATE_VIS, z);
        }
        if (this.radioTrans.isChecked()) {
            edit.putBoolean(MenuF_Visibility.TAFSIR_VIS, z);
        }
        edit.commit();
        loadVisibilPref();
        if (this.razdel[2].equals("Тафсир")) {
            if ((!this.ArabVisibility.booleanValue()) && (!this.PerevodVisibility.booleanValue())) {
                if (this.keyFont.equals(MenuF_Fonts.FONT_KEY_ARAB)) {
                    edit.putBoolean(MenuF_Visibility.TRANSLATE_VIS, true);
                }
                if (this.keyFont.equals(MenuF_Fonts.FONT_KEY_PEREVOD)) {
                    edit.putBoolean(MenuF_Visibility.ARAB_VIS, true);
                }
                edit.commit();
                return;
            }
            return;
        }
        if ((!this.ArabVisibility.booleanValue()) && (!this.TransVisibility.booleanValue())) {
            if (this.keyFont.equals(MenuF_Fonts.FONT_KEY_ARAB)) {
                edit.putBoolean(MenuF_Visibility.TAFSIR_VIS, true);
            }
            if (this.keyFont.equals(MenuF_Fonts.FONT_KEY_TAFSIR)) {
                edit.putBoolean(MenuF_Visibility.ARAB_VIS, true);
            }
            edit.commit();
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        Log.d(DB_GBookmarks.LOG_TAG, "сработал онКлик");
        SharedPreferences.Editor edit = this.sPref.edit();
        int id = view.getId();
        if (id == R.id.radioArabic) {
            loadAllPref();
            this.keyFont = MenuF_Fonts.FONT_KEY_ARAB;
            this.colorKey = MenuF_Fonts.COLOR_KEY_ARAB;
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
            this.keyFont = MenuF_Fonts.FONT_KEY_PEREVOD;
            this.colorKey = MenuF_Fonts.COLOR_KEY_PEREVOD;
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
            this.keyFont = MenuF_Fonts.FONT_KEY_TAFSIR;
            this.colorKey = MenuF_Fonts.COLOR_KEY_TAFSIR;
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
        Log.d(DB_GBookmarks.LOG_TAG, "resetSpiners() ");
        this.perviiPuskSpineraColor = true;
        this.perviiPuskSpineraFonts = true;
        this.spinColors.setAdapter((SpinnerAdapter) this.spinerColorAdapter);
        if (isArabicText(str)) {
            this.adresFont = MenuF_Fonts.Q_FONT_NN;
            stringArray = getResources().getStringArray(R.array.fonts_values_arabic);
            setDataAdapterFonts(100);
        } else {
            this.adresFont = MenuF_Fonts.RU_FONT_NN;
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
        intent.setClass(this, PrefColorChoose.class);
        intent.putExtra("otKogoPrishel", str);
        intent.putExtra("newColorView", str2);
        startActivity(intent);
    }

    private void loadVisibilPref() {
        this.TransVisibility = Boolean.valueOf(this.sPref.getBoolean(MenuF_Visibility.TAFSIR_VIS, true));
        this.ArabVisibility = Boolean.valueOf(this.sPref.getBoolean(MenuF_Visibility.ARAB_VIS, true));
        this.PerevodVisibility = Boolean.valueOf(this.sPref.getBoolean(MenuF_Visibility.TRANSLATE_VIS, true));
    }

    private void loadAllPref() {
        loadVisibilPref();
        this.valueTextIndent = this.sPref.getInt(MenuF_Fonts.FONT_KEY_INDENT_GROUP, 0);
        this.rzmArabic = this.sPref.getInt(MenuF_Fonts.SIZE_KEY_ARAB, 21);
        this.rzmPerevod = this.sPref.getInt(MenuF_Fonts.SIZE_KEY_PEREVOD, 17);
        this.rzmTrans = this.sPref.getInt(MenuF_Fonts.SIZE_KEY_TAFSIR, 17);
        this.intervalArabic = this.sPref.getInt(MenuF_Fonts.INTERVAL_KEY_ARAB, 10) / 10.0f;
        this.intervalPerevod = this.sPref.getInt(MenuF_Fonts.INTERVAL_KEY_PEREVOD, 10) / 10.0f;
        this.intervalTrans = this.sPref.getInt(MenuF_Fonts.INTERVAL_KEY_TAFSIR, 10) / 10.0f;
        this.shriftArabic = MenuF_Fonts.changeShrift(this, this.sPref, MenuF_Fonts.FONT_KEY_ARAB, MenuF_Fonts.Q_FONT_1);
        this.shriftPerevod = MenuF_Fonts.changeShrift(this, this.sPref, MenuF_Fonts.FONT_KEY_PEREVOD, null);
        this.shriftTrans = MenuF_Fonts.changeShrift(this, this.sPref, MenuF_Fonts.FONT_KEY_TAFSIR, null);
    }
}
