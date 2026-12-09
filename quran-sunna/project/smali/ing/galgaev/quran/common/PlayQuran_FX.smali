.class public Ling/galgaev/quran/common/PlayQuran_FX;
.super Ljava/lang/Object;
.source "PlayQuran_FX.java"


# instance fields
.field private isFirtsSAWvolIn:Z

.field private isReverbBindSession:Z

.field private isReverbQuranALL:Z

.field private isReverbQuranEND:Z

.field private isReverbTranslate:Z

.field private isSAWvolumeIn:Z

.field private isSoftVolume_IN:Z

.field root:Ling/galgaev/quran/service/Quran_Audio_Service;

.field private rvbFx_Decay:I

.field private rvbFx_Density:I

.field private rvbFx_Diffusion:I

.field private rvbFx_Filtr:I

.field private rvbFx_Room:I

.field private rvbFx_delay_reflect:I

.field private rvbFx_delay_reverb:I

.field private rvbFx_level:F

.field private rvbFx_lvl_reflect:I

.field private rvbFx_lvl_reverb:I

.field sPref:Landroid/content/SharedPreferences;

.field private volumePerevod:F

.field private volumeQuran:F

.field private volumeTafsir:F


# direct methods
.method public constructor <init>(Ling/galgaev/quran/service/Quran_Audio_Service;Landroid/content/SharedPreferences;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_FX;->root:Ling/galgaev/quran/service/Quran_Audio_Service;

    .line 24
    iput-object p2, p0, Ling/galgaev/quran/common/PlayQuran_FX;->sPref:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public sPrefLoad()V
    .locals 5

    .line 30
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->sPref:Landroid/content/SharedPreferences;

    const/high16 v1, 0x3f800000    # 1.0f

    const-string v2, "volume_Quran"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->volumeQuran:F

    .line 31
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "volume_Perevod"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->volumePerevod:F

    .line 32
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "volume_Tafsir"

    const v2, 0x3f19999a    # 0.6f

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->volumeTafsir:F

    .line 35
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    int-to-float v1, v1

    const-string v3, "fx_value_FX_Level"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->rvbFx_level:F

    .line 36
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v3, 0x1

    aget v1, v1, v3

    const-string v4, "fx_value_hi_filtr"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->rvbFx_Filtr:I

    .line 37
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v4, 0x2

    aget v1, v1, v4

    const-string v4, "fx_value_decay_time"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->rvbFx_Decay:I

    .line 38
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v4, 0x3

    aget v1, v1, v4

    const-string v4, "fx_value_density"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->rvbFx_Density:I

    .line 39
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v4, 0x4

    aget v1, v1, v4

    const-string v4, "fx_value_room"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->rvbFx_Room:I

    .line 40
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v4, 0x5

    aget v1, v1, v4

    const-string v4, "fx_value_diffusion"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->rvbFx_Diffusion:I

    .line 41
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v4, 0x6

    aget v1, v1, v4

    const-string v4, "fx_value_level_reflections"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->rvbFx_lvl_reflect:I

    .line 42
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v4, 0x7

    aget v1, v1, v4

    const-string v4, "fx_value_delay_reflections"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->rvbFx_delay_reflect:I

    .line 43
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/16 v4, 0x8

    aget v1, v1, v4

    const-string v4, "fx_value_level_reverbation"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->rvbFx_lvl_reverb:I

    .line 44
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/16 v4, 0x9

    aget v1, v1, v4

    const-string v4, "fx_value_delay_reverbation"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->rvbFx_delay_reverb:I

    .line 47
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "reverb_inEND_OnOff_Quran"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->isReverbQuranEND:Z

    .line 48
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "reverb_OnOff_Quran"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->isReverbQuranALL:Z

    .line 49
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "reverb_Bind_Session"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->isReverbBindSession:Z

    .line 50
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "reverb_OnOff_Translate"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->isReverbTranslate:Z

    .line 51
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "volume_OnOff_SoftIn"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->isSoftVolume_IN:Z

    .line 52
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "volume_OnOff_SAWin"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_FX;->isSAWvolumeIn:Z

    return-void
.end method
