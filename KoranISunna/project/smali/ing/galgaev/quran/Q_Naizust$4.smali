.class Ling/galgaev/quran/Q_Naizust$4;
.super Ljava/lang/Object;
.source "Q_Naizust.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/Q_Naizust;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_Naizust;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_Naizust;)V
    .locals 0

    .line 747
    iput-object p1, p0, Ling/galgaev/quran/Q_Naizust$4;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    .line 752
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u0414\u043e\u0433\u0430\u044f \u041f\u043e\u0437\u0438\u0446\u0438\u044f= "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "   ID = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "myLogs"

    invoke-static {p2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 753
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust$4;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {p1}, Ling/galgaev/quran/Q_Naizust;->access$100(Ling/galgaev/quran/Q_Naizust;)Ling/galgaev/quran/intrface/PlayerZubriFace;

    move-result-object p1

    iget-object p2, p0, Ling/galgaev/quran/Q_Naizust$4;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {p2}, Ling/galgaev/quran/Q_Naizust;->access$200(Ling/galgaev/quran/Q_Naizust;)I

    move-result p2

    invoke-interface {p1, p2, p3}, Ling/galgaev/quran/intrface/PlayerZubriFace;->listItemLongClicked(II)V

    const/4 p1, 0x1

    return p1
.end method
