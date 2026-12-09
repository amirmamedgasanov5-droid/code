.class Ling/galgaev/quran/Q_VisualAya$Content$3;
.super Ljava/lang/Object;
.source "Q_VisualAya.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/Q_VisualAya$Content;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_VisualAya$Content;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_VisualAya$Content;)V
    .locals 0

    .line 2655
    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content$3;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2657
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content$3;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    iget-boolean v0, v0, Ling/galgaev/quran/Q_VisualAya;->isActivityResumed:Z

    if-nez v0, :cond_0

    return-void

    .line 2660
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content$3;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-static {v0}, Ling/galgaev/quran/Q_VisualAya$Content;->access$2100(Ling/galgaev/quran/Q_VisualAya$Content;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "myLogs"

    const-string v1, "Q_VisualAya ***********\u0421\u043a\u0440\u043e\u043b\u0438\u0442\u0441\u044f "

    .line 2661
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2663
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content$3;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    const/4 v1, 0x0

    iput v1, v0, Ling/galgaev/quran/Q_VisualAya$Content;->scrollChetchik:I

    .line 2665
    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya$Content;->mPlayerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    iget v0, v0, Ling/galgaev/quran/common/PlayQuran_Visual;->mediaPlayerState:I

    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content$3;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-object v1, v1, Ling/galgaev/quran/Q_VisualAya$Content;->mPlayerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 2666
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content$3;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-object v1, v0, Ling/galgaev/quran/Q_VisualAya$Content;->mPlayerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-virtual {v1}, Ling/galgaev/quran/common/PlayQuran_Visual;->getDurationAya()I

    move-result v1

    invoke-static {v0, v1}, Ling/galgaev/quran/Q_VisualAya$Content;->access$2202(Ling/galgaev/quran/Q_VisualAya$Content;I)I

    .line 2667
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content$3;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya$Content;->handlerAutoScroll:Landroid/os/Handler;

    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content$3;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-object v1, v1, Ling/galgaev/quran/Q_VisualAya$Content;->scrolling:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method
