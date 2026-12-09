.class public Ling/galgaev/quran/dialog/DialogSoundVolume;
.super Landroidx/appcompat/app/AppCompatDialogFragment;
.source "DialogSoundVolume.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field public static final QURAN_ON_AUDIO:Ljava/lang/String; = "Audio_Quran"

.field public static final QURAN_VOLUME:Ljava/lang/String; = "volume_Quran"

.field public static final TAFSIR_ON_AUDIO:Ljava/lang/String; = "Audio_Tafsir"

.field public static final TAFSIR_VOLUME:Ljava/lang/String; = "volume_Tafsir"

.field public static final TRANSLATE_ON_AUDIO:Ljava/lang/String; = "Audio_Translate"

.field public static final TRANSLATE_VOLUME:Ljava/lang/String; = "volume_Perevod"

.field public static final VOLUME_SAW_IN:Ljava/lang/String; = "volume_OnOff_SAWin"

.field public static final VOLUME_SOFT_IN:Ljava/lang/String; = "volume_OnOff_SoftIn"


# instance fields
.field final LOG_TAG:Ljava/lang/String;

.field cbQuaran:Landroid/widget/CheckBox;

.field cbTafsir:Landroid/widget/CheckBox;

.field cbTranslate:Landroid/widget/CheckBox;

.field fPerevod:F

.field fQuran:F

.field fTrans:F

.field prishol_Ot:Ljava/lang/String;

.field sPref:Landroid/content/SharedPreferences;

.field sbQuran:Landroid/widget/SeekBar;

.field sbTafsir:Landroid/widget/SeekBar;

.field sbTranslate:Landroid/widget/SeekBar;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatDialogFragment;-><init>()V

    const-string v0, "myLogs"

    .line 26
    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->LOG_TAG:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 266
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatDialogFragment;->onCancel(Landroid/content/DialogInterface;)V

    const-string p1, "myLogs"

    const-string v0, "Dialog 1: onCancel"

    .line 267
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 243
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    .line 256
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSoundVolume;->dismiss()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 5

    .line 50
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSoundVolume;->getDialog()Landroid/app/Dialog;

    move-result-object p3

    const-string v0, "\u041c\u0438\u043a\u0448\u0435\u0440"

    invoke-virtual {p3, v0}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    const/4 p3, 0x0

    const v0, 0x7f0c0058

    .line 52
    invoke-virtual {p1, v0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 55
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSoundVolume;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    const-string v0, "otKogoPrishel"

    .line 56
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->prishol_Ot:Ljava/lang/String;

    .line 59
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSoundVolume;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->prishol_Ot:Ljava/lang/String;

    invoke-virtual {p2, v0, p3}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sPref:Landroid/content/SharedPreferences;

    const p2, 0x7f09028b

    .line 61
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/SeekBar;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sbQuran:Landroid/widget/SeekBar;

    .line 62
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sbQuran:Landroid/widget/SeekBar;

    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "Audio_Quran"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/SeekBar;->setEnabled(Z)V

    const p2, 0x7f090295

    .line 63
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/SeekBar;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sbTranslate:Landroid/widget/SeekBar;

    .line 64
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sbTranslate:Landroid/widget/SeekBar;

    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "Audio_Translate"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/SeekBar;->setEnabled(Z)V

    const p2, 0x7f090291

    .line 65
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/SeekBar;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sbTafsir:Landroid/widget/SeekBar;

    .line 66
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sbTafsir:Landroid/widget/SeekBar;

    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sPref:Landroid/content/SharedPreferences;

    const-string v4, "Audio_Tafsir"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/SeekBar;->setEnabled(Z)V

    const p2, 0x7f09008e

    .line 70
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CheckBox;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->cbQuaran:Landroid/widget/CheckBox;

    .line 71
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->cbQuaran:Landroid/widget/CheckBox;

    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    const p2, 0x7f090090

    .line 72
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CheckBox;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->cbTranslate:Landroid/widget/CheckBox;

    .line 73
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->cbTranslate:Landroid/widget/CheckBox;

    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    const p2, 0x7f09008f

    .line 74
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CheckBox;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->cbTafsir:Landroid/widget/CheckBox;

    .line 75
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->cbTafsir:Landroid/widget/CheckBox;

    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 78
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->prishol_Ot:Ljava/lang/String;

    const-string v0, "pref_Quran_VisualPlayer"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 79
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->cbTafsir:Landroid/widget/CheckBox;

    invoke-virtual {p2, p3}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 81
    :cond_0
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->cbQuaran:Landroid/widget/CheckBox;

    new-instance p3, Ling/galgaev/quran/dialog/DialogSoundVolume$1;

    invoke-direct {p3, p0}, Ling/galgaev/quran/dialog/DialogSoundVolume$1;-><init>(Ling/galgaev/quran/dialog/DialogSoundVolume;)V

    invoke-virtual {p2, p3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 99
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->cbTranslate:Landroid/widget/CheckBox;

    new-instance p3, Ling/galgaev/quran/dialog/DialogSoundVolume$2;

    invoke-direct {p3, p0}, Ling/galgaev/quran/dialog/DialogSoundVolume$2;-><init>(Ling/galgaev/quran/dialog/DialogSoundVolume;)V

    invoke-virtual {p2, p3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 119
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->cbTafsir:Landroid/widget/CheckBox;

    new-instance p3, Ling/galgaev/quran/dialog/DialogSoundVolume$3;

    invoke-direct {p3, p0}, Ling/galgaev/quran/dialog/DialogSoundVolume$3;-><init>(Ling/galgaev/quran/dialog/DialogSoundVolume;)V

    invoke-virtual {p2, p3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const p2, 0x7f09007f

    .line 137
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    .line 138
    invoke-virtual {p2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 142
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sPref:Landroid/content/SharedPreferences;

    const/high16 p3, 0x3f800000    # 1.0f

    const-string v0, "volume_Quran"

    invoke-interface {p2, v0, p3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p2

    iput p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->fQuran:F

    .line 143
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sPref:Landroid/content/SharedPreferences;

    const v0, 0x3f19999a    # 0.6f

    const-string v1, "volume_Tafsir"

    invoke-interface {p2, v1, v0}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p2

    iput p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->fTrans:F

    .line 144
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sPref:Landroid/content/SharedPreferences;

    const-string v0, "volume_Perevod"

    invoke-interface {p2, v0, p3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p2

    iput p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->fPerevod:F

    .line 146
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sbQuran:Landroid/widget/SeekBar;

    iget p3, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->fQuran:F

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float p3, p3, v0

    const/high16 v1, 0x41f00000    # 30.0f

    sub-float/2addr p3, v1

    float-to-int p3, p3

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 147
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sbTranslate:Landroid/widget/SeekBar;

    iget p3, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->fPerevod:F

    mul-float p3, p3, v0

    const/high16 v1, 0x41200000    # 10.0f

    sub-float/2addr p3, v1

    float-to-int p3, p3

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 148
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sbTafsir:Landroid/widget/SeekBar;

    iget p3, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->fTrans:F

    mul-float p3, p3, v0

    sub-float/2addr p3, v1

    float-to-int p3, p3

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 150
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sbQuran:Landroid/widget/SeekBar;

    new-instance p3, Ling/galgaev/quran/dialog/DialogSoundVolume$4;

    invoke-direct {p3, p0}, Ling/galgaev/quran/dialog/DialogSoundVolume$4;-><init>(Ling/galgaev/quran/dialog/DialogSoundVolume;)V

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 180
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sbTranslate:Landroid/widget/SeekBar;

    new-instance p3, Ling/galgaev/quran/dialog/DialogSoundVolume$5;

    invoke-direct {p3, p0}, Ling/galgaev/quran/dialog/DialogSoundVolume$5;-><init>(Ling/galgaev/quran/dialog/DialogSoundVolume;)V

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 209
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogSoundVolume;->sbTafsir:Landroid/widget/SeekBar;

    new-instance p3, Ling/galgaev/quran/dialog/DialogSoundVolume$6;

    invoke-direct {p3, p0}, Ling/galgaev/quran/dialog/DialogSoundVolume$6;-><init>(Ling/galgaev/quran/dialog/DialogSoundVolume;)V

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-object p1
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 261
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatDialogFragment;->onDismiss(Landroid/content/DialogInterface;)V

    return-void
.end method
