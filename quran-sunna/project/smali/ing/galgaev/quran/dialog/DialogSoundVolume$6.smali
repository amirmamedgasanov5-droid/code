.class Ling/galgaev/quran/dialog/DialogSoundVolume$6;
.super Ljava/lang/Object;
.source "DialogSoundVolume.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/dialog/DialogSoundVolume;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/dialog/DialogSoundVolume;


# direct methods
.method constructor <init>(Ling/galgaev/quran/dialog/DialogSoundVolume;)V
    .locals 0

    .line 209
    iput-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundVolume$6;->this$0:Ling/galgaev/quran/dialog/DialogSoundVolume;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    add-int/lit8 p2, p2, 0xa

    .line 217
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, " VOLUME Tafsir "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-float p3, p2

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p3, v0

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, " size "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "myLogs"

    invoke-static {p2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundVolume$6;->this$0:Ling/galgaev/quran/dialog/DialogSoundVolume;

    iput p3, p1, Ling/galgaev/quran/dialog/DialogSoundVolume;->fTrans:F

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2

    .line 229
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogSoundVolume$6;->this$0:Ling/galgaev/quran/dialog/DialogSoundVolume;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogSoundVolume;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 230
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundVolume$6;->this$0:Ling/galgaev/quran/dialog/DialogSoundVolume;

    iget v0, v0, Ling/galgaev/quran/dialog/DialogSoundVolume;->fTrans:F

    const-string v1, "volume_Tafsir"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 231
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method
