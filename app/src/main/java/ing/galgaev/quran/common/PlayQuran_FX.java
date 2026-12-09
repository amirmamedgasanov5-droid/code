package ing.galgaev.quran.common;

import android.content.SharedPreferences;
import ing.galgaev.quran.dialog.DialogSoundFX;
import ing.galgaev.quran.dialog.DialogSoundVolume;
import ing.galgaev.quran.service.Quran_Audio_Service;

/* loaded from: classes.dex */
public class PlayQuran_FX {
    private boolean isFirtsSAWvolIn;
    private boolean isReverbBindSession;
    private boolean isReverbQuranALL;
    private boolean isReverbQuranEND;
    private boolean isReverbTranslate;
    private boolean isSAWvolumeIn;
    private boolean isSoftVolume_IN;
    Quran_Audio_Service root;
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

    public PlayQuran_FX(Quran_Audio_Service quran_Audio_Service, SharedPreferences sharedPreferences) {
        this.root = quran_Audio_Service;
        this.sPref = sharedPreferences;
    }

    public void sPrefLoad() {
        this.volumeQuran = this.sPref.getFloat(DialogSoundVolume.QURAN_VOLUME, 1.0f);
        this.volumePerevod = this.sPref.getFloat(DialogSoundVolume.TRANSLATE_VOLUME, 1.0f);
        this.volumeTafsir = this.sPref.getFloat(DialogSoundVolume.TAFSIR_VOLUME, 0.6f);
        this.rvbFx_level = this.sPref.getFloat(DialogSoundFX.FX_AUX_FX_LEVEL, DialogSoundFX.RVB_DEF_VALUES[0]);
        this.rvbFx_Filtr = this.sPref.getInt(DialogSoundFX.FX_HI_FILTR, DialogSoundFX.RVB_DEF_VALUES[1]);
        this.rvbFx_Decay = this.sPref.getInt(DialogSoundFX.FX_DECAY, DialogSoundFX.RVB_DEF_VALUES[2]);
        this.rvbFx_Density = this.sPref.getInt(DialogSoundFX.FX_DENSITY, DialogSoundFX.RVB_DEF_VALUES[3]);
        this.rvbFx_Room = this.sPref.getInt(DialogSoundFX.FX_ROOM, DialogSoundFX.RVB_DEF_VALUES[4]);
        this.rvbFx_Diffusion = this.sPref.getInt(DialogSoundFX.FX_DIFFUSION, DialogSoundFX.RVB_DEF_VALUES[5]);
        this.rvbFx_lvl_reflect = this.sPref.getInt(DialogSoundFX.FX_LVL_REFLECT, DialogSoundFX.RVB_DEF_VALUES[6]);
        this.rvbFx_delay_reflect = this.sPref.getInt(DialogSoundFX.FX_DELAY_REFLECT, DialogSoundFX.RVB_DEF_VALUES[7]);
        this.rvbFx_lvl_reverb = this.sPref.getInt(DialogSoundFX.FX_LVL_REVERB, DialogSoundFX.RVB_DEF_VALUES[8]);
        this.rvbFx_delay_reverb = this.sPref.getInt(DialogSoundFX.FX_DELAY_REVERB, DialogSoundFX.RVB_DEF_VALUES[9]);
        this.isReverbQuranEND = this.sPref.getBoolean(DialogSoundFX.FX_QURAN_REVERB_ON_OFF_END, false);
        this.isReverbQuranALL = this.sPref.getBoolean(DialogSoundFX.FX_QURAN_REVERB_ON_OFF_ALL, false);
        this.isReverbBindSession = this.sPref.getBoolean(DialogSoundFX.FX_REVERB_BIND_SESSION, false);
        this.isReverbTranslate = this.sPref.getBoolean("reverb_OnOff_Translate", true);
        this.isSoftVolume_IN = this.sPref.getBoolean(DialogSoundVolume.VOLUME_SOFT_IN, true);
        this.isSAWvolumeIn = this.sPref.getBoolean(DialogSoundVolume.VOLUME_SAW_IN, true);
    }
}
