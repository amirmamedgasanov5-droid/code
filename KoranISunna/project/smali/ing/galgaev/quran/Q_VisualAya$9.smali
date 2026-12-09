.class Ling/galgaev/quran/Q_VisualAya$9;
.super Ljava/lang/Object;
.source "Q_VisualAya.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_VisualAya;->ShowDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_VisualAya;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_VisualAya;)V
    .locals 0

    .line 1115
    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya$9;->this$0:Ling/galgaev/quran/Q_VisualAya;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    int-to-float p1, p2

    const/high16 p3, 0x42c80000    # 100.0f

    div-float/2addr p1, p3

    .line 1120
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "vol "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "myLogs"

    invoke-static {v0, p3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1121
    iget-object p3, p0, Ling/galgaev/quran/Q_VisualAya$9;->this$0:Ling/galgaev/quran/Q_VisualAya;

    invoke-static {p3}, Ling/galgaev/quran/Q_VisualAya;->access$500(Ling/galgaev/quran/Q_VisualAya;)Landroid/media/MediaPlayer;

    move-result-object p3

    if-eqz p3, :cond_0

    .line 1122
    iget-object p3, p0, Ling/galgaev/quran/Q_VisualAya$9;->this$0:Ling/galgaev/quran/Q_VisualAya;

    invoke-static {p3}, Ling/galgaev/quran/Q_VisualAya;->access$500(Ling/galgaev/quran/Q_VisualAya;)Landroid/media/MediaPlayer;

    move-result-object p3

    invoke-virtual {p3, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 1124
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya$9;->this$0:Ling/galgaev/quran/Q_VisualAya;

    iget-object p1, p1, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p3, "audio_back_vol"

    invoke-interface {p1, p3, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1125
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya$9;->this$0:Ling/galgaev/quran/Q_VisualAya;

    invoke-static {p1, p2}, Ling/galgaev/quran/Q_VisualAya;->access$602(Ling/galgaev/quran/Q_VisualAya;I)I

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
