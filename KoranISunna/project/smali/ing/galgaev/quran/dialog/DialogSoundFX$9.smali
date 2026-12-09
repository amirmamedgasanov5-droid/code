.class Ling/galgaev/quran/dialog/DialogSoundFX$9;
.super Ljava/lang/Object;
.source "DialogSoundFX.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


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

    .line 376
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$9;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 382
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, " FX_VIRTUALIZER_STRENGTH "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "myLogs"

    invoke-static {p3, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 383
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$9;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iput p2, p1, Ling/galgaev/quran/dialog/DialogSoundFX;->virtu_strength:I

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2

    .line 393
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$9;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogSoundFX;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 394
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundFX$9;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogSoundFX;->fx_virtualizer_strength_univers:Ljava/lang/String;

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundFX$9;->this$0:Ling/galgaev/quran/dialog/DialogSoundFX;

    iget v1, v1, Ling/galgaev/quran/dialog/DialogSoundFX;->virtu_strength:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 395
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
