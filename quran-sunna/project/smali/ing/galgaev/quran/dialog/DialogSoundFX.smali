.class public Ling/galgaev/quran/dialog/DialogSoundFX;
.super Landroidx/appcompat/app/AppCompatDialogFragment;
.source "DialogSoundFX.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field public static final EQUALIZER_BAND:Ljava/lang/String; = "_band_freq_"

.field public static final FX_AUX_FX_LEVEL:Ljava/lang/String; = "fx_value_FX_Level"

.field public static final FX_DECAY:Ljava/lang/String; = "fx_value_decay_time"

.field public static final FX_DELAY_REFLECT:Ljava/lang/String; = "fx_value_delay_reflections"

.field public static final FX_DELAY_REVERB:Ljava/lang/String; = "fx_value_delay_reverbation"

.field public static final FX_DENSITY:Ljava/lang/String; = "fx_value_density"

.field public static final FX_DIFFUSION:Ljava/lang/String; = "fx_value_diffusion"

.field public static final FX_EQUALIZER_BANDS_COUNT:Ljava/lang/String; = "Equalizer_Bands_Count"

.field public static final FX_EQUALIZER_ON_OFF_CommPref:Ljava/lang/String; = "Equalizer_OnOff"

.field public static final FX_EQUALIZER_ON_OFF_QURAN:Ljava/lang/String; = "Equalizer_OnOff_Quran"

.field public static final FX_EQUALIZER_ON_OFF_TAFSIR:Ljava/lang/String; = "Equalizer_OnOff_Tafsir"

.field public static final FX_EQUALIZER_ON_OFF_TRANSLATE:Ljava/lang/String; = "Equalizer_OnOff_Translate"

.field public static final FX_HI_FILTR:Ljava/lang/String; = "fx_value_hi_filtr"

.field public static final FX_LVL_REFLECT:Ljava/lang/String; = "fx_value_level_reflections"

.field public static final FX_LVL_REVERB:Ljava/lang/String; = "fx_value_level_reverbation"

.field public static final FX_QURAN:Ljava/lang/String; = "Quran"

.field public static final FX_QURAN_REVERB_ON_OFF_ALL:Ljava/lang/String; = "reverb_OnOff_Quran"

.field public static final FX_QURAN_REVERB_ON_OFF_END:Ljava/lang/String; = "reverb_inEND_OnOff_Quran"

.field public static final FX_REVERB_BIND_SESSION:Ljava/lang/String; = "reverb_Bind_Session"

.field public static final FX_ROOM:Ljava/lang/String; = "fx_value_room"

.field public static final FX_TAFSIR:Ljava/lang/String; = "Tafsir"

.field public static final FX_TRANSLATE:Ljava/lang/String; = "Translate"

.field public static final FX_VIRTUALIZER_ON_OFF_CommPref:Ljava/lang/String; = "Virtualizer_OnOff"

.field public static final FX_VIRTUALIZER_ON_OFF_QUARN:Ljava/lang/String; = "Virtualizer_OnOff_Quran"

.field public static final FX_VIRTUALIZER_ON_OFF_TAFSIR:Ljava/lang/String; = "Virtualizer_OnOff_Tafsir"

.field public static final FX_VIRTUALIZER_ON_OFF_TRANSLATE:Ljava/lang/String; = "Virtualizer_OnOff_Translate"

.field public static final FX_VIRTUALIZER_STRENGTH_CommPref:Ljava/lang/String; = "Virtualizer_Strength"

.field public static final FX_VIRTUALIZER_STRENGTH_QURAN:Ljava/lang/String; = "Virtualizer_Strength_Quran"

.field public static final FX_VIRTUALIZER_STRENGTH_TAFSIR:Ljava/lang/String; = "Virtualizer_Strength_Tafsir"

.field public static final FX_VIRTUALIZER_STRENGTH_TRANSLATE:Ljava/lang/String; = "Virtualizer_Strength_Translate"

.field public static final RVB_DEF_VALUES:[I

.field public static final VRTL_DEF_VALUES:[I


# instance fields
.field final LOG_TAG:Ljava/lang/String;

.field bands:S

.field cbBindSessionId:Landroid/widget/CheckBox;

.field cbEqualizerCommon:Landroid/widget/CheckBox;

.field cbRvrbAll:Landroid/widget/CheckBox;

.field cbRvrbEnd:Landroid/widget/CheckBox;

.field cbVirtuCommon:Landroid/widget/CheckBox;

.field decay_time:I

.field delay_reflections:I

.field delay_reverbation:I

.field density:I

.field diffusion:I

.field fx_Aux_Level:F

.field fx_equalizer_on_off_univers:Ljava/lang/String;

.field fx_virtualizer_on_off_univers:Ljava/lang/String;

.field fx_virtualizer_strength_univers:Ljava/lang/String;

.field hi_filtr:I

.field isEqualazing:Z

.field isReverbBindSession:Z

.field isReverbQuranAll:Z

.field isReverbQuranEnd:Z

.field isVirtualization:Z

.field level_reflections:I

.field level_reverbation:I

.field private linLayReverQuran:Landroid/widget/LinearLayout;

.field private linlayEqualizer:Landroid/widget/LinearLayout;

.field mEqualizer:Landroid/media/audiofx/Equalizer;

.field minEQLevel:S

.field newValue:I

.field private nowVerFX:Ljava/lang/String;

.field prishol_Ot:Ljava/lang/String;

.field radioArabic:Landroid/widget/RadioButton;

.field radioPerevod:Landroid/widget/RadioButton;

.field radioTrans:Landroid/widget/RadioButton;

.field room:I

.field sPref:Landroid/content/SharedPreferences;

.field sb14000Hz:Landroid/widget/SeekBar;

.field sb230Hz:Landroid/widget/SeekBar;

.field sb3600Hz:Landroid/widget/SeekBar;

.field sb60Hz:Landroid/widget/SeekBar;

.field sb910Hz:Landroid/widget/SeekBar;

.field sbDecayTime:Landroid/widget/SeekBar;

.field sbDensity:Landroid/widget/SeekBar;

.field sbDiffusion:Landroid/widget/SeekBar;

.field sbFX_AUX_Volume:Landroid/widget/SeekBar;

.field sbHiFiltr:Landroid/widget/SeekBar;

.field sbReflectionsDelay:Landroid/widget/SeekBar;

.field sbReflectionsLevel:Landroid/widget/SeekBar;

.field sbReverDelay:Landroid/widget/SeekBar;

.field sbReverLevel:Landroid/widget/SeekBar;

.field sbRoom:Landroid/widget/SeekBar;

.field sbVirtuStrength:Landroid/widget/SeekBar;

.field seekArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/widget/SeekBar;",
            ">;"
        }
    .end annotation
.end field

.field virtu_strength:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    const/16 v2, 0x208

    aput v2, v0, v1

    .line 65
    sput-object v0, Ling/galgaev/quran/dialog/DialogSoundFX;->VRTL_DEF_VALUES:[I

    const/16 v0, 0xa

    new-array v0, v0, [I

    .line 126
    fill-array-data v0, :array_0

    sput-object v0, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    return-void

    :array_0
    .array-data 4
        0x1
        0x3f06
        0x4e20
        0x3e8
        -0xdac
        0x2bc
        0x3e8
        0x12c
        0x7d0
        0x64
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatDialogFragment;-><init>()V

    const-string v0, "myLogs"

    .line 33
    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Virtualizer_OnOff_Quran"

    .line 61
    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->fx_virtualizer_on_off_univers:Ljava/lang/String;

    const-string v0, "Virtualizer_Strength_Quran"

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->fx_virtualizer_strength_univers:Ljava/lang/String;

    const-string v0, "Equalizer_OnOff_Quran"

    .line 79
    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->fx_equalizer_on_off_univers:Ljava/lang/String;

    const-string v0, "Quran"

    .line 130
    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->nowVerFX:Ljava/lang/String;

    .line 699
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->seekArray:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/dialog/DialogSoundFX;)Ljava/lang/String;
    .locals 0

    .line 31
    iget-object p0, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->nowVerFX:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$002(Ling/galgaev/quran/dialog/DialogSoundFX;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 31
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->nowVerFX:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$100(Ling/galgaev/quran/dialog/DialogSoundFX;)Landroid/widget/LinearLayout;
    .locals 0

    .line 31
    iget-object p0, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->linLayReverQuran:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/dialog/DialogSoundFX;)Landroid/widget/LinearLayout;
    .locals 0

    .line 31
    iget-object p0, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->linlayEqualizer:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method private setupEqualizerFxAndUI()V
    .locals 12

    .line 704
    new-instance v0, Landroid/media/audiofx/Equalizer;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Landroid/media/audiofx/Equalizer;-><init>(II)V

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->mEqualizer:Landroid/media/audiofx/Equalizer;

    .line 706
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSoundFX;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "Equalizer:"

    .line 707
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 708
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->linlayEqualizer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 710
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->mEqualizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {v0}, Landroid/media/audiofx/Equalizer;->getNumberOfBands()S

    move-result v0

    iput-short v0, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->bands:S

    .line 713
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 714
    iget-short v2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->bands:S

    const-string v3, "Equalizer_Bands_Count"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 715
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 718
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->mEqualizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {v0}, Landroid/media/audiofx/Equalizer;->getBandLevelRange()[S

    move-result-object v0

    aget-short v0, v0, v1

    iput-short v0, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->minEQLevel:S

    .line 719
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->mEqualizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {v0}, Landroid/media/audiofx/Equalizer;->getBandLevelRange()[S

    move-result-object v0

    const/4 v2, 0x1

    aget-short v0, v0, v2

    const/4 v3, 0x0

    .line 721
    :goto_0
    iget-short v4, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->bands:S

    if-ge v3, v4, :cond_0

    .line 724
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSoundFX;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 725
    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 728
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 730
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->mEqualizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {v8, v3}, Landroid/media/audiofx/Equalizer;->getCenterFreq(S)I

    move-result v8

    div-int/lit16 v8, v8, 0x3e8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " Hz"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 731
    iget-object v5, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->linlayEqualizer:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 733
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSoundFX;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 734
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 736
    new-instance v5, Landroid/widget/TextView;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSoundFX;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v8

    invoke-direct {v5, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 737
    new-instance v8, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v8, v7, v7}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 740
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-short v9, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->minEQLevel:S

    div-int/lit8 v9, v9, 0x64

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " dB"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 742
    new-instance v8, Landroid/widget/TextView;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSoundFX;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v10

    invoke-direct {v8, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 743
    new-instance v10, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v10, v7, v7}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 746
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit8 v11, v0, 0x64

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 748
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x3f800000    # 1.0f

    .line 751
    iput v6, v9, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 753
    new-instance v6, Landroid/widget/SeekBar;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSoundFX;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 754
    invoke-virtual {v6, v9}, Landroid/widget/SeekBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 755
    iget-short v7, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->minEQLevel:S

    sub-int v7, v0, v7

    invoke-virtual {v6, v7}, Landroid/widget/SeekBar;->setMax(I)V

    .line 757
    iget-object v7, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->seekArray:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 762
    iget-object v7, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, "_band_freq_"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->nowVerFX:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v10, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->mEqualizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {v10, v3}, Landroid/media/audiofx/Equalizer;->getBandLevel(S)S

    move-result v10

    invoke-interface {v7, v9, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    iget-short v9, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->minEQLevel:S

    sub-int/2addr v7, v9

    invoke-virtual {v6, v7}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 764
    new-instance v7, Ling/galgaev/quran/dialog/DialogSoundFX$20;

    invoke-direct {v7, p0, v3}, Ling/galgaev/quran/dialog/DialogSoundFX$20;-><init>(Ling/galgaev/quran/dialog/DialogSoundFX;S)V

    invoke-virtual {v6, v7}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 786
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 787
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 788
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 790
    iget-object v5, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->linlayEqualizer:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v3, v3, 0x1

    int-to-short v3, v3

    goto/16 :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 694
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatDialogFragment;->onCancel(Landroid/content/DialogInterface;)V

    const-string p1, "myLogs"

    const-string v0, "Dialog 1: onCancel"

    .line 695
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 673
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    .line 685
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSoundFX;->dismiss()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 3

    .line 142
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSoundFX;->getDialog()Landroid/app/Dialog;

    move-result-object p3

    const-string v0, "FX - \u0410\u0443\u0434\u0438\u043e \u044d\u0444\u0444\u0435\u043a\u0442\u044b"

    invoke-virtual {p3, v0}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    const/4 p3, 0x0

    const v0, 0x7f0c0056

    .line 145
    invoke-virtual {p1, v0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 147
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSoundFX;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    const-string v0, "otKogoPrishel"

    const-string v1, "audio_nastr"

    .line 148
    invoke-virtual {p2, v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->prishol_Ot:Ljava/lang/String;

    .line 149
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSoundFX;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->prishol_Ot:Ljava/lang/String;

    invoke-virtual {p2, v0, p3}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    .line 151
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    const-string v0, "isFX_MorePref"

    invoke-interface {p2, v0, p3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    const/16 v0, 0x8

    if-nez p2, :cond_0

    const p2, 0x7f0901cf

    .line 154
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ScrollView;

    .line 155
    invoke-virtual {p2, v0}, Landroid/widget/ScrollView;->setVisibility(I)V

    :cond_0
    const p2, 0x7f0901ad

    .line 158
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->linlayEqualizer:Landroid/widget/LinearLayout;

    const p2, 0x7f0901b0

    .line 159
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->linLayReverQuran:Landroid/widget/LinearLayout;

    .line 161
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "reverb_OnOff_Quran"

    invoke-interface {p2, v1, p3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    iput-boolean p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->isReverbQuranAll:Z

    .line 162
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "reverb_inEND_OnOff_Quran"

    invoke-interface {p2, v1, p3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    iput-boolean p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->isReverbQuranEnd:Z

    .line 163
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "reverb_Bind_Session"

    invoke-interface {p2, v1, p3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    iput-boolean p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->isReverbBindSession:Z

    .line 164
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "Virtualizer_OnOff_Quran"

    invoke-interface {p2, v1, p3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    iput-boolean p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->isVirtualization:Z

    .line 165
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "Equalizer_OnOff_Quran"

    invoke-interface {p2, v1, p3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    iput-boolean p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->isEqualazing:Z

    const p2, 0x7f09023b

    .line 168
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RadioButton;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->radioArabic:Landroid/widget/RadioButton;

    const p2, 0x7f09024e

    .line 169
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RadioButton;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->radioPerevod:Landroid/widget/RadioButton;

    const p2, 0x7f090251

    .line 170
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RadioButton;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->radioTrans:Landroid/widget/RadioButton;

    .line 173
    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogSoundFX;->setupEqualizerFxAndUI()V

    .line 175
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->radioArabic:Landroid/widget/RadioButton;

    new-instance v1, Ling/galgaev/quran/dialog/DialogSoundFX$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/dialog/DialogSoundFX$1;-><init>(Ling/galgaev/quran/dialog/DialogSoundFX;)V

    invoke-virtual {p2, v1}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 183
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->radioPerevod:Landroid/widget/RadioButton;

    new-instance v1, Ling/galgaev/quran/dialog/DialogSoundFX$2;

    invoke-direct {v1, p0}, Ling/galgaev/quran/dialog/DialogSoundFX$2;-><init>(Ling/galgaev/quran/dialog/DialogSoundFX;)V

    invoke-virtual {p2, v1}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 206
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->radioTrans:Landroid/widget/RadioButton;

    new-instance v1, Ling/galgaev/quran/dialog/DialogSoundFX$3;

    invoke-direct {v1, p0}, Ling/galgaev/quran/dialog/DialogSoundFX$3;-><init>(Ling/galgaev/quran/dialog/DialogSoundFX;)V

    invoke-virtual {p2, v1}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f09009b

    .line 230
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CheckBox;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->cbRvrbAll:Landroid/widget/CheckBox;

    .line 231
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->cbRvrbAll:Landroid/widget/CheckBox;

    iget-boolean v1, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->isReverbQuranAll:Z

    invoke-virtual {p2, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 232
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->cbRvrbAll:Landroid/widget/CheckBox;

    new-instance v1, Ling/galgaev/quran/dialog/DialogSoundFX$4;

    invoke-direct {v1, p0}, Ling/galgaev/quran/dialog/DialogSoundFX$4;-><init>(Ling/galgaev/quran/dialog/DialogSoundFX;)V

    invoke-virtual {p2, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const p2, 0x7f09009c

    .line 254
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CheckBox;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->cbRvrbEnd:Landroid/widget/CheckBox;

    .line 255
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->cbRvrbEnd:Landroid/widget/CheckBox;

    iget-boolean v1, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->isReverbQuranEnd:Z

    invoke-virtual {p2, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 256
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->cbRvrbEnd:Landroid/widget/CheckBox;

    new-instance v1, Ling/galgaev/quran/dialog/DialogSoundFX$5;

    invoke-direct {v1, p0}, Ling/galgaev/quran/dialog/DialogSoundFX$5;-><init>(Ling/galgaev/quran/dialog/DialogSoundFX;)V

    invoke-virtual {p2, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const p2, 0x7f090095

    .line 275
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CheckBox;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->cbEqualizerCommon:Landroid/widget/CheckBox;

    .line 276
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->cbEqualizerCommon:Landroid/widget/CheckBox;

    iget-boolean v1, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->isEqualazing:Z

    invoke-virtual {p2, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 277
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->cbEqualizerCommon:Landroid/widget/CheckBox;

    new-instance v1, Ling/galgaev/quran/dialog/DialogSoundFX$6;

    invoke-direct {v1, p0}, Ling/galgaev/quran/dialog/DialogSoundFX$6;-><init>(Ling/galgaev/quran/dialog/DialogSoundFX;)V

    invoke-virtual {p2, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const p2, 0x7f0900a0

    .line 289
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CheckBox;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->cbVirtuCommon:Landroid/widget/CheckBox;

    .line 290
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->cbVirtuCommon:Landroid/widget/CheckBox;

    iget-boolean v1, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->isVirtualization:Z

    invoke-virtual {p2, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 291
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->cbVirtuCommon:Landroid/widget/CheckBox;

    new-instance v1, Ling/galgaev/quran/dialog/DialogSoundFX$7;

    invoke-direct {v1, p0}, Ling/galgaev/quran/dialog/DialogSoundFX$7;-><init>(Ling/galgaev/quran/dialog/DialogSoundFX;)V

    invoke-virtual {p2, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const p2, 0x7f090099

    .line 303
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CheckBox;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->cbBindSessionId:Landroid/widget/CheckBox;

    .line 304
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->cbBindSessionId:Landroid/widget/CheckBox;

    iget-boolean v1, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->isReverbBindSession:Z

    invoke-virtual {p2, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 305
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->cbBindSessionId:Landroid/widget/CheckBox;

    new-instance v1, Ling/galgaev/quran/dialog/DialogSoundFX$8;

    invoke-direct {v1, p0}, Ling/galgaev/quran/dialog/DialogSoundFX$8;-><init>(Ling/galgaev/quran/dialog/DialogSoundFX;)V

    invoke-virtual {p2, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const p2, 0x7f090296

    .line 324
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/SeekBar;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbVirtuStrength:Landroid/widget/SeekBar;

    const p2, 0x7f090276

    .line 325
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/SeekBar;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbFX_AUX_Volume:Landroid/widget/SeekBar;

    const p2, 0x7f09028a

    .line 326
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/SeekBar;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbHiFiltr:Landroid/widget/SeekBar;

    const p2, 0x7f09027f

    .line 327
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/SeekBar;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbDecayTime:Landroid/widget/SeekBar;

    const p2, 0x7f090280

    .line 328
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/SeekBar;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbDensity:Landroid/widget/SeekBar;

    const p2, 0x7f090290

    .line 329
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/SeekBar;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbRoom:Landroid/widget/SeekBar;

    const p2, 0x7f090281

    .line 330
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/SeekBar;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbDiffusion:Landroid/widget/SeekBar;

    const p2, 0x7f09028d

    .line 331
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/SeekBar;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbReflectionsLevel:Landroid/widget/SeekBar;

    const p2, 0x7f09028c

    .line 332
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/SeekBar;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbReflectionsDelay:Landroid/widget/SeekBar;

    const p2, 0x7f09028f

    .line 333
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/SeekBar;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbReverLevel:Landroid/widget/SeekBar;

    const p2, 0x7f09028e

    .line 334
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/SeekBar;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbReverDelay:Landroid/widget/SeekBar;

    .line 336
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbRoom:Landroid/widget/SeekBar;

    iget-boolean v1, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->isReverbQuranAll:Z

    invoke-virtual {p2, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 337
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbFX_AUX_Volume:Landroid/widget/SeekBar;

    iget-boolean v1, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->isReverbQuranAll:Z

    invoke-virtual {p2, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 338
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbVirtuStrength:Landroid/widget/SeekBar;

    iget-boolean v1, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->isVirtualization:Z

    invoke-virtual {p2, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    const p2, 0x7f09007f

    .line 340
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    .line 341
    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 344
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->fx_virtualizer_strength_univers:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundFX;->VRTL_DEF_VALUES:[I

    aget v2, v2, p3

    invoke-interface {p2, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->virtu_strength:I

    .line 347
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    aget p3, v1, p3

    int-to-float p3, p3

    const-string v1, "fx_value_FX_Level"

    invoke-interface {p2, v1, p3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p2

    iput p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->fx_Aux_Level:F

    .line 348
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    sget-object p3, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v1, 0x1

    aget p3, p3, v1

    const-string v1, "fx_value_hi_filtr"

    invoke-interface {p2, v1, p3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->hi_filtr:I

    .line 349
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    sget-object p3, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v1, 0x2

    aget p3, p3, v1

    const-string v1, "fx_value_decay_time"

    invoke-interface {p2, v1, p3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->decay_time:I

    .line 350
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    sget-object p3, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v1, 0x3

    aget p3, p3, v1

    const-string v1, "fx_value_density"

    invoke-interface {p2, v1, p3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->density:I

    .line 351
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    sget-object p3, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v1, 0x4

    aget p3, p3, v1

    const-string v1, "fx_value_room"

    invoke-interface {p2, v1, p3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->room:I

    .line 352
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    sget-object p3, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v1, 0x5

    aget p3, p3, v1

    const-string v1, "fx_value_diffusion"

    invoke-interface {p2, v1, p3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->diffusion:I

    .line 353
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    sget-object p3, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v1, 0x6

    aget p3, p3, v1

    const-string v1, "fx_value_level_reflections"

    invoke-interface {p2, v1, p3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->level_reflections:I

    .line 354
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    sget-object p3, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v1, 0x7

    aget p3, p3, v1

    const-string v1, "fx_value_delay_reflections"

    invoke-interface {p2, v1, p3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->delay_reflections:I

    .line 355
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    sget-object p3, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    aget p3, p3, v0

    const-string v0, "fx_value_level_reverbation"

    invoke-interface {p2, v0, p3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->level_reverbation:I

    .line 356
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    sget-object p3, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/16 v0, 0x9

    aget p3, p3, v0

    const-string v0, "fx_value_delay_reverbation"

    invoke-interface {p2, v0, p3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->delay_reverbation:I

    .line 359
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbVirtuStrength:Landroid/widget/SeekBar;

    iget p3, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->virtu_strength:I

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 361
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbFX_AUX_Volume:Landroid/widget/SeekBar;

    iget p3, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->fx_Aux_Level:F

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float p3, p3, v0

    float-to-int p3, p3

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 362
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbHiFiltr:Landroid/widget/SeekBar;

    iget p3, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->hi_filtr:I

    add-int/lit8 p3, p3, -0x64

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 363
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbDecayTime:Landroid/widget/SeekBar;

    iget p3, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->decay_time:I

    add-int/lit8 p3, p3, -0x64

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 364
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbDensity:Landroid/widget/SeekBar;

    iget p3, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->density:I

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 365
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbRoom:Landroid/widget/SeekBar;

    iget p3, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->room:I

    add-int/lit16 p3, p3, 0x2328

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 366
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbDiffusion:Landroid/widget/SeekBar;

    iget p3, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->diffusion:I

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 367
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbReflectionsLevel:Landroid/widget/SeekBar;

    iget p3, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->level_reflections:I

    add-int/lit16 p3, p3, 0x2328

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 368
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbReflectionsDelay:Landroid/widget/SeekBar;

    iget p3, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->delay_reflections:I

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 369
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbReverLevel:Landroid/widget/SeekBar;

    iget p3, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->level_reverbation:I

    add-int/lit16 p3, p3, 0x2328

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 370
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbReverDelay:Landroid/widget/SeekBar;

    iget p3, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->delay_reverbation:I

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 376
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbVirtuStrength:Landroid/widget/SeekBar;

    new-instance p3, Ling/galgaev/quran/dialog/DialogSoundFX$9;

    invoke-direct {p3, p0}, Ling/galgaev/quran/dialog/DialogSoundFX$9;-><init>(Ling/galgaev/quran/dialog/DialogSoundFX;)V

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 403
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbFX_AUX_Volume:Landroid/widget/SeekBar;

    new-instance p3, Ling/galgaev/quran/dialog/DialogSoundFX$10;

    invoke-direct {p3, p0}, Ling/galgaev/quran/dialog/DialogSoundFX$10;-><init>(Ling/galgaev/quran/dialog/DialogSoundFX;)V

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 426
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbHiFiltr:Landroid/widget/SeekBar;

    new-instance p3, Ling/galgaev/quran/dialog/DialogSoundFX$11;

    invoke-direct {p3, p0}, Ling/galgaev/quran/dialog/DialogSoundFX$11;-><init>(Ling/galgaev/quran/dialog/DialogSoundFX;)V

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 456
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbDecayTime:Landroid/widget/SeekBar;

    new-instance p3, Ling/galgaev/quran/dialog/DialogSoundFX$12;

    invoke-direct {p3, p0}, Ling/galgaev/quran/dialog/DialogSoundFX$12;-><init>(Ling/galgaev/quran/dialog/DialogSoundFX;)V

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 482
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbDensity:Landroid/widget/SeekBar;

    new-instance p3, Ling/galgaev/quran/dialog/DialogSoundFX$13;

    invoke-direct {p3, p0}, Ling/galgaev/quran/dialog/DialogSoundFX$13;-><init>(Ling/galgaev/quran/dialog/DialogSoundFX;)V

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 506
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbRoom:Landroid/widget/SeekBar;

    new-instance p3, Ling/galgaev/quran/dialog/DialogSoundFX$14;

    invoke-direct {p3, p0}, Ling/galgaev/quran/dialog/DialogSoundFX$14;-><init>(Ling/galgaev/quran/dialog/DialogSoundFX;)V

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 529
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbDiffusion:Landroid/widget/SeekBar;

    new-instance p3, Ling/galgaev/quran/dialog/DialogSoundFX$15;

    invoke-direct {p3, p0}, Ling/galgaev/quran/dialog/DialogSoundFX$15;-><init>(Ling/galgaev/quran/dialog/DialogSoundFX;)V

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 552
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbReflectionsLevel:Landroid/widget/SeekBar;

    new-instance p3, Ling/galgaev/quran/dialog/DialogSoundFX$16;

    invoke-direct {p3, p0}, Ling/galgaev/quran/dialog/DialogSoundFX$16;-><init>(Ling/galgaev/quran/dialog/DialogSoundFX;)V

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 575
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbReflectionsDelay:Landroid/widget/SeekBar;

    new-instance p3, Ling/galgaev/quran/dialog/DialogSoundFX$17;

    invoke-direct {p3, p0}, Ling/galgaev/quran/dialog/DialogSoundFX$17;-><init>(Ling/galgaev/quran/dialog/DialogSoundFX;)V

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 596
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbReverLevel:Landroid/widget/SeekBar;

    new-instance p3, Ling/galgaev/quran/dialog/DialogSoundFX$18;

    invoke-direct {p3, p0}, Ling/galgaev/quran/dialog/DialogSoundFX$18;-><init>(Ling/galgaev/quran/dialog/DialogSoundFX;)V

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 619
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbReverDelay:Landroid/widget/SeekBar;

    new-instance p3, Ling/galgaev/quran/dialog/DialogSoundFX$19;

    invoke-direct {p3, p0}, Ling/galgaev/quran/dialog/DialogSoundFX$19;-><init>(Ling/galgaev/quran/dialog/DialogSoundFX;)V

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-object p1
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 690
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatDialogFragment;->onDismiss(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 135
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatDialogFragment;->onResume()V

    .line 137
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->radioArabic:Landroid/widget/RadioButton;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 138
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSoundFX;->setQuranFXSettings()V

    return-void
.end method

.method setQuranFXSettings()V
    .locals 7

    const-string v0, "Quran"

    .line 648
    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->nowVerFX:Ljava/lang/String;

    const-string v1, "Virtualizer_OnOff_Quran"

    .line 649
    iput-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->fx_virtualizer_on_off_univers:Ljava/lang/String;

    const-string v2, "Virtualizer_Strength_Quran"

    .line 650
    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->fx_virtualizer_strength_univers:Ljava/lang/String;

    const-string v3, "Equalizer_OnOff_Quran"

    .line 652
    iput-object v3, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->fx_equalizer_on_off_univers:Ljava/lang/String;

    .line 653
    iget-object v4, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->cbEqualizerCommon:Landroid/widget/CheckBox;

    iget-object v5, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    const/4 v6, 0x0

    invoke-interface {v5, v3, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 655
    iget-object v4, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->cbVirtuCommon:Landroid/widget/CheckBox;

    iget-object v5, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v5, v1, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v4, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 656
    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sbVirtuStrength:Landroid/widget/SeekBar;

    iget-object v4, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundFX;->VRTL_DEF_VALUES:[I

    aget v5, v5, v6

    invoke-interface {v4, v2, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 658
    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->linLayReverQuran:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 660
    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->linlayEqualizer:Landroid/widget/LinearLayout;

    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v2, v3, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    const/16 v2, 0x8

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 662
    :goto_1
    iget-short v1, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->bands:S

    if-ge v6, v1, :cond_1

    .line 664
    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->seekArray:Ljava/util/ArrayList;

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/SeekBar;

    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "_band_freq_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->mEqualizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {v4, v6}, Landroid/media/audiofx/Equalizer;->getBandLevel(S)S

    move-result v4

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iget-short v3, p0, Ling/galgaev/quran/dialog/DialogSoundFX;->minEQLevel:S

    sub-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    add-int/lit8 v6, v6, 0x1

    int-to-short v6, v6

    goto :goto_1

    :cond_1
    return-void
.end method
