.class Ling/galgaev/quran/Q_VisualAya$Content$4;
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

    .line 2673
    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya$Content$4;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 2677
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content$4;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    iget-boolean v0, v0, Ling/galgaev/quran/Q_VisualAya;->isActivityResumed:Z

    if-nez v0, :cond_0

    return-void

    .line 2680
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content$4;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya$Content;->mPlayerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-virtual {v0}, Ling/galgaev/quran/common/PlayQuran_Visual;->getAyaCurrentPos()I

    move-result v0

    mul-int/lit8 v1, v0, 0x64

    .line 2681
    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya$Content$4;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-static {v2}, Ling/galgaev/quran/Q_VisualAya$Content;->access$2200(Ling/galgaev/quran/Q_VisualAya$Content;)I

    move-result v2

    div-int/2addr v1, v2

    .line 2687
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " % \u043f\u0440\u043e\u0437\u0432\u0443\u0447\u0430\u043b  |\u0412\u044b\u0441\u043e\u0442\u0430 View - "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content$4;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    .line 2688
    invoke-static {v1}, Ling/galgaev/quran/Q_VisualAya$Content;->access$2300(Ling/galgaev/quran/Q_VisualAya$Content;)I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " |\u0414\u043b\u0438\u043d\u0430 \u0410\u044f\u0442\u0430 - "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content$4;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-static {v1}, Ling/galgaev/quran/Q_VisualAya$Content;->access$2200(Ling/galgaev/quran/Q_VisualAya$Content;)I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    .line 2687
    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2693
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content$4;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    iget v3, v1, Ling/galgaev/quran/Q_VisualAya$Content;->scrollChetchik:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    iput v3, v1, Ling/galgaev/quran/Q_VisualAya$Content;->scrollChetchik:I

    .line 2694
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Q_VisualAya Chetchik \u041c\u0435\u0434\u043e\u0442\u0430 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ling/galgaev/quran/Q_VisualAya$Content$4;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    iget v3, v3, Ling/galgaev/quran/Q_VisualAya$Content;->scrollChetchik:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2697
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content$4;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v4}, Ling/galgaev/quran/Q_VisualAya$Content;->scrollBy(II)V

    .line 2700
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content$4;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-static {v1}, Ling/galgaev/quran/Q_VisualAya$Content;->access$2200(Ling/galgaev/quran/Q_VisualAya$Content;)I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 2702
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya$Content$4;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-static {v0}, Ling/galgaev/quran/Q_VisualAya$Content;->access$2200(Ling/galgaev/quran/Q_VisualAya$Content;)I

    move-result v0

    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content$4;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-static {v1}, Ling/galgaev/quran/Q_VisualAya$Content;->access$2400(Ling/galgaev/quran/Q_VisualAya$Content;)I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content$4;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-static {v1}, Ling/galgaev/quran/Q_VisualAya$Content;->access$2300(Ling/galgaev/quran/Q_VisualAya$Content;)I

    move-result v1

    iget-object v3, p0, Ling/galgaev/quran/Q_VisualAya$Content$4;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-object v3, v3, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-static {v3}, Ling/galgaev/quran/Q_VisualAya;->access$1600(Ling/galgaev/quran/Q_VisualAya;)I

    move-result v3

    sub-int/2addr v1, v3

    div-int/2addr v0, v1

    .line 2703
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Q_VisualAya \u0416\u0434\u0435\u043c \u043c\u0438\u043b\u0438\u0441\u0435\u043a  "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2707
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content$4;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-object v1, v1, Ling/galgaev/quran/Q_VisualAya$Content;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    iget-boolean v1, v1, Ling/galgaev/quran/Q_VisualAya;->isActivityResumed:Z

    if-nez v1, :cond_1

    return-void

    .line 2710
    :cond_1
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya$Content$4;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-object v1, v1, Ling/galgaev/quran/Q_VisualAya$Content;->handlerAutoScroll:Landroid/os/Handler;

    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya$Content$4;->this$0:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-object v2, v2, Ling/galgaev/quran/Q_VisualAya$Content;->scrolling:Ljava/lang/Runnable;

    add-int/lit8 v0, v0, -0x3

    int-to-long v3, v0

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    return-void
.end method
