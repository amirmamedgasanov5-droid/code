package ing.galgaev.quran.dialog;

import android.content.SharedPreferences;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.CompoundButton;
import android.widget.ImageView;
import android.widget.SeekBar;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.Switch;
import android.widget.TabHost;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.PlayQuran_ListMiX;
import ing.galgaev.quran.common.StartQuranMode;

/* loaded from: classes.dex */
public class DialogSoundPWRFX extends AppCompatActivity implements SeekBar.OnSeekBarChangeListener {
    public static final float[] COMPRES_PRST_1;
    public static final float[] COMPRES_PRST_2;
    public static final float[] COMPRES_PRST_3;
    public static final float[] COMP_RATIO_VALS;
    public static final float[] DEF_COMPRES;
    public static final float[] DEF_ECHO;
    public static final float[] DEF_EQ3;
    public static final float[] DEF_REVERB;
    public static final float[] ECHO_PRST_1;
    public static final float[] ECHO_PRST_2;
    public static final float[] ECHO_PRST_3;
    private static String EQ3_OnKey = "EQ3_ON";
    public static final String KEY_TEMPO = "slowdownTempo";
    public static float OFF = 100.01f;
    public static float ON = 111.11f;
    private static String compAttackSecKey = "compAttackSec";
    private static String compHpCutOffHzKey = "compHpCutOffHz";
    private static String compInputGainDbKey = "compInputGainDb";
    private static String compOnKey = "CompON";
    private static String compOutputGainDbKey = "compOutputGainDb";
    private static String compRatioKey = "compRatio";
    private static String compReleaseSecKey = "compReleaseSec";
    private static String compThresholdKey = "compThreshold";
    private static String compWetKey = "compWet";
    private static String echoBeatsKey = "echoBeats";
    private static String echoBmpKey = "echoBmp";
    private static String echoDecayKey = "echoDecay";
    private static String echoDryKey = "echoDry";
    private static String echoOnKey = "EchoON";
    private static String echoWetKey = "echoWet";
    private static String eqHighKey = "eqHigh";
    private static String eqLowKey = "eqLow";
    private static String eqMidKey = "eqMid";
    private static String reverOnKey = "ReverON";
    private static String reverbDampKey = "reverbDamp";
    private static String reverbMixKey = "reverbMix";
    private static String reverbRoomSizeKey = "reverbRoomSize";
    private static String reverbWidthKey = "reverbWidth";
    private final float[] EQ3_PRST_1;
    private final float[] EQ3_PRST_2;
    private final float[] EQ3_PRST_3;
    float[][] PRSTS_1;
    float[][] PRSTS_2;
    float[][] PRSTS_3;
    float[][][] PRSTS_ALL;
    float[][] PRSTS_DEF;
    private final float[] REVERB_PRST_1;
    private final float[] REVERB_PRST_2;
    private final float[] REVERB_PRST_3;
    private final float[] REVERB_PRST_4;
    private float compAttackSec;
    private float compHpCutOffHz;
    private float compInputGainDb;
    private float compOutputGainDb;
    private float compRatio;
    private float compReleaseSec;
    private float compThreshold;
    private float compWet;
    private float echoBeats;
    private float echoBmp;
    private float echoDecay;
    private float echoDry;
    private float echoWet;
    private float eqHigh;
    private float eqLow;
    private float eqMid;
    private boolean isCompOn;
    private boolean isEQ3On;
    private boolean isEchoOn;
    boolean isFirstStart;
    private boolean isReverOn;
    private boolean isUserChangesPrefs;
    String prishol_Ot;
    private float reverbDamp;
    private float reverbMix;
    private float reverbRoomSize;
    private float reverbWidth;
    SharedPreferences sPref;
    private Spinner spinner;
    CompoundButton.OnCheckedChangeListener switchListener;
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    private float slowdownTempo = 1.0f;

    public static native void pwrCompressor(float f, float f2, float f3, float f4, float f5, float f6, float f7, float f8, boolean z);

    public static native void pwrPlayerEQ(float f, float f2, float f3, boolean z);

    public static native void pwrPlayerEcho(float f, float f2, float f3, float f4, float f5, boolean z);

    private static native void pwrPlayerFlanger(float f, float f2, float f3, boolean z);

    /* JADX INFO: Access modifiers changed from: private */
    public static native void pwrPlayerReverb(float f, float f2, float f3, float f4, boolean z);

    public static native void pwrPlayerSetTempo(float f);

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public void onStartTrackingTouch(SeekBar seekBar) {
    }

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public void onStopTrackingTouch(SeekBar seekBar) {
    }

    public DialogSoundPWRFX() {
        float f = ON;
        this.REVERB_PRST_1 = new float[]{0.07f, 0.78f, 0.12f, 0.85f, f};
        this.REVERB_PRST_2 = new float[]{0.04f, 0.5f, 0.34f, 0.88f, f};
        this.REVERB_PRST_3 = new float[]{0.1f, 0.78f, 0.15f, 0.85f, f};
        this.REVERB_PRST_4 = new float[]{0.12f, 0.7f, 0.1f, 0.8f, f};
        this.EQ3_PRST_1 = new float[]{0.82f, 1.14f, 1.1f, f};
        this.EQ3_PRST_2 = new float[]{0.6f, 1.0f, 1.3f, f};
        this.EQ3_PRST_3 = new float[]{0.6f, 1.2f, 1.1f, f};
        this.PRSTS_DEF = new float[][]{DEF_EQ3, DEF_COMPRES, DEF_REVERB, DEF_ECHO};
        this.PRSTS_1 = new float[][]{this.EQ3_PRST_1, COMPRES_PRST_1, this.REVERB_PRST_1, ECHO_PRST_1};
        this.PRSTS_2 = new float[][]{this.EQ3_PRST_2, COMPRES_PRST_2, this.REVERB_PRST_2, ECHO_PRST_2};
        this.PRSTS_3 = new float[][]{this.EQ3_PRST_3, COMPRES_PRST_3, this.REVERB_PRST_3, ECHO_PRST_3};
        this.PRSTS_ALL = new float[][][]{this.PRSTS_DEF, this.PRSTS_1, this.PRSTS_2, this.PRSTS_3};
        this.isUserChangesPrefs = true;
        this.switchListener = new CompoundButton.OnCheckedChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundPWRFX.2
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                DialogSoundPWRFX.this.setSpinnerUserPref();
                Log.d(DB_GBookmarks.LOG_TAG, "switchListener");
                SharedPreferences.Editor edit = DialogSoundPWRFX.this.sPref.edit();
                switch (compoundButton.getId()) {
                    case R.id.switchComp /* 2131297013 */:
                        edit.putBoolean(DialogSoundPWRFX.compOnKey, z);
                        DialogSoundPWRFX.pwrCompressor(DialogSoundPWRFX.this.sPref.getFloat(DialogSoundPWRFX.compInputGainDbKey, DialogSoundPWRFX.DEF_COMPRES[0]), DialogSoundPWRFX.this.sPref.getFloat(DialogSoundPWRFX.compOutputGainDbKey, DialogSoundPWRFX.DEF_COMPRES[1]), DialogSoundPWRFX.this.sPref.getFloat(DialogSoundPWRFX.compWetKey, DialogSoundPWRFX.DEF_COMPRES[2]), DialogSoundPWRFX.this.sPref.getFloat(DialogSoundPWRFX.compAttackSecKey, DialogSoundPWRFX.DEF_COMPRES[3]), DialogSoundPWRFX.this.sPref.getFloat(DialogSoundPWRFX.compReleaseSecKey, DialogSoundPWRFX.DEF_COMPRES[4]), DialogSoundPWRFX.this.sPref.getFloat(DialogSoundPWRFX.compRatioKey, DialogSoundPWRFX.DEF_COMPRES[5]), DialogSoundPWRFX.this.sPref.getFloat(DialogSoundPWRFX.compThresholdKey, DialogSoundPWRFX.DEF_COMPRES[6]), DialogSoundPWRFX.this.sPref.getFloat(DialogSoundPWRFX.compHpCutOffHzKey, DialogSoundPWRFX.DEF_COMPRES[7]), z);
                        DialogSoundPWRFX.this.isCompOn = z;
                        break;
                    case R.id.switchEQ /* 2131297014 */:
                        edit.putBoolean(DialogSoundPWRFX.EQ3_OnKey, z);
                        DialogSoundPWRFX.pwrPlayerEQ(DialogSoundPWRFX.this.sPref.getFloat(DialogSoundPWRFX.eqLowKey, 1.0f), DialogSoundPWRFX.this.sPref.getFloat(DialogSoundPWRFX.eqMidKey, 1.0f), DialogSoundPWRFX.this.sPref.getFloat(DialogSoundPWRFX.eqHighKey, 1.0f), z);
                        DialogSoundPWRFX.this.isEQ3On = z;
                        break;
                    case R.id.switchEcho /* 2131297015 */:
                        edit.putBoolean(DialogSoundPWRFX.echoOnKey, z);
                        DialogSoundPWRFX.pwrPlayerEcho(DialogSoundPWRFX.this.sPref.getFloat(DialogSoundPWRFX.echoDryKey, DialogSoundPWRFX.DEF_ECHO[0]), DialogSoundPWRFX.this.sPref.getFloat(DialogSoundPWRFX.echoWetKey, DialogSoundPWRFX.DEF_ECHO[1]), DialogSoundPWRFX.this.sPref.getFloat(DialogSoundPWRFX.echoBmpKey, DialogSoundPWRFX.DEF_ECHO[2]), DialogSoundPWRFX.this.sPref.getFloat(DialogSoundPWRFX.echoBeatsKey, DialogSoundPWRFX.DEF_ECHO[3]), DialogSoundPWRFX.this.sPref.getFloat(DialogSoundPWRFX.echoDecayKey, DialogSoundPWRFX.DEF_ECHO[4]), z);
                        DialogSoundPWRFX.this.isEchoOn = z;
                        break;
                    case R.id.switchRever /* 2131297016 */:
                        edit.putBoolean(DialogSoundPWRFX.reverOnKey, z);
                        DialogSoundPWRFX.pwrPlayerReverb(DialogSoundPWRFX.this.sPref.getFloat(DialogSoundPWRFX.reverbMixKey, DialogSoundPWRFX.DEF_REVERB[0]), DialogSoundPWRFX.this.sPref.getFloat(DialogSoundPWRFX.reverbWidthKey, DialogSoundPWRFX.DEF_REVERB[1]), DialogSoundPWRFX.this.sPref.getFloat(DialogSoundPWRFX.reverbDampKey, DialogSoundPWRFX.DEF_REVERB[2]), DialogSoundPWRFX.this.sPref.getFloat(DialogSoundPWRFX.reverbRoomSizeKey, DialogSoundPWRFX.DEF_REVERB[3]), z);
                        DialogSoundPWRFX.this.isReverOn = z;
                        break;
                }
                edit.apply();
            }
        };
    }

    static {
        float f = OFF;
        DEF_ECHO = new float[]{1.0f, 0.18f, 120.0f, 1.6f, 0.6f, f};
        ECHO_PRST_1 = new float[]{1.0f, 0.44f, 125.0f, 0.67f, 0.45f, f};
        ECHO_PRST_2 = new float[]{1.0f, 0.55f, 140.0f, 0.71f, 0.4f, f};
        ECHO_PRST_3 = new float[]{1.0f, 0.6f, 110.0f, 1.0f, 0.3f, f};
        float f2 = ON;
        DEF_REVERB = new float[]{0.04f, 0.8f, 0.3f, 0.73f, f2};
        DEF_EQ3 = new float[]{0.9f, 1.1f, 1.0f, f2};
        DEF_COMPRES = new float[]{0.0f, 0.0f, 1.0f, 0.003f, 0.3f, 3.0f, 0.0f, 0.0f, f2};
        COMPRES_PRST_1 = new float[]{0.0f, 0.0f, 1.0f, 0.003f, 0.3f, 5.0f, -10.0f, 1100.0f, f2};
        COMPRES_PRST_2 = new float[]{2.0f, 0.0f, 1.0f, 0.01f, 0.2f, 5.0f, -7.0f, 1.0f, f2};
        COMPRES_PRST_3 = new float[]{0.0f, 0.0f, 1.0f, 0.01f, 0.2f, 5.0f, -7.0f, 1.0f, f2};
        COMP_RATIO_VALS = new float[]{1.5f, 2.0f, 3.0f, 4.0f, 5.0f, 10.0f};
    }

    private View inflateTabTitle(String str, int i) {
        View inflate = getLayoutInflater().inflate(R.layout.tab_header, (ViewGroup) null);
        ImageView imageView = (ImageView) inflate.findViewById(R.id.tab_icon);
        TextView textView = (TextView) inflate.findViewById(R.id.tab_name);
        imageView.setImageResource(i);
        textView.setText(str);
        return inflate;
    }

    boolean getOnOff(float f) {
        return f == ON;
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onResume() {
        super.onResume();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.dialog_sound_effects_pwr);
        this.isFirstStart = true;
        this.prishol_Ot = getIntent().getStringExtra(StartQuranMode.WHAT_QURAN_KEY);
        if (this.prishol_Ot == null) {
            this.prishol_Ot = PlayQuran_ListMiX.PREF_AUDIO_LISTMiX;
        }
        this.sPref = getSharedPreferences(this.prishol_Ot, 0);
        sPrefLoad();
        TabHost tabHost = (TabHost) findViewById(android.R.id.tabhost);
        tabHost.setup();
        TabHost.TabSpec newTabSpec = tabHost.newTabSpec("tag1");
        newTabSpec.setIndicator("Main");
        newTabSpec.setContent(R.id.tab1);
        tabHost.addTab(newTabSpec);
        if (!PreferenceManager.getDefaultSharedPreferences(this).getBoolean("isFX_MorePref", false)) {
            TabHost.TabSpec newTabSpec2 = tabHost.newTabSpec("tag2");
            newTabSpec2.setIndicator("Comp");
            newTabSpec2.setContent(R.id.tab2);
            tabHost.addTab(newTabSpec2);
            TabHost.TabSpec newTabSpec3 = tabHost.newTabSpec("tag3");
            newTabSpec3.setIndicator("Rever");
            newTabSpec3.setContent(R.id.tab3);
            tabHost.addTab(newTabSpec3);
            TabHost.TabSpec newTabSpec4 = tabHost.newTabSpec("tag4");
            newTabSpec4.setIndicator("Echo");
            newTabSpec4.setContent(R.id.tab4);
            tabHost.addTab(newTabSpec4);
        }
        tabHost.setCurrentTabByTag("tag1");
        this.spinner = (Spinner) findViewById(R.id.spinPwrPresets);
        ArrayAdapter<CharSequence> createFromResource = ArrayAdapter.createFromResource(this, R.array.pwr_fx_presets, android.R.layout.simple_spinner_item);
        createFromResource.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
        this.spinner.setAdapter((SpinnerAdapter) createFromResource);
        this.spinner.setSelection(this.sPref.getInt("spinnerPos", 1), true);
        spinnerListnerON();
        initAllFxUI();
        Log.d(DB_GBookmarks.LOG_TAG, "onCreateView");
    }

    void spinnerListnerON() {
        this.spinner.setOnItemSelectedListener(new AdapterView.OnItemSelectedListener() { // from class: ing.galgaev.quran.dialog.DialogSoundPWRFX.1
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
                int i2 = i;
                Log.d(DB_GBookmarks.LOG_TAG, "spinner setOnItemSelectedListener " + i2);
                DialogSoundPWRFX.this.isUserChangesPrefs = false;
                if (i2 == 0) {
                    return;
                }
                if (i2 == 1) {
                    DialogSoundPWRFX.this.offAllFX();
                } else {
                    i2 -= 2;
                    DialogSoundPWRFX dialogSoundPWRFX = DialogSoundPWRFX.this;
                    float f = dialogSoundPWRFX.PRSTS_ALL[i2][0][0];
                    float f2 = DialogSoundPWRFX.this.PRSTS_ALL[i2][0][1];
                    float f3 = DialogSoundPWRFX.this.PRSTS_ALL[i2][0][2];
                    DialogSoundPWRFX dialogSoundPWRFX2 = DialogSoundPWRFX.this;
                    dialogSoundPWRFX.setEQ3(f, f2, f3, dialogSoundPWRFX2.getOnOff(dialogSoundPWRFX2.PRSTS_ALL[i2][0][3]));
                    DialogSoundPWRFX dialogSoundPWRFX3 = DialogSoundPWRFX.this;
                    float f4 = dialogSoundPWRFX3.PRSTS_ALL[i2][1][0];
                    float f5 = DialogSoundPWRFX.this.PRSTS_ALL[i2][1][1];
                    float f6 = DialogSoundPWRFX.this.PRSTS_ALL[i2][1][2];
                    float f7 = DialogSoundPWRFX.this.PRSTS_ALL[i2][1][3];
                    float f8 = DialogSoundPWRFX.this.PRSTS_ALL[i2][1][4];
                    float f9 = DialogSoundPWRFX.this.PRSTS_ALL[i2][1][5];
                    float f10 = DialogSoundPWRFX.this.PRSTS_ALL[i2][1][6];
                    float f11 = DialogSoundPWRFX.this.PRSTS_ALL[i2][1][7];
                    DialogSoundPWRFX dialogSoundPWRFX4 = DialogSoundPWRFX.this;
                    dialogSoundPWRFX3.setCompressor(f4, f5, f6, f7, f8, f9, f10, f11, dialogSoundPWRFX4.getOnOff(dialogSoundPWRFX4.PRSTS_ALL[i2][1][8]));
                    DialogSoundPWRFX dialogSoundPWRFX5 = DialogSoundPWRFX.this;
                    float f12 = dialogSoundPWRFX5.PRSTS_ALL[i2][2][0];
                    float f13 = DialogSoundPWRFX.this.PRSTS_ALL[i2][2][1];
                    float f14 = DialogSoundPWRFX.this.PRSTS_ALL[i2][2][2];
                    float f15 = DialogSoundPWRFX.this.PRSTS_ALL[i2][2][3];
                    DialogSoundPWRFX dialogSoundPWRFX6 = DialogSoundPWRFX.this;
                    dialogSoundPWRFX5.setRever(f12, f13, f14, f15, dialogSoundPWRFX6.getOnOff(dialogSoundPWRFX6.PRSTS_ALL[i2][2][4]));
                    DialogSoundPWRFX dialogSoundPWRFX7 = DialogSoundPWRFX.this;
                    float f16 = dialogSoundPWRFX7.PRSTS_ALL[i2][3][0];
                    float f17 = DialogSoundPWRFX.this.PRSTS_ALL[i2][3][1];
                    float f18 = DialogSoundPWRFX.this.PRSTS_ALL[i2][3][2];
                    float f19 = DialogSoundPWRFX.this.PRSTS_ALL[i2][3][3];
                    float f20 = DialogSoundPWRFX.this.PRSTS_ALL[i2][3][4];
                    DialogSoundPWRFX dialogSoundPWRFX8 = DialogSoundPWRFX.this;
                    dialogSoundPWRFX7.setEcho(f16, f17, f18, f19, f20, dialogSoundPWRFX8.getOnOff(dialogSoundPWRFX8.PRSTS_ALL[i2][3][5]));
                }
                DialogSoundPWRFX.this.sPref.edit().putInt("spinnerPos", i2 + 2).apply();
                DialogSoundPWRFX.this.isUserChangesPrefs = true;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setSpinnerUserPref() {
        if (this.isUserChangesPrefs) {
            this.spinner.setSelection(0);
        }
        this.sPref.edit().putInt("spinnerPos", 0).apply();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onStart() {
        super.onStart();
        Log.d(DB_GBookmarks.LOG_TAG, "DialogSoundPWRFX onStart()");
    }

    private void initAllFxUI() {
        iniChildsTab_One();
        iniChildsTab_Two();
        iniChildsTab_Three();
        iniChildsTab_Four();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void offAllFX() {
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putBoolean(reverOnKey, false);
        edit.putBoolean(EQ3_OnKey, false);
        edit.putBoolean(echoOnKey, false);
        edit.putBoolean(compOnKey, false);
        edit.apply();
        getPWR_Pref(this.sPref);
        this.isEchoOn = false;
        this.isReverOn = false;
        this.isCompOn = false;
        this.isEQ3On = false;
        initAllFxUI();
    }

    private void iniChildsTab_One() {
        SeekBar seekBar = (SeekBar) findViewById(R.id.slowdownTempo);
        seekBar.setProgress((int) (100.0f - (this.slowdownTempo * 100.0f)));
        seekBar.setOnSeekBarChangeListener(this);
        Switch r0 = (Switch) findViewById(R.id.switchEQ);
        r0.setChecked(this.isEQ3On);
        r0.setOnCheckedChangeListener(this.switchListener);
        SeekBar seekBar2 = (SeekBar) findViewById(R.id.sbEQlow);
        seekBar2.setProgress((int) (this.eqLow * 100.0f));
        seekBar2.setOnSeekBarChangeListener(this);
        SeekBar seekBar3 = (SeekBar) findViewById(R.id.sbEQmid);
        seekBar3.setProgress((int) (this.eqMid * 100.0f));
        seekBar3.setOnSeekBarChangeListener(this);
        SeekBar seekBar4 = (SeekBar) findViewById(R.id.sbEQhigh);
        seekBar4.setProgress((int) (this.eqHigh * 100.0f));
        seekBar4.setOnSeekBarChangeListener(this);
    }

    private void iniChildsTab_Two() {
        Switch r0 = (Switch) findViewById(R.id.switchComp);
        r0.setChecked(this.isCompOn);
        r0.setOnCheckedChangeListener(this.switchListener);
        SeekBar seekBar = (SeekBar) findViewById(R.id.sbCompInputGainDb);
        seekBar.setProgress((int) (this.compInputGainDb + 24.0f));
        seekBar.setOnSeekBarChangeListener(this);
        SeekBar seekBar2 = (SeekBar) findViewById(R.id.sbCompOutputGainDb);
        seekBar2.setProgress((int) (this.compOutputGainDb + 24.0f));
        seekBar2.setOnSeekBarChangeListener(this);
        SeekBar seekBar3 = (SeekBar) findViewById(R.id.sbCompWet);
        seekBar3.setProgress((int) (this.compWet * 100.0f));
        seekBar3.setOnSeekBarChangeListener(this);
        SeekBar seekBar4 = (SeekBar) findViewById(R.id.sbCompAttackSec);
        seekBar4.setProgress(((int) (this.compAttackSec / 1.0E-4f)) - 1);
        seekBar4.setOnSeekBarChangeListener(this);
        SeekBar seekBar5 = (SeekBar) findViewById(R.id.sbCompReleaseSec);
        seekBar5.setProgress(((int) (this.compReleaseSec * 100.0f)) - 1);
        seekBar5.setOnSeekBarChangeListener(this);
        SeekBar seekBar6 = (SeekBar) findViewById(R.id.sbCompRatio);
        seekBar6.setProgress((int) this.compRatio);
        seekBar6.setOnSeekBarChangeListener(this);
        SeekBar seekBar7 = (SeekBar) findViewById(R.id.sbCompThresholdDb);
        seekBar7.setProgress((int) (this.compThreshold * (-1.0f)));
        seekBar7.setOnSeekBarChangeListener(this);
        SeekBar seekBar8 = (SeekBar) findViewById(R.id.sbCompHpCutOffHz);
        seekBar8.setProgress((int) this.compHpCutOffHz);
        seekBar8.setOnSeekBarChangeListener(this);
    }

    private void iniChildsTab_Three() {
        Switch r0 = (Switch) findViewById(R.id.switchRever);
        r0.setChecked(this.isReverOn);
        r0.setOnCheckedChangeListener(this.switchListener);
        SeekBar seekBar = (SeekBar) findViewById(R.id.reverbMix);
        seekBar.setProgress((int) (this.reverbMix * 100.0f));
        seekBar.setOnSeekBarChangeListener(this);
        SeekBar seekBar2 = (SeekBar) findViewById(R.id.reverbWidth);
        seekBar2.setProgress((int) (this.reverbWidth * 100.0f));
        seekBar2.setOnSeekBarChangeListener(this);
        SeekBar seekBar3 = (SeekBar) findViewById(R.id.reverbDamp);
        seekBar3.setProgress((int) (this.reverbDamp * 100.0f));
        seekBar3.setOnSeekBarChangeListener(this);
        SeekBar seekBar4 = (SeekBar) findViewById(R.id.reverbRoomSize);
        seekBar4.setProgress((int) (this.reverbRoomSize * 100.0f));
        seekBar4.setOnSeekBarChangeListener(this);
    }

    private void iniChildsTab_Four() {
        Switch r0 = (Switch) findViewById(R.id.switchEcho);
        r0.setChecked(this.isEchoOn);
        r0.setOnCheckedChangeListener(this.switchListener);
        SeekBar seekBar = (SeekBar) findViewById(R.id.sbEchoDry);
        seekBar.setProgress((int) (this.echoDry * 100.0f));
        seekBar.setOnSeekBarChangeListener(this);
        SeekBar seekBar2 = (SeekBar) findViewById(R.id.sbEchoWet);
        seekBar2.setProgress((int) (this.echoWet * 100.0f));
        seekBar2.setOnSeekBarChangeListener(this);
        SeekBar seekBar3 = (SeekBar) findViewById(R.id.sbEchoBpm);
        seekBar3.setProgress((int) (this.echoBmp - 60.0f));
        seekBar3.setOnSeekBarChangeListener(this);
        SeekBar seekBar4 = (SeekBar) findViewById(R.id.sbEchoBeats);
        seekBar4.setProgress((int) (this.echoBeats * 100.0f));
        seekBar4.setOnSeekBarChangeListener(this);
        SeekBar seekBar5 = (SeekBar) findViewById(R.id.sbEchoDecay);
        seekBar5.setProgress((int) (this.echoDecay * 100.0f));
        seekBar5.setOnSeekBarChangeListener(this);
    }

    void sPrefLoad() {
        this.slowdownTempo = this.sPref.getFloat(KEY_TEMPO, 1.0f);
        this.isReverOn = this.sPref.getBoolean(reverOnKey, false);
        this.reverbMix = this.sPref.getFloat(reverbMixKey, DEF_REVERB[0]);
        this.reverbWidth = this.sPref.getFloat(reverbWidthKey, DEF_REVERB[1]);
        this.reverbDamp = this.sPref.getFloat(reverbDampKey, DEF_REVERB[2]);
        this.reverbRoomSize = this.sPref.getFloat(reverbRoomSizeKey, DEF_REVERB[3]);
        this.isEchoOn = this.sPref.getBoolean(echoOnKey, false);
        this.echoDry = this.sPref.getFloat(echoDryKey, DEF_ECHO[0]);
        this.echoWet = this.sPref.getFloat(echoWetKey, DEF_ECHO[1]);
        this.echoBmp = this.sPref.getFloat(echoBmpKey, DEF_ECHO[2]);
        this.echoBeats = this.sPref.getFloat(echoBeatsKey, DEF_ECHO[3]);
        this.echoDecay = this.sPref.getFloat(echoDecayKey, DEF_ECHO[4]);
        this.isEQ3On = this.sPref.getBoolean(EQ3_OnKey, false);
        this.eqLow = this.sPref.getFloat(eqLowKey, 1.0f);
        this.eqMid = this.sPref.getFloat(eqMidKey, 1.0f);
        this.eqHigh = this.sPref.getFloat(eqHighKey, 1.0f);
        this.isCompOn = this.sPref.getBoolean(compOnKey, false);
        this.compInputGainDb = this.sPref.getFloat(compInputGainDbKey, DEF_COMPRES[0]);
        this.compOutputGainDb = this.sPref.getFloat(compOutputGainDbKey, DEF_COMPRES[1]);
        this.compWet = this.sPref.getFloat(compWetKey, DEF_COMPRES[2]);
        this.compAttackSec = this.sPref.getFloat(compAttackSecKey, DEF_COMPRES[3]);
        this.compReleaseSec = this.sPref.getFloat(compReleaseSecKey, DEF_COMPRES[4]);
        this.compRatio = this.sPref.getFloat(compRatioKey, DEF_COMPRES[5]);
        this.compThreshold = this.sPref.getFloat(compThresholdKey, DEF_COMPRES[6]);
        this.compHpCutOffHz = this.sPref.getFloat(compHpCutOffHzKey, DEF_COMPRES[7]);
    }

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
        int id = seekBar.getId();
        if (id != R.id.slowdownTempo) {
            setSpinnerUserPref();
        }
        Log.d(DB_GBookmarks.LOG_TAG, "onProgressChanged");
        SharedPreferences.Editor edit = this.sPref.edit();
        if (id == R.id.slowdownTempo) {
            float f = 1.0f - (i * 0.01f);
            edit.putFloat(KEY_TEMPO, f);
            pwrPlayerSetTempo(f);
        } else {
            switch (id) {
                case R.id.reverbDamp /* 2131296856 */:
                    float f2 = i * 0.01f;
                    edit.putFloat(reverbDampKey, f2);
                    pwrPlayerReverb(this.sPref.getFloat(reverbMixKey, DEF_REVERB[0]), this.sPref.getFloat(reverbWidthKey, DEF_REVERB[1]), f2, this.sPref.getFloat(reverbRoomSizeKey, DEF_REVERB[3]), this.isReverOn);
                    break;
                case R.id.reverbMix /* 2131296857 */:
                    float f3 = i * 0.01f;
                    edit.putFloat(reverbMixKey, f3);
                    pwrPlayerReverb(f3, this.sPref.getFloat(reverbWidthKey, DEF_REVERB[1]), this.sPref.getFloat(reverbDampKey, DEF_REVERB[2]), this.sPref.getFloat(reverbRoomSizeKey, DEF_REVERB[3]), this.isReverOn);
                    break;
                case R.id.reverbRoomSize /* 2131296858 */:
                    float f4 = i * 0.01f;
                    edit.putFloat(reverbRoomSizeKey, f4);
                    pwrPlayerReverb(this.sPref.getFloat(reverbMixKey, DEF_REVERB[0]), this.sPref.getFloat(reverbWidthKey, DEF_REVERB[1]), this.sPref.getFloat(reverbDampKey, DEF_REVERB[2]), f4, this.isReverOn);
                    break;
                case R.id.reverbWidth /* 2131296859 */:
                    float f5 = i * 0.01f;
                    edit.putFloat(reverbWidthKey, f5);
                    pwrPlayerReverb(this.sPref.getFloat(reverbMixKey, DEF_REVERB[0]), f5, this.sPref.getFloat(reverbDampKey, DEF_REVERB[2]), this.sPref.getFloat(reverbRoomSizeKey, DEF_REVERB[3]), this.isReverOn);
                    break;
                default:
                    switch (id) {
                        case R.id.sbCompAttackSec /* 2131296887 */:
                            float f6 = (i + 1) * 1.0E-4f;
                            edit.putFloat(compAttackSecKey, f6);
                            pwrCompressor(this.sPref.getFloat(compInputGainDbKey, DEF_COMPRES[0]), this.sPref.getFloat(compOutputGainDbKey, DEF_COMPRES[1]), this.sPref.getFloat(compWetKey, DEF_COMPRES[2]), f6, this.sPref.getFloat(compReleaseSecKey, DEF_COMPRES[4]), this.sPref.getFloat(compRatioKey, DEF_COMPRES[5]), this.sPref.getFloat(compThresholdKey, DEF_COMPRES[6]), this.sPref.getFloat(compHpCutOffHzKey, DEF_COMPRES[7]), this.isCompOn);
                            break;
                        case R.id.sbCompHpCutOffHz /* 2131296888 */:
                            float f7 = i + 1.0f;
                            edit.putFloat(compHpCutOffHzKey, f7);
                            pwrCompressor(this.sPref.getFloat(compInputGainDbKey, DEF_COMPRES[0]), this.sPref.getFloat(compOutputGainDbKey, DEF_COMPRES[1]), this.sPref.getFloat(compWetKey, DEF_COMPRES[2]), this.sPref.getFloat(compAttackSecKey, DEF_COMPRES[3]), this.sPref.getFloat(compReleaseSecKey, DEF_COMPRES[4]), this.sPref.getFloat(compRatioKey, DEF_COMPRES[5]), this.sPref.getFloat(compThresholdKey, DEF_COMPRES[6]), f7, this.isCompOn);
                            break;
                        case R.id.sbCompInputGainDb /* 2131296889 */:
                            float f8 = i - 24;
                            edit.putFloat(compInputGainDbKey, f8);
                            pwrCompressor(f8, this.sPref.getFloat(compOutputGainDbKey, DEF_COMPRES[1]), this.sPref.getFloat(compWetKey, DEF_COMPRES[2]), this.sPref.getFloat(compAttackSecKey, DEF_COMPRES[3]), this.sPref.getFloat(compReleaseSecKey, DEF_COMPRES[4]), this.sPref.getFloat(compRatioKey, DEF_COMPRES[5]), this.sPref.getFloat(compThresholdKey, DEF_COMPRES[6]), this.sPref.getFloat(compHpCutOffHzKey, DEF_COMPRES[7]), this.isCompOn);
                            break;
                        case R.id.sbCompOutputGainDb /* 2131296890 */:
                            float f9 = i - 24;
                            edit.putFloat(compOutputGainDbKey, f9);
                            pwrCompressor(this.sPref.getFloat(compInputGainDbKey, DEF_COMPRES[0]), f9, this.sPref.getFloat(compWetKey, DEF_COMPRES[2]), this.sPref.getFloat(compAttackSecKey, DEF_COMPRES[3]), this.sPref.getFloat(compReleaseSecKey, DEF_COMPRES[4]), this.sPref.getFloat(compRatioKey, DEF_COMPRES[5]), this.sPref.getFloat(compThresholdKey, DEF_COMPRES[6]), this.sPref.getFloat(compHpCutOffHzKey, DEF_COMPRES[7]), this.isCompOn);
                            break;
                        case R.id.sbCompRatio /* 2131296891 */:
                            int i2 = i + 1;
                            float f10 = i2;
                            if (i2 < 2) {
                                f10 = 1.5f;
                            } else if (i2 > 5) {
                                f10 = 10.0f;
                            }
                            edit.putFloat(compRatioKey, f10);
                            pwrCompressor(this.sPref.getFloat(compInputGainDbKey, DEF_COMPRES[0]), this.sPref.getFloat(compOutputGainDbKey, DEF_COMPRES[1]), this.sPref.getFloat(compWetKey, DEF_COMPRES[2]), this.sPref.getFloat(compAttackSecKey, DEF_COMPRES[3]), this.sPref.getFloat(compReleaseSecKey, DEF_COMPRES[4]), f10, this.sPref.getFloat(compThresholdKey, DEF_COMPRES[6]), this.sPref.getFloat(compHpCutOffHzKey, DEF_COMPRES[7]), this.isCompOn);
                            break;
                        case R.id.sbCompReleaseSec /* 2131296892 */:
                            float f11 = (i + 1) * 0.01f;
                            edit.putFloat(compReleaseSecKey, f11);
                            pwrCompressor(this.sPref.getFloat(compInputGainDbKey, DEF_COMPRES[0]), this.sPref.getFloat(compOutputGainDbKey, DEF_COMPRES[1]), this.sPref.getFloat(compWetKey, DEF_COMPRES[2]), this.sPref.getFloat(compAttackSecKey, DEF_COMPRES[3]), f11, this.sPref.getFloat(compRatioKey, DEF_COMPRES[5]), this.sPref.getFloat(compThresholdKey, DEF_COMPRES[6]), this.sPref.getFloat(compHpCutOffHzKey, DEF_COMPRES[7]), this.isCompOn);
                            break;
                        case R.id.sbCompThresholdDb /* 2131296893 */:
                            float f12 = i * (-1.0f);
                            edit.putFloat(compThresholdKey, f12);
                            pwrCompressor(this.sPref.getFloat(compInputGainDbKey, DEF_COMPRES[0]), this.sPref.getFloat(compOutputGainDbKey, DEF_COMPRES[1]), this.sPref.getFloat(compWetKey, DEF_COMPRES[2]), this.sPref.getFloat(compAttackSecKey, DEF_COMPRES[3]), this.sPref.getFloat(compReleaseSecKey, DEF_COMPRES[4]), this.sPref.getFloat(compRatioKey, DEF_COMPRES[5]), f12, this.sPref.getFloat(compHpCutOffHzKey, DEF_COMPRES[7]), this.isCompOn);
                            break;
                        case R.id.sbCompWet /* 2131296894 */:
                            float f13 = i * 0.01f;
                            edit.putFloat(compWetKey, f13);
                            pwrCompressor(this.sPref.getFloat(compInputGainDbKey, DEF_COMPRES[0]), this.sPref.getFloat(compOutputGainDbKey, DEF_COMPRES[1]), f13, this.sPref.getFloat(compAttackSecKey, DEF_COMPRES[3]), this.sPref.getFloat(compReleaseSecKey, DEF_COMPRES[4]), this.sPref.getFloat(compRatioKey, DEF_COMPRES[5]), this.sPref.getFloat(compThresholdKey, DEF_COMPRES[6]), this.sPref.getFloat(compHpCutOffHzKey, DEF_COMPRES[7]), this.isCompOn);
                            break;
                        default:
                            switch (id) {
                                case R.id.sbEQhigh /* 2131296898 */:
                                    float f14 = i * 0.01f;
                                    edit.putFloat(eqHighKey, f14);
                                    pwrPlayerEQ(this.sPref.getFloat(eqLowKey, 1.0f), this.sPref.getFloat(eqMidKey, 1.0f), f14, this.isEQ3On);
                                    break;
                                case R.id.sbEQlow /* 2131296899 */:
                                    float f15 = i * 0.01f;
                                    edit.putFloat(eqLowKey, f15);
                                    pwrPlayerEQ(f15, this.sPref.getFloat(eqMidKey, 1.0f), this.sPref.getFloat(eqHighKey, 1.0f), this.isEQ3On);
                                    break;
                                case R.id.sbEQmid /* 2131296900 */:
                                    float f16 = i * 0.01f;
                                    edit.putFloat(eqMidKey, f16);
                                    pwrPlayerEQ(this.sPref.getFloat(eqLowKey, 1.0f), f16, this.sPref.getFloat(eqHighKey, 1.0f), this.isEQ3On);
                                    break;
                                case R.id.sbEchoBeats /* 2131296901 */:
                                    float f17 = i * 0.01f;
                                    if (f17 < 0.125f) {
                                        f17 = 0.125f;
                                    }
                                    edit.putFloat(echoBeatsKey, f17);
                                    pwrPlayerEcho(this.sPref.getFloat(echoDryKey, DEF_ECHO[0]), this.sPref.getFloat(echoWetKey, DEF_ECHO[1]), this.sPref.getFloat(echoBmpKey, DEF_ECHO[2]), f17, this.sPref.getFloat(echoDecayKey, DEF_ECHO[4]), this.isEchoOn);
                                    break;
                                case R.id.sbEchoBpm /* 2131296902 */:
                                    float f18 = i + 60.0f;
                                    edit.putFloat(echoBmpKey, f18);
                                    pwrPlayerEcho(this.sPref.getFloat(echoDryKey, DEF_ECHO[0]), this.sPref.getFloat(echoWetKey, DEF_ECHO[1]), f18, this.sPref.getFloat(echoBeatsKey, DEF_ECHO[3]), this.sPref.getFloat(echoDecayKey, DEF_ECHO[4]), this.isEchoOn);
                                    break;
                                case R.id.sbEchoDecay /* 2131296903 */:
                                    float f19 = i * 0.01f;
                                    edit.putFloat(echoDecayKey, f19);
                                    pwrPlayerEcho(this.sPref.getFloat(echoDryKey, DEF_ECHO[0]), this.sPref.getFloat(echoWetKey, DEF_ECHO[1]), this.sPref.getFloat(echoBmpKey, DEF_ECHO[2]), this.sPref.getFloat(echoBeatsKey, DEF_ECHO[3]), f19, this.isEchoOn);
                                    break;
                                case R.id.sbEchoDry /* 2131296904 */:
                                    float f20 = i * 0.01f;
                                    edit.putFloat(echoDryKey, f20);
                                    pwrPlayerEcho(f20, this.sPref.getFloat(echoWetKey, DEF_ECHO[1]), this.sPref.getFloat(echoBmpKey, DEF_ECHO[2]), this.sPref.getFloat(echoBeatsKey, DEF_ECHO[3]), this.sPref.getFloat(echoDecayKey, DEF_ECHO[4]), this.isEchoOn);
                                    break;
                                case R.id.sbEchoWet /* 2131296905 */:
                                    float f21 = i * 0.01f;
                                    edit.putFloat(echoWetKey, f21);
                                    pwrPlayerEcho(this.sPref.getFloat(echoDryKey, DEF_ECHO[0]), f21, this.sPref.getFloat(echoBmpKey, DEF_ECHO[2]), this.sPref.getFloat(echoBeatsKey, DEF_ECHO[3]), this.sPref.getFloat(echoDecayKey, DEF_ECHO[4]), this.isEchoOn);
                                    break;
                            }
                    }
            }
        }
        edit.apply();
    }

    void setEQ3(float f, float f2, float f3, boolean z) {
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putFloat(eqLowKey, f);
        edit.putFloat(eqMidKey, f2);
        edit.putFloat(eqHighKey, f3);
        edit.putBoolean(EQ3_OnKey, z);
        edit.apply();
        pwrPlayerEQ(f, f2, f3, z);
        this.isEQ3On = z;
        this.eqLow = f;
        this.eqMid = f2;
        this.eqHigh = f3;
        iniChildsTab_One();
    }

    void setCompressor(float f, float f2, float f3, float f4, float f5, float f6, float f7, float f8, boolean z) {
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putFloat(compInputGainDbKey, f);
        edit.putFloat(compOutputGainDbKey, f2);
        edit.putFloat(compWetKey, f3);
        edit.putFloat(compAttackSecKey, f4);
        edit.putFloat(compReleaseSecKey, f5);
        edit.putFloat(compRatioKey, f6);
        edit.putFloat(compThresholdKey, f7);
        edit.putFloat(compHpCutOffHzKey, f8);
        edit.putBoolean(compOnKey, z);
        edit.apply();
        pwrCompressor(f, f2, f3, f4, f5, f6, f7, f8, z);
        this.isCompOn = z;
        this.compInputGainDb = f;
        this.compOutputGainDb = f2;
        this.compWet = f3;
        this.compAttackSec = f4;
        this.compReleaseSec = f5;
        this.compRatio = f6;
        this.compThreshold = f7;
        this.compHpCutOffHz = f8;
        iniChildsTab_Two();
    }

    void setRever(float f, float f2, float f3, float f4, boolean z) {
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putFloat(reverbMixKey, f);
        edit.putFloat(reverbWidthKey, f2);
        edit.putFloat(reverbDampKey, f3);
        edit.putFloat(reverbRoomSizeKey, f4);
        edit.putBoolean(reverOnKey, z);
        edit.apply();
        pwrPlayerReverb(f, f2, f3, f4, z);
        this.isReverOn = z;
        this.reverbMix = f;
        this.reverbWidth = f2;
        this.reverbDamp = f3;
        this.reverbRoomSize = f4;
        iniChildsTab_Three();
    }

    void setEcho(float f, float f2, float f3, float f4, float f5, boolean z) {
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putFloat(echoDryKey, f);
        edit.putFloat(echoWetKey, f2);
        edit.putFloat(echoBmpKey, f3);
        edit.putFloat(echoBeatsKey, f4);
        edit.putFloat(echoDecayKey, f5);
        edit.putBoolean(echoOnKey, z);
        edit.apply();
        pwrPlayerEcho(f, f2, f3, f4, f5, z);
        this.isEchoOn = z;
        this.echoDry = f;
        this.echoWet = f2;
        this.echoBmp = f3;
        this.echoBeats = f4;
        this.echoDecay = f5;
        iniChildsTab_Four();
    }

    public static void getPWR_Pref(SharedPreferences sharedPreferences) {
        pwrPlayerReverb(sharedPreferences.getFloat(reverbMixKey, DEF_REVERB[0]), sharedPreferences.getFloat(reverbWidthKey, DEF_REVERB[1]), sharedPreferences.getFloat(reverbDampKey, DEF_REVERB[2]), sharedPreferences.getFloat(reverbRoomSizeKey, DEF_REVERB[3]), sharedPreferences.getBoolean(reverOnKey, false));
        pwrPlayerEQ(sharedPreferences.getFloat(eqLowKey, 1.0f), sharedPreferences.getFloat(eqMidKey, 1.0f), sharedPreferences.getFloat(eqHighKey, 1.0f), sharedPreferences.getBoolean(EQ3_OnKey, false));
        pwrCompressor(sharedPreferences.getFloat(compInputGainDbKey, DEF_COMPRES[0]), sharedPreferences.getFloat(compOutputGainDbKey, DEF_COMPRES[1]), sharedPreferences.getFloat(compWetKey, DEF_COMPRES[2]), sharedPreferences.getFloat(compAttackSecKey, DEF_COMPRES[3]), sharedPreferences.getFloat(compReleaseSecKey, DEF_COMPRES[4]), sharedPreferences.getFloat(compRatioKey, DEF_COMPRES[5]), sharedPreferences.getFloat(compThresholdKey, DEF_COMPRES[6]), sharedPreferences.getFloat(compHpCutOffHzKey, DEF_COMPRES[7]), sharedPreferences.getBoolean(compOnKey, false));
        pwrPlayerEcho(sharedPreferences.getFloat(echoDryKey, DEF_ECHO[0]), sharedPreferences.getFloat(echoWetKey, DEF_ECHO[1]), sharedPreferences.getFloat(echoBmpKey, DEF_ECHO[2]), sharedPreferences.getFloat(echoBeatsKey, DEF_ECHO[3]), sharedPreferences.getFloat(echoDecayKey, DEF_ECHO[4]), sharedPreferences.getBoolean(echoOnKey, false));
    }
}
