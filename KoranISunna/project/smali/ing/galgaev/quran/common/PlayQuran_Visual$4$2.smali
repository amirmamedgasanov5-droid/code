.class Ling/galgaev/quran/common/PlayQuran_Visual$4$2;
.super Ljava/lang/Object;
.source "PlayQuran_Visual.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/common/PlayQuran_Visual$4;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/common/PlayQuran_Visual$4;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/PlayQuran_Visual$4;)V
    .locals 0

    .line 516
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4$2;->this$1:Ling/galgaev/quran/common/PlayQuran_Visual$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 522
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x15

    if-lt p1, p2, :cond_0

    .line 523
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4$2;->this$1:Ling/galgaev/quran/common/PlayQuran_Visual$4;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {p1}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$1300(Ling/galgaev/quran/common/PlayQuran_Visual;)Landroid/media/projection/MediaProjectionManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/projection/MediaProjectionManager;->createScreenCaptureIntent()Landroid/content/Intent;

    move-result-object p1

    .line 524
    iget-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Visual$4$2;->this$1:Ling/galgaev/quran/common/PlayQuran_Visual$4;

    iget-object p2, p2, Ling/galgaev/quran/common/PlayQuran_Visual$4;->this$0:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-static {p2}, Ling/galgaev/quran/common/PlayQuran_Visual;->access$000(Ling/galgaev/quran/common/PlayQuran_Visual;)Landroid/content/Context;

    move-result-object p2

    check-cast p2, Landroid/app/Activity;

    const/16 v0, 0x65

    invoke-virtual {p2, p1, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    const-string p1, "myLogs"

    const-string p2, "\u0417\u0430\u043f\u0438\u0441\u044c \u043f\u043e\u0448\u043b\u0430 "

    .line 525
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
