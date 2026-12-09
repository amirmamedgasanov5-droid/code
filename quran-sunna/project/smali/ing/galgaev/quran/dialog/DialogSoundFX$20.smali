.class Ling/galgaev/quran/dialog/DialogSoundFX$20;
.super Ljava/lang/Object;
.source "DialogSoundFX.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/DialogSoundFX;->setupEqualizerFxAndUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

.field final synthetic val$band:S


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/DialogSoundFX;S)V
    .locals 0

    .line 764
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$20;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iput-short p2, p0, Ling/galgaev/quran/dialog/DialogSoundFX$20;->val$band:S

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    .line 767
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$20;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iput p2, p1, Ling/galgaev/quran/dialog/DialogSoundFX;->newValue:I

    .line 769
    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 771
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-short p3, p0, Ling/galgaev/quran/dialog/DialogSoundFX$20;->val$band:S

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, "_band_freq_"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Ling/galgaev/quran/dialog/DialogSoundFX$20;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    invoke-static {p3}, Ling/galgaev/quran/dialog/DialogSoundFX;->access$000(Ling/galgaev/quran/dialog/DialogSoundFX;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object p3, p0, Ling/galgaev/quran/dialog/DialogSoundFX$20;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iget p3, p3, Ling/galgaev/quran/dialog/DialogSoundFX;->newValue:I

    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundFX$20;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iget-short v0, v0, Ling/galgaev/quran/dialog/DialogSoundFX;->minEQLevel:S

    add-int/2addr p3, v0

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 772
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method
