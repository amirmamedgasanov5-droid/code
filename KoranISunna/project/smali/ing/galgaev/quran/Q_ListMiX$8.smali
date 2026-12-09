.class Ling/galgaev/quran/Q_ListMiX$8;
.super Ljava/lang/Object;
.source "Q_ListMiX.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/Q_ListMiX;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_ListMiX;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_ListMiX;)V
    .locals 0

    .line 1582
    iput-object p1, p0, Ling/galgaev/quran/Q_ListMiX$8;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 1587
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u041a\u043e\u0440\u043e\u0442\u043a\u0430\u044f \u041f\u043e\u0437\u0438\u0446\u0438\u044f= "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "   ID = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "myLogs"

    invoke-static {p2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1589
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX$8;->this$0:Ling/galgaev/quran/Q_ListMiX;

    invoke-static {p1}, Ling/galgaev/quran/Q_ListMiX;->access$2600(Ling/galgaev/quran/Q_ListMiX;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX$8;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget-boolean p1, p1, Ling/galgaev/quran/Q_ListMiX;->isFastDoubleTap:Z

    if-nez p1, :cond_0

    .line 1590
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX$8;->this$0:Ling/galgaev/quran/Q_ListMiX;

    iget p2, p1, Ling/galgaev/quran/Q_ListMiX;->nomerSuriInt:I

    invoke-virtual {p1, p2, p3}, Ling/galgaev/quran/Q_ListMiX;->showOther(II)V

    .line 1593
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/Q_ListMiX$8;->this$0:Ling/galgaev/quran/Q_ListMiX;

    const/4 p2, 0x1

    iput-boolean p2, p1, Ling/galgaev/quran/Q_ListMiX;->isFastDoubleTap:Z

    .line 1594
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance p2, Ling/galgaev/quran/Q_ListMiX$8$1;

    invoke-direct {p2, p0}, Ling/galgaev/quran/Q_ListMiX$8$1;-><init>(Ling/galgaev/quran/Q_ListMiX$8;)V

    const-wide/16 p3, 0x7d0

    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
