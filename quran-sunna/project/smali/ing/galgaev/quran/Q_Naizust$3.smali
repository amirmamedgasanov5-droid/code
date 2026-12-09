.class Ling/galgaev/quran/Q_Naizust$3;
.super Ljava/lang/Object;
.source "Q_Naizust.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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

    .line 732
    iput-object p1, p0, Ling/galgaev/quran/Q_Naizust$3;->this$0:Ling/galgaev/quran/Q_Naizust;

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

    .line 739
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust$3;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {p1}, Ling/galgaev/quran/Q_Naizust;->access$100(Ling/galgaev/quran/Q_Naizust;)Ling/galgaev/quran/intrface/PlayerZubriFace;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 740
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust$3;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {p1}, Ling/galgaev/quran/Q_Naizust;->access$100(Ling/galgaev/quran/Q_Naizust;)Ling/galgaev/quran/intrface/PlayerZubriFace;

    move-result-object p1

    iget-object p2, p0, Ling/galgaev/quran/Q_Naizust$3;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {p2}, Ling/galgaev/quran/Q_Naizust;->access$200(Ling/galgaev/quran/Q_Naizust;)I

    move-result p2

    invoke-interface {p1, p2, p3}, Ling/galgaev/quran/intrface/PlayerZubriFace;->listItemClicked(II)V

    goto :goto_0

    .line 742
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust$3;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-virtual {p1}, Ling/galgaev/quran/Q_Naizust;->getNewPlayer()Ling/galgaev/quran/intrface/PlayerZubriFace;

    move-result-object p2

    invoke-static {p1, p2}, Ling/galgaev/quran/Q_Naizust;->access$102(Ling/galgaev/quran/Q_Naizust;Ling/galgaev/quran/intrface/PlayerZubriFace;)Ling/galgaev/quran/intrface/PlayerZubriFace;

    :goto_0
    return-void
.end method
