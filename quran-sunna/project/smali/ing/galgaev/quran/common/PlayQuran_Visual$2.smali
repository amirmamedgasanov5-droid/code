.class Ling/galgaev/quran/common/PlayQuran_Visual$2;
.super Ljava/lang/Object;
.source "PlayQuran_Visual.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/PlayQuran_Visual;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/common/PlayQuran_Visual;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Visual;)V
    .locals 0

    .line 199
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 2

    .line 202
    new-instance p1, Landroid/util/DisplayMetrics;

    invoke-direct {p1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 203
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {v0}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$000(Ling/galgaev/quran/common/PlayQuran_Visual;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 204
    check-cast p2, Ling/galgaev/quran/service/RecordService$RecordBinder;

    .line 205
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-virtual {p2}, Ling/galgaev/quran/service/RecordService$RecordBinder;->getRecordService()Ling/galgaev/quran/service/RecordService;

    move-result-object p2

    invoke-static {v0, p2}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$102(Ling/galgaev/quran/common/PlayQuran_Visual;Ling/galgaev/quran/service/RecordService;)Ling/galgaev/quran/service/RecordService;

    .line 206
    iget-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Visual$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {p2}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$100(Ling/galgaev/quran/common/PlayQuran_Visual;)Ling/galgaev/quran/service/RecordService;

    move-result-object p2

    iget v0, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    invoke-virtual {p2, v0, v1, p1}, Ling/galgaev/quran/service/RecordService;->setConfig(III)V

    .line 207
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual;->btRecord:Landroid/widget/ImageView;

    iget-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Visual$2;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {p2}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$100(Ling/galgaev/quran/common/PlayQuran_Visual;)Ling/galgaev/quran/service/RecordService;

    move-result-object p2

    invoke-virtual {p2}, Ling/galgaev/quran/service/RecordService;->isRunning()Z

    move-result p2

    if-eqz p2, :cond_0

    const p2, 0x7f0801e6

    goto :goto_0

    :cond_0
    const p2, 0x7f0801e7

    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    const-string p1, "myLogs"

    const-string p2, "\u221f\u221f Record Service Connected"

    .line 211
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "\u221f\u221f Record Service Disonnected"

    .line 218
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
