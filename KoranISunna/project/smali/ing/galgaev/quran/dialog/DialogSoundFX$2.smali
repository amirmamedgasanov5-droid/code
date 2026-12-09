.class Ling/galgaev/quran/dialog/DialogSoundFX$2;
.super Ljava/lang/Object;
.source "DialogSoundFX.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/DialogSoundFX;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/dialog/DialogSoundFX;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/DialogSoundFX;)V
    .locals 0

    .line 183
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 186
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    const-string v0, "Translate"

    invoke-static {p1, v0}, Ling/galgaev/quran/dialog/DialogSoundFX;->access$002(Ling/galgaev/quran/dialog/DialogSoundFX;Ljava/lang/String;)Ljava/lang/String;

    .line 187
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    const-string v1, "Virtualizer_OnOff_Translate"

    iput-object v1, p1, Ling/galgaev/quran/dialog/DialogSoundFX;->fx_virtualizer_on_off_univers:Ljava/lang/String;

    const-string v2, "Virtualizer_Strength_Translate"

    .line 188
    iput-object v2, p1, Ling/galgaev/quran/dialog/DialogSoundFX;->fx_virtualizer_strength_univers:Ljava/lang/String;

    const-string v3, "Equalizer_OnOff_Translate"

    .line 190
    iput-object v3, p1, Ling/galgaev/quran/dialog/DialogSoundFX;->fx_equalizer_on_off_univers:Ljava/lang/String;

    .line 191
    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogSoundFX;->cbEqualizerCommon:Landroid/widget/CheckBox;

    iget-object v4, p0, Ling/galgaev/quran/dialog/DialogSoundFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iget-object v4, v4, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    const/4 v5, 0x0

    invoke-interface {v4, v3, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {p1, v3}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 193
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogSoundFX;->cbVirtuCommon:Landroid/widget/CheckBox;

    iget-object v3, p0, Ling/galgaev/quran/dialog/DialogSoundFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iget-object v3, v3, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v3, v1, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 194
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogSoundFX;->sbVirtuStrength:Landroid/widget/SeekBar;

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundFX;->VRTL_DEF_VALUES:[I

    aget v3, v3, v5

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 196
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    invoke-static {p1}, Ling/galgaev/quran/dialog/DialogSoundFX;->access$100(Ling/galgaev/quran/dialog/DialogSoundFX;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 198
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iget-short p1, p1, Ling/galgaev/quran/dialog/DialogSoundFX;->bands:S

    if-ge v5, p1, :cond_0

    .line 200
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogSoundFX;->seekArray:Ljava/util/ArrayList;

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "_band_freq_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Ling/galgaev/quran/dialog/DialogSoundFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iget-object v3, v3, Ling/galgaev/quran/dialog/DialogSoundFX;->mEqualizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {v3, v5}, Landroid/media/audiofx/Equalizer;->getBandLevel(S)S

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogSoundFX$2;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iget-short v2, v2, Ling/galgaev/quran/dialog/DialogSoundFX;->minEQLevel:S

    sub-int/2addr v1, v2

    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    add-int/lit8 v5, v5, 0x1

    int-to-short v5, v5

    goto :goto_0

    :cond_0
    return-void
.end method
