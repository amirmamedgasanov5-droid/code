package ing.galgaev.quran.dialog;

import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.media.audiofx.Equalizer;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatDialogFragment;
import com.google.android.gms.auth.api.credentials.CredentialsApi;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.PlayQuran_ListMiX;
import ing.galgaev.quran.common.StartQuranMode;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class DialogSoundFX extends AppCompatDialogFragment implements View.OnClickListener {
    public static final String EQUALIZER_BAND = "_band_freq_";
    public static final String FX_AUX_FX_LEVEL = "fx_value_FX_Level";
    public static final String FX_DECAY = "fx_value_decay_time";
    public static final String FX_DELAY_REFLECT = "fx_value_delay_reflections";
    public static final String FX_DELAY_REVERB = "fx_value_delay_reverbation";
    public static final String FX_DENSITY = "fx_value_density";
    public static final String FX_DIFFUSION = "fx_value_diffusion";
    public static final String FX_EQUALIZER_BANDS_COUNT = "Equalizer_Bands_Count";
    public static final String FX_EQUALIZER_ON_OFF_CommPref = "Equalizer_OnOff";
    public static final String FX_EQUALIZER_ON_OFF_QURAN = "Equalizer_OnOff_Quran";
    public static final String FX_EQUALIZER_ON_OFF_TAFSIR = "Equalizer_OnOff_Tafsir";
    public static final String FX_EQUALIZER_ON_OFF_TRANSLATE = "Equalizer_OnOff_Translate";
    public static final String FX_HI_FILTR = "fx_value_hi_filtr";
    public static final String FX_LVL_REFLECT = "fx_value_level_reflections";
    public static final String FX_LVL_REVERB = "fx_value_level_reverbation";
    public static final String FX_QURAN = "Quran";
    public static final String FX_QURAN_REVERB_ON_OFF_ALL = "reverb_OnOff_Quran";
    public static final String FX_QURAN_REVERB_ON_OFF_END = "reverb_inEND_OnOff_Quran";
    public static final String FX_REVERB_BIND_SESSION = "reverb_Bind_Session";
    public static final String FX_ROOM = "fx_value_room";
    public static final String FX_TAFSIR = "Tafsir";
    public static final String FX_TRANSLATE = "Translate";
    public static final String FX_VIRTUALIZER_ON_OFF_CommPref = "Virtualizer_OnOff";
    public static final String FX_VIRTUALIZER_ON_OFF_QUARN = "Virtualizer_OnOff_Quran";
    public static final String FX_VIRTUALIZER_ON_OFF_TAFSIR = "Virtualizer_OnOff_Tafsir";
    public static final String FX_VIRTUALIZER_ON_OFF_TRANSLATE = "Virtualizer_OnOff_Translate";
    public static final String FX_VIRTUALIZER_STRENGTH_CommPref = "Virtualizer_Strength";
    public static final String FX_VIRTUALIZER_STRENGTH_QURAN = "Virtualizer_Strength_Quran";
    public static final String FX_VIRTUALIZER_STRENGTH_TAFSIR = "Virtualizer_Strength_Tafsir";
    public static final String FX_VIRTUALIZER_STRENGTH_TRANSLATE = "Virtualizer_Strength_Translate";
    short bands;
    CheckBox cbBindSessionId;
    CheckBox cbEqualizerCommon;
    CheckBox cbRvrbAll;
    CheckBox cbRvrbEnd;
    CheckBox cbVirtuCommon;
    int decay_time;
    int delay_reflections;
    int delay_reverbation;
    int density;
    int diffusion;
    float fx_Aux_Level;
    int hi_filtr;
    boolean isEqualazing;
    boolean isReverbBindSession;
    boolean isReverbQuranAll;
    boolean isReverbQuranEnd;
    boolean isVirtualization;
    int level_reflections;
    int level_reverbation;
    private LinearLayout linLayReverQuran;
    private LinearLayout linlayEqualizer;
    Equalizer mEqualizer;
    short minEQLevel;
    int newValue;
    String prishol_Ot;
    RadioButton radioArabic;
    RadioButton radioPerevod;
    RadioButton radioTrans;
    int room;
    SharedPreferences sPref;
    SeekBar sb14000Hz;
    SeekBar sb230Hz;
    SeekBar sb3600Hz;
    SeekBar sb60Hz;
    SeekBar sb910Hz;
    SeekBar sbDecayTime;
    SeekBar sbDensity;
    SeekBar sbDiffusion;
    SeekBar sbFX_AUX_Volume;
    SeekBar sbHiFiltr;
    SeekBar sbReflectionsDelay;
    SeekBar sbReflectionsLevel;
    SeekBar sbReverDelay;
    SeekBar sbReverLevel;
    SeekBar sbRoom;
    SeekBar sbVirtuStrength;
    int virtu_strength;
    public static final int[] VRTL_DEF_VALUES = {520};
    public static final int[] RVB_DEF_VALUES = {1, 16134, 20000, 1000, -3500, 700, 1000, 300, CredentialsApi.CREDENTIAL_PICKER_REQUEST_CODE, 100};
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    String fx_virtualizer_on_off_univers = FX_VIRTUALIZER_ON_OFF_QUARN;
    String fx_virtualizer_strength_univers = FX_VIRTUALIZER_STRENGTH_QURAN;
    String fx_equalizer_on_off_univers = FX_EQUALIZER_ON_OFF_QURAN;
    private String nowVerFX = FX_QURAN;
    ArrayList<SeekBar> seekArray = new ArrayList<>();

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        this.radioArabic.setChecked(true);
        setQuranFXSettings();
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        getDialog().setTitle("FX - Аудио эффекты");
        View inflate = layoutInflater.inflate(R.layout.dialog_sound_effects, viewGroup, false);
        this.prishol_Ot = getArguments().getString(StartQuranMode.WHAT_QURAN_KEY, PlayQuran_ListMiX.PREF_AUDIO_LISTMiX);
        this.sPref = getActivity().getSharedPreferences(this.prishol_Ot, 0);
        if (!this.sPref.getBoolean("isFX_MorePref", false)) {
            ((ScrollView) inflate.findViewById(R.id.morePref)).setVisibility(8);
        }
        this.linlayEqualizer = (LinearLayout) inflate.findViewById(R.id.llEqualizer);
        this.linLayReverQuran = (LinearLayout) inflate.findViewById(R.id.llreverQuran);
        this.isReverbQuranAll = this.sPref.getBoolean(FX_QURAN_REVERB_ON_OFF_ALL, false);
        this.isReverbQuranEnd = this.sPref.getBoolean(FX_QURAN_REVERB_ON_OFF_END, false);
        this.isReverbBindSession = this.sPref.getBoolean(FX_REVERB_BIND_SESSION, false);
        this.isVirtualization = this.sPref.getBoolean(FX_VIRTUALIZER_ON_OFF_QUARN, false);
        this.isEqualazing = this.sPref.getBoolean(FX_EQUALIZER_ON_OFF_QURAN, false);
        this.radioArabic = (RadioButton) inflate.findViewById(R.id.radioArabic);
        this.radioPerevod = (RadioButton) inflate.findViewById(R.id.radioPerevod);
        this.radioTrans = (RadioButton) inflate.findViewById(R.id.radioTrans);
        setupEqualizerFxAndUI();
        this.radioArabic.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.dialog.DialogSoundFX.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                DialogSoundFX.this.setQuranFXSettings();
            }
        });
        this.radioPerevod.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.dialog.DialogSoundFX.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                DialogSoundFX.this.nowVerFX = DialogSoundFX.FX_TRANSLATE;
                DialogSoundFX dialogSoundFX = DialogSoundFX.this;
                dialogSoundFX.fx_virtualizer_on_off_univers = DialogSoundFX.FX_VIRTUALIZER_ON_OFF_TRANSLATE;
                dialogSoundFX.fx_virtualizer_strength_univers = DialogSoundFX.FX_VIRTUALIZER_STRENGTH_TRANSLATE;
                dialogSoundFX.fx_equalizer_on_off_univers = DialogSoundFX.FX_EQUALIZER_ON_OFF_TRANSLATE;
                dialogSoundFX.cbEqualizerCommon.setChecked(DialogSoundFX.this.sPref.getBoolean(DialogSoundFX.FX_EQUALIZER_ON_OFF_TRANSLATE, false));
                DialogSoundFX.this.cbVirtuCommon.setChecked(DialogSoundFX.this.sPref.getBoolean(DialogSoundFX.FX_VIRTUALIZER_ON_OFF_TRANSLATE, false));
                DialogSoundFX.this.sbVirtuStrength.setProgress(DialogSoundFX.this.sPref.getInt(DialogSoundFX.FX_VIRTUALIZER_STRENGTH_TRANSLATE, DialogSoundFX.VRTL_DEF_VALUES[0]));
                DialogSoundFX.this.linLayReverQuran.setVisibility(8);
                for (short s = 0; s < DialogSoundFX.this.bands; s = (short) (s + 1)) {
                    DialogSoundFX.this.seekArray.get(s).setProgress(DialogSoundFX.this.sPref.getInt(((int) s) + DialogSoundFX.EQUALIZER_BAND + DialogSoundFX.FX_TRANSLATE, DialogSoundFX.this.mEqualizer.getBandLevel(s)) - DialogSoundFX.this.minEQLevel);
                }
            }
        });
        this.radioTrans.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.dialog.DialogSoundFX.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                DialogSoundFX.this.nowVerFX = DialogSoundFX.FX_TAFSIR;
                DialogSoundFX dialogSoundFX = DialogSoundFX.this;
                dialogSoundFX.fx_virtualizer_on_off_univers = DialogSoundFX.FX_VIRTUALIZER_ON_OFF_TAFSIR;
                dialogSoundFX.fx_virtualizer_strength_univers = DialogSoundFX.FX_VIRTUALIZER_STRENGTH_TAFSIR;
                dialogSoundFX.fx_equalizer_on_off_univers = DialogSoundFX.FX_EQUALIZER_ON_OFF_TAFSIR;
                dialogSoundFX.cbEqualizerCommon.setChecked(DialogSoundFX.this.sPref.getBoolean(DialogSoundFX.FX_EQUALIZER_ON_OFF_TAFSIR, false));
                DialogSoundFX.this.cbVirtuCommon.setChecked(DialogSoundFX.this.sPref.getBoolean(DialogSoundFX.FX_VIRTUALIZER_ON_OFF_TAFSIR, false));
                DialogSoundFX.this.sbVirtuStrength.setProgress(DialogSoundFX.this.sPref.getInt(DialogSoundFX.FX_VIRTUALIZER_STRENGTH_TAFSIR, DialogSoundFX.VRTL_DEF_VALUES[0]));
                DialogSoundFX.this.linLayReverQuran.setVisibility(8);
                for (short s = 0; s < DialogSoundFX.this.bands; s = (short) (s + 1)) {
                    DialogSoundFX.this.seekArray.get(s).setProgress(DialogSoundFX.this.sPref.getInt(((int) s) + DialogSoundFX.EQUALIZER_BAND + DialogSoundFX.FX_TAFSIR, DialogSoundFX.this.mEqualizer.getBandLevel(s)) - DialogSoundFX.this.minEQLevel);
                }
            }
        });
        this.cbRvrbAll = (CheckBox) inflate.findViewById(R.id.cbReverbationALL);
        this.cbRvrbAll.setChecked(this.isReverbQuranAll);
        this.cbRvrbAll.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundFX.4
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                DialogSoundFX.this.sbRoom.setEnabled(z);
                DialogSoundFX.this.sbFX_AUX_Volume.setEnabled(z);
                SharedPreferences.Editor edit = DialogSoundFX.this.sPref.edit();
                if (z) {
                    edit.putBoolean(DialogSoundFX.FX_QURAN_REVERB_ON_OFF_ALL, true);
                    edit.putBoolean(DialogSoundFX.FX_QURAN_REVERB_ON_OFF_END, false);
                    DialogSoundFX.this.cbRvrbEnd.setChecked(false);
                } else {
                    edit.putBoolean(DialogSoundFX.FX_QURAN_REVERB_ON_OFF_ALL, false);
                }
                edit.apply();
            }
        });
        this.cbRvrbEnd = (CheckBox) inflate.findViewById(R.id.cbReverbationEND);
        this.cbRvrbEnd.setChecked(this.isReverbQuranEnd);
        this.cbRvrbEnd.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundFX.5
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                SharedPreferences.Editor edit = DialogSoundFX.this.sPref.edit();
                if (z) {
                    edit.putBoolean(DialogSoundFX.FX_QURAN_REVERB_ON_OFF_END, true);
                    edit.putBoolean(DialogSoundFX.FX_QURAN_REVERB_ON_OFF_ALL, false);
                    DialogSoundFX.this.cbRvrbAll.setChecked(false);
                } else {
                    edit.putBoolean(DialogSoundFX.FX_QURAN_REVERB_ON_OFF_END, false);
                }
                edit.apply();
            }
        });
        this.cbEqualizerCommon = (CheckBox) inflate.findViewById(R.id.cbEqualizer);
        this.cbEqualizerCommon.setChecked(this.isEqualazing);
        this.cbEqualizerCommon.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundFX.6
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                DialogSoundFX.this.linlayEqualizer.setVisibility(z ? 0 : 8);
                SharedPreferences.Editor edit = DialogSoundFX.this.sPref.edit();
                edit.putBoolean(DialogSoundFX.this.fx_equalizer_on_off_univers, z);
                edit.apply();
            }
        });
        this.cbVirtuCommon = (CheckBox) inflate.findViewById(R.id.cbVirtual);
        this.cbVirtuCommon.setChecked(this.isVirtualization);
        this.cbVirtuCommon.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundFX.7
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                DialogSoundFX.this.sbVirtuStrength.setEnabled(z);
                SharedPreferences.Editor edit = DialogSoundFX.this.sPref.edit();
                edit.putBoolean(DialogSoundFX.this.fx_virtualizer_on_off_univers, z);
                edit.apply();
            }
        });
        this.cbBindSessionId = (CheckBox) inflate.findViewById(R.id.cbMpSessionId);
        this.cbBindSessionId.setChecked(this.isReverbBindSession);
        this.cbBindSessionId.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundFX.8
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                SharedPreferences.Editor edit = DialogSoundFX.this.sPref.edit();
                edit.putBoolean(DialogSoundFX.FX_REVERB_BIND_SESSION, z);
                edit.apply();
            }
        });
        this.sbVirtuStrength = (SeekBar) inflate.findViewById(R.id.sbVirtu);
        this.sbFX_AUX_Volume = (SeekBar) inflate.findViewById(R.id.sbAuxValue);
        this.sbHiFiltr = (SeekBar) inflate.findViewById(R.id.sbHiFiltr);
        this.sbDecayTime = (SeekBar) inflate.findViewById(R.id.sbDecayTime);
        this.sbDensity = (SeekBar) inflate.findViewById(R.id.sbDensity);
        this.sbRoom = (SeekBar) inflate.findViewById(R.id.sbRoom);
        this.sbDiffusion = (SeekBar) inflate.findViewById(R.id.sbDiffusion);
        this.sbReflectionsLevel = (SeekBar) inflate.findViewById(R.id.sbReflectionsLevel);
        this.sbReflectionsDelay = (SeekBar) inflate.findViewById(R.id.sbReflectionsDelay);
        this.sbReverLevel = (SeekBar) inflate.findViewById(R.id.sbReverLevel);
        this.sbReverDelay = (SeekBar) inflate.findViewById(R.id.sbReverDelay);
        this.sbRoom.setEnabled(this.isReverbQuranAll);
        this.sbFX_AUX_Volume.setEnabled(this.isReverbQuranAll);
        this.sbVirtuStrength.setEnabled(this.isVirtualization);
        ((Button) inflate.findViewById(R.id.btnUpdate)).setOnClickListener(this);
        this.virtu_strength = this.sPref.getInt(this.fx_virtualizer_strength_univers, VRTL_DEF_VALUES[0]);
        this.fx_Aux_Level = this.sPref.getFloat(FX_AUX_FX_LEVEL, RVB_DEF_VALUES[0]);
        this.hi_filtr = this.sPref.getInt(FX_HI_FILTR, RVB_DEF_VALUES[1]);
        this.decay_time = this.sPref.getInt(FX_DECAY, RVB_DEF_VALUES[2]);
        this.density = this.sPref.getInt(FX_DENSITY, RVB_DEF_VALUES[3]);
        this.room = this.sPref.getInt(FX_ROOM, RVB_DEF_VALUES[4]);
        this.diffusion = this.sPref.getInt(FX_DIFFUSION, RVB_DEF_VALUES[5]);
        this.level_reflections = this.sPref.getInt(FX_LVL_REFLECT, RVB_DEF_VALUES[6]);
        this.delay_reflections = this.sPref.getInt(FX_DELAY_REFLECT, RVB_DEF_VALUES[7]);
        this.level_reverbation = this.sPref.getInt(FX_LVL_REVERB, RVB_DEF_VALUES[8]);
        this.delay_reverbation = this.sPref.getInt(FX_DELAY_REVERB, RVB_DEF_VALUES[9]);
        this.sbVirtuStrength.setProgress(this.virtu_strength);
        this.sbFX_AUX_Volume.setProgress((int) (this.fx_Aux_Level * 100.0f));
        this.sbHiFiltr.setProgress(this.hi_filtr - 100);
        this.sbDecayTime.setProgress(this.decay_time - 100);
        this.sbDensity.setProgress(this.density);
        this.sbRoom.setProgress(this.room + 9000);
        this.sbDiffusion.setProgress(this.diffusion);
        this.sbReflectionsLevel.setProgress(this.level_reflections + 9000);
        this.sbReflectionsDelay.setProgress(this.delay_reflections);
        this.sbReverLevel.setProgress(this.level_reverbation + 9000);
        this.sbReverDelay.setProgress(this.delay_reverbation);
        this.sbVirtuStrength.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundFX.9
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                Log.d(DB_GBookmarks.LOG_TAG, " FX_VIRTUALIZER_STRENGTH " + i);
                DialogSoundFX.this.virtu_strength = i;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                SharedPreferences.Editor edit = DialogSoundFX.this.sPref.edit();
                edit.putInt(DialogSoundFX.this.fx_virtualizer_strength_univers, DialogSoundFX.this.virtu_strength);
                edit.apply();
            }
        });
        this.sbFX_AUX_Volume.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundFX.10
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                StringBuilder sb = new StringBuilder();
                sb.append(" FX Aux in ");
                float f = i / 100.0f;
                sb.append(f);
                Log.d(DB_GBookmarks.LOG_TAG, sb.toString());
                DialogSoundFX.this.fx_Aux_Level = f;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                SharedPreferences.Editor edit = DialogSoundFX.this.sPref.edit();
                edit.putFloat(DialogSoundFX.FX_AUX_FX_LEVEL, DialogSoundFX.this.fx_Aux_Level);
                edit.apply();
            }
        });
        this.sbHiFiltr.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundFX.11
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                int i2 = i + 100;
                Log.d(DB_GBookmarks.LOG_TAG, " FX hi_filtr " + i2);
                DialogSoundFX.this.hi_filtr = i2;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                SharedPreferences.Editor edit = DialogSoundFX.this.sPref.edit();
                edit.putInt(DialogSoundFX.FX_HI_FILTR, DialogSoundFX.this.hi_filtr);
                edit.apply();
            }
        });
        this.sbDecayTime.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundFX.12
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                int i2 = i + 100;
                Log.d(DB_GBookmarks.LOG_TAG, " FX decay_time " + i2);
                DialogSoundFX.this.decay_time = i2;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                SharedPreferences.Editor edit = DialogSoundFX.this.sPref.edit();
                edit.putInt(DialogSoundFX.FX_DECAY, DialogSoundFX.this.decay_time);
                edit.apply();
            }
        });
        this.sbDensity.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundFX.13
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                Log.d(DB_GBookmarks.LOG_TAG, " FX density " + i);
                DialogSoundFX.this.density = i;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                SharedPreferences.Editor edit = DialogSoundFX.this.sPref.edit();
                edit.putInt(DialogSoundFX.FX_DENSITY, DialogSoundFX.this.density);
                edit.apply();
            }
        });
        this.sbRoom.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundFX.14
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                int i2 = i - 9000;
                Log.d(DB_GBookmarks.LOG_TAG, " FX sbReverLevel " + i2);
                DialogSoundFX.this.room = i2;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                SharedPreferences.Editor edit = DialogSoundFX.this.sPref.edit();
                edit.putInt(DialogSoundFX.FX_ROOM, DialogSoundFX.this.room);
                edit.apply();
            }
        });
        this.sbDiffusion.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundFX.15
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                Log.d(DB_GBookmarks.LOG_TAG, " FX diffusion " + DialogSoundFX.this.diffusion);
                DialogSoundFX.this.diffusion = i;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                SharedPreferences.Editor edit = DialogSoundFX.this.sPref.edit();
                edit.putInt(DialogSoundFX.FX_DIFFUSION, DialogSoundFX.this.diffusion);
                edit.apply();
            }
        });
        this.sbReflectionsLevel.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundFX.16
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                int i2 = i - 9000;
                Log.d(DB_GBookmarks.LOG_TAG, " FX level_reflections " + i2);
                DialogSoundFX.this.level_reflections = i2;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                SharedPreferences.Editor edit = DialogSoundFX.this.sPref.edit();
                edit.putInt(DialogSoundFX.FX_LVL_REFLECT, DialogSoundFX.this.level_reflections);
                edit.apply();
            }
        });
        this.sbReflectionsDelay.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundFX.17
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                Log.d(DB_GBookmarks.LOG_TAG, " FX delay_reflections " + i);
                DialogSoundFX.this.delay_reflections = i;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                SharedPreferences.Editor edit = DialogSoundFX.this.sPref.edit();
                edit.putInt(DialogSoundFX.FX_DELAY_REFLECT, DialogSoundFX.this.delay_reflections);
                edit.apply();
            }
        });
        this.sbReverLevel.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundFX.18
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                int i2 = i - 9000;
                Log.d(DB_GBookmarks.LOG_TAG, " FX level_reverbation " + i2);
                DialogSoundFX.this.level_reverbation = i2;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                SharedPreferences.Editor edit = DialogSoundFX.this.sPref.edit();
                edit.putInt(DialogSoundFX.FX_LVL_REVERB, DialogSoundFX.this.level_reverbation);
                edit.apply();
            }
        });
        this.sbReverDelay.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundFX.19
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                Log.d(DB_GBookmarks.LOG_TAG, " FX delay_reverbation " + i);
                DialogSoundFX.this.delay_reverbation = i;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                SharedPreferences.Editor edit = DialogSoundFX.this.sPref.edit();
                edit.putInt(DialogSoundFX.FX_DELAY_REVERB, DialogSoundFX.this.delay_reverbation);
                edit.apply();
            }
        });
        return inflate;
    }

    void setQuranFXSettings() {
        this.nowVerFX = FX_QURAN;
        this.fx_virtualizer_on_off_univers = FX_VIRTUALIZER_ON_OFF_QUARN;
        this.fx_virtualizer_strength_univers = FX_VIRTUALIZER_STRENGTH_QURAN;
        this.fx_equalizer_on_off_univers = FX_EQUALIZER_ON_OFF_QURAN;
        this.cbEqualizerCommon.setChecked(this.sPref.getBoolean(FX_EQUALIZER_ON_OFF_QURAN, false));
        this.cbVirtuCommon.setChecked(this.sPref.getBoolean(FX_VIRTUALIZER_ON_OFF_QUARN, false));
        this.sbVirtuStrength.setProgress(this.sPref.getInt(FX_VIRTUALIZER_STRENGTH_QURAN, VRTL_DEF_VALUES[0]));
        this.linLayReverQuran.setVisibility(0);
        this.linlayEqualizer.setVisibility(this.sPref.getBoolean(FX_EQUALIZER_ON_OFF_QURAN, false) ? 0 : 8);
        for (short s = 0; s < this.bands; s = (short) (s + 1)) {
            this.seekArray.get(s).setProgress(this.sPref.getInt(((int) s) + EQUALIZER_BAND + FX_QURAN, this.mEqualizer.getBandLevel(s)) - this.minEQLevel);
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        view.getId();
        dismiss();
    }

    @Override // androidx.fragment.app.DialogFragment, android.content.DialogInterface.OnDismissListener
    public void onDismiss(DialogInterface dialogInterface) {
        super.onDismiss(dialogInterface);
    }

    @Override // androidx.fragment.app.DialogFragment, android.content.DialogInterface.OnCancelListener
    public void onCancel(DialogInterface dialogInterface) {
        super.onCancel(dialogInterface);
        Log.d(DB_GBookmarks.LOG_TAG, "Dialog 1: onCancel");
    }

    private void setupEqualizerFxAndUI() {
        this.mEqualizer = new Equalizer(0, 0);
        TextView textView = new TextView(getActivity());
        textView.setText("Equalizer:");
        this.linlayEqualizer.addView(textView);
        this.bands = this.mEqualizer.getNumberOfBands();
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putInt(FX_EQUALIZER_BANDS_COUNT, this.bands);
        edit.apply();
        this.minEQLevel = this.mEqualizer.getBandLevelRange()[0];
        short s = this.mEqualizer.getBandLevelRange()[1];
        for (final short s2 = 0; s2 < this.bands; s2 = (short) (s2 + 1)) {
            TextView textView2 = new TextView(getActivity());
            textView2.setLayoutParams(new ViewGroup.LayoutParams(-1, -2));
            textView2.setGravity(1);
            textView2.setText((this.mEqualizer.getCenterFreq(s2) / 1000) + " Hz");
            this.linlayEqualizer.addView(textView2);
            LinearLayout linearLayout = new LinearLayout(getActivity());
            linearLayout.setOrientation(0);
            TextView textView3 = new TextView(getActivity());
            textView3.setLayoutParams(new ViewGroup.LayoutParams(-2, -2));
            textView3.setText((this.minEQLevel / 100) + " dB");
            TextView textView4 = new TextView(getActivity());
            textView4.setLayoutParams(new ViewGroup.LayoutParams(-2, -2));
            textView4.setText((s / 100) + " dB");
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.weight = 1.0f;
            SeekBar seekBar = new SeekBar(getActivity());
            seekBar.setLayoutParams(layoutParams);
            seekBar.setMax(s - this.minEQLevel);
            this.seekArray.add(seekBar);
            seekBar.setProgress(this.sPref.getInt(((int) s2) + EQUALIZER_BAND + this.nowVerFX, this.mEqualizer.getBandLevel(s2)) - this.minEQLevel);
            seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ing.galgaev.quran.dialog.DialogSoundFX.20
                @Override // android.widget.SeekBar.OnSeekBarChangeListener
                public void onStartTrackingTouch(SeekBar seekBar2) {
                }

                @Override // android.widget.SeekBar.OnSeekBarChangeListener
                public void onStopTrackingTouch(SeekBar seekBar2) {
                }

                @Override // android.widget.SeekBar.OnSeekBarChangeListener
                public void onProgressChanged(SeekBar seekBar2, int i, boolean z) {
                    DialogSoundFX dialogSoundFX = DialogSoundFX.this;
                    dialogSoundFX.newValue = i;
                    SharedPreferences.Editor edit2 = dialogSoundFX.sPref.edit();
                    edit2.putInt(((int) s2) + DialogSoundFX.EQUALIZER_BAND + DialogSoundFX.this.nowVerFX, DialogSoundFX.this.newValue + DialogSoundFX.this.minEQLevel);
                    edit2.apply();
                }
            });
            linearLayout.addView(textView3);
            linearLayout.addView(seekBar);
            linearLayout.addView(textView4);
            this.linlayEqualizer.addView(linearLayout);
        }
    }
}
