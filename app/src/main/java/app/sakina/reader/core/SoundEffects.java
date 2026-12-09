package app.sakina.reader.core;

import android.content.SharedPreferences;
import app.sakina.reader.dialogs.DialogSoundEffects;
import app.sakina.reader.dialogs.DialogSoundVolume;
import app.sakina.reader.services.RecitationService;

public class SoundEffects {
    private boolean isFirtsSAWvolIn;
    private boolean isReverbBindSession;
    private boolean isReverbQuranALL;
    private boolean isReverbQuranEND;
    private boolean isReverbTranslate;
    private boolean isSAWvolumeIn;
    private boolean isSoftVolume_IN;
    RecitationService root;
    private int rvbFx_Decay;
    private int rvbFx_Density;
    private int rvbFx_Diffusion;
    private int rvbFx_Filtr;
    private int rvbFx_Room;
    private int rvbFx_delay_reflect;
    private int rvbFx_delay_reverb;
    private float rvbFx_level;
    private int rvbFx_lvl_reflect;
    private int rvbFx_lvl_reverb;
    SharedPreferences sPref;
    private float volumePerevod;
    private float volumeQuran;
    private float volumeTafsir;

    public SoundEffects(RecitationService quran_Audio_Service, SharedPreferences sharedPreferences) {
        this.root = quran_Audio_Service;
        this.sPref = sharedPreferences;
    }

    public void sPrefLoad() {
        this.volumeQuran = this.sPref.getFloat(DialogSoundVolume.QURAN_VOLUME, 1.0f);
        this.volumePerevod = this.sPref.getFloat(DialogSoundVolume.TRANSLATE_VOLUME, 1.0f);
        this.volumeTafsir = this.sPref.getFloat(DialogSoundVolume.TAFSIR_VOLUME, 0.6f);
        this.rvbFx_level = this.sPref.getFloat(DialogSoundEffects.FX_AUX_FX_LEVEL, DialogSoundEffects.RVB_DEF_VALUES[0]);
        this.rvbFx_Filtr = this.sPref.getInt(DialogSoundEffects.FX_HI_FILTR, DialogSoundEffects.RVB_DEF_VALUES[1]);
        this.rvbFx_Decay = this.sPref.getInt(DialogSoundEffects.FX_DECAY, DialogSoundEffects.RVB_DEF_VALUES[2]);
        this.rvbFx_Density = this.sPref.getInt(DialogSoundEffects.FX_DENSITY, DialogSoundEffects.RVB_DEF_VALUES[3]);
        this.rvbFx_Room = this.sPref.getInt(DialogSoundEffects.FX_ROOM, DialogSoundEffects.RVB_DEF_VALUES[4]);
        this.rvbFx_Diffusion = this.sPref.getInt(DialogSoundEffects.FX_DIFFUSION, DialogSoundEffects.RVB_DEF_VALUES[5]);
        this.rvbFx_lvl_reflect = this.sPref.getInt(DialogSoundEffects.FX_LVL_REFLECT, DialogSoundEffects.RVB_DEF_VALUES[6]);
        this.rvbFx_delay_reflect = this.sPref.getInt(DialogSoundEffects.FX_DELAY_REFLECT, DialogSoundEffects.RVB_DEF_VALUES[7]);
        this.rvbFx_lvl_reverb = this.sPref.getInt(DialogSoundEffects.FX_LVL_REVERB, DialogSoundEffects.RVB_DEF_VALUES[8]);
        this.rvbFx_delay_reverb = this.sPref.getInt(DialogSoundEffects.FX_DELAY_REVERB, DialogSoundEffects.RVB_DEF_VALUES[9]);
        this.isReverbQuranEND = this.sPref.getBoolean(DialogSoundEffects.FX_QURAN_REVERB_ON_OFF_END, false);
        this.isReverbQuranALL = this.sPref.getBoolean(DialogSoundEffects.FX_QURAN_REVERB_ON_OFF_ALL, false);
        this.isReverbBindSession = this.sPref.getBoolean(DialogSoundEffects.FX_REVERB_BIND_SESSION, false);
        this.isReverbTranslate = this.sPref.getBoolean("reverb_OnOff_Translate", true);
        this.isSoftVolume_IN = this.sPref.getBoolean(DialogSoundVolume.VOLUME_SOFT_IN, true);
        this.isSAWvolumeIn = this.sPref.getBoolean(DialogSoundVolume.VOLUME_SAW_IN, true);
    }
}
