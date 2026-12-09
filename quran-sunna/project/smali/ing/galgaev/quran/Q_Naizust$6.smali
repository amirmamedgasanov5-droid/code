.class Ling/galgaev/quran/Q_Naizust$6;
.super Ljava/lang/Object;
.source "Q_Naizust.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_Naizust;->onScrollStateChanged(Landroid/widget/AbsListView;I)V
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

    .line 1042
    iput-object p1, p0, Ling/galgaev/quran/Q_Naizust$6;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 1047
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust$6;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-static {p1, v0}, Ling/galgaev/quran/Q_Naizust;->access$602(Ling/galgaev/quran/Q_Naizust;F)F

    .line 1051
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust$6;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {p1}, Ling/galgaev/quran/Q_Naizust;->access$700(Ling/galgaev/quran/Q_Naizust;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust$6;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {p1}, Ling/galgaev/quran/Q_Naizust;->access$800(Ling/galgaev/quran/Q_Naizust;)F

    move-result p1

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float p1, p1, v1

    if-nez p1, :cond_0

    .line 1052
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust$6;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {p1}, Ling/galgaev/quran/Q_Naizust;->access$600(Ling/galgaev/quran/Q_Naizust;)F

    move-result v1

    invoke-static {p1, v1}, Ling/galgaev/quran/Q_Naizust;->access$802(Ling/galgaev/quran/Q_Naizust;F)F

    .line 1053
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust$6;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {p1}, Ling/galgaev/quran/Q_Naizust;->access$600(Ling/galgaev/quran/Q_Naizust;)F

    move-result v1

    iput v1, p1, Ling/galgaev/quran/Q_Naizust;->lis:F

    .line 1054
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust$6;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {p1, v0}, Ling/galgaev/quran/Q_Naizust;->access$702(Ling/galgaev/quran/Q_Naizust;Z)Z

    .line 1058
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_3

    const/4 p2, 0x2

    if-eq p1, p2, :cond_1

    goto :goto_0

    .line 1102
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust$6;->this$0:Ling/galgaev/quran/Q_Naizust;

    iget p1, p1, Ling/galgaev/quran/Q_Naizust;->lis:F

    iget-object p2, p0, Ling/galgaev/quran/Q_Naizust$6;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {p2}, Ling/galgaev/quran/Q_Naizust;->access$600(Ling/galgaev/quran/Q_Naizust;)F

    move-result p2

    const/high16 v1, 0x42480000    # 50.0f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_2

    .line 1108
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust$6;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {p1}, Ling/galgaev/quran/Q_Naizust;->access$800(Ling/galgaev/quran/Q_Naizust;)F

    move-result p1

    sub-float/2addr p1, v1

    iget-object p2, p0, Ling/galgaev/quran/Q_Naizust$6;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {p2}, Ling/galgaev/quran/Q_Naizust;->access$600(Ling/galgaev/quran/Q_Naizust;)F

    move-result p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_4

    .line 1109
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust$6;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {p1}, Ling/galgaev/quran/Q_Naizust;->access$900(Ling/galgaev/quran/Q_Naizust;)V

    goto :goto_0

    .line 1119
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust$6;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {p1}, Ling/galgaev/quran/Q_Naizust;->access$800(Ling/galgaev/quran/Q_Naizust;)F

    move-result p1

    add-float/2addr p1, v1

    iget-object p2, p0, Ling/galgaev/quran/Q_Naizust$6;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {p2}, Ling/galgaev/quran/Q_Naizust;->access$600(Ling/galgaev/quran/Q_Naizust;)F

    move-result p2

    cmpg-float p1, p1, p2

    if-gez p1, :cond_4

    .line 1120
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust$6;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {p1}, Ling/galgaev/quran/Q_Naizust;->access$1000(Ling/galgaev/quran/Q_Naizust;)V

    goto :goto_0

    .line 1094
    :cond_3
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust$6;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {p1}, Ling/galgaev/quran/Q_Naizust;->access$600(Ling/galgaev/quran/Q_Naizust;)F

    move-result p2

    iput p2, p1, Ling/galgaev/quran/Q_Naizust;->lis:F

    .line 1095
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust$6;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {p1}, Ling/galgaev/quran/Q_Naizust;->access$600(Ling/galgaev/quran/Q_Naizust;)F

    move-result p2

    invoke-static {p1, p2}, Ling/galgaev/quran/Q_Naizust;->access$802(Ling/galgaev/quran/Q_Naizust;F)F

    .line 1129
    :cond_4
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/Q_Naizust$6;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {p1}, Ling/galgaev/quran/Q_Naizust;->access$600(Ling/galgaev/quran/Q_Naizust;)F

    move-result p2

    iput p2, p1, Ling/galgaev/quran/Q_Naizust;->lis:F

    return v0
.end method
