.class Ling/galgaev/quran/Q_Naizust$10;
.super Ljava/lang/Object;
.source "Q_Naizust.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_Naizust;->changeVisualCounter(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_Naizust;

.field final synthetic val$posElement:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_Naizust;I)V
    .locals 0

    .line 1441
    iput-object p1, p0, Ling/galgaev/quran/Q_Naizust$10;->this$0:Ling/galgaev/quran/Q_Naizust;

    iput p2, p0, Ling/galgaev/quran/Q_Naizust$10;->val$posElement:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1446
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust$10;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {v0}, Ling/galgaev/quran/Q_Naizust;->access$500(Ling/galgaev/quran/Q_Naizust;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v0

    .line 1450
    iget v1, p0, Ling/galgaev/quran/Q_Naizust$10;->val$posElement:I

    sub-int/2addr v1, v0

    .line 1453
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust$10;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {v0}, Ling/galgaev/quran/Q_Naizust;->access$500(Ling/galgaev/quran/Q_Naizust;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getChildCount()I

    move-result v0

    if-ltz v1, :cond_1

    if-lt v1, v0, :cond_0

    goto :goto_0

    .line 1462
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust$10;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {v0}, Ling/galgaev/quran/Q_Naizust;->access$500(Ling/galgaev/quran/Q_Naizust;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090348

    .line 1465
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 1467
    iget-object v1, p0, Ling/galgaev/quran/Q_Naizust$10;->this$0:Ling/galgaev/quran/Q_Naizust;

    iget v2, p0, Ling/galgaev/quran/Q_Naizust$10;->val$posElement:I

    invoke-virtual {v1, v0, v2}, Ling/galgaev/quran/Q_Naizust;->setCounterInTextView(Landroid/widget/TextView;I)V

    return-void

    :cond_1
    :goto_0
    const-string v0, "myLogs"

    const-string v1, "\u041d\u0443\u0436\u043d\u0430\u044f \u043f\u043e\u0437\u0438\u0446\u0438\u044f (Visual), \u0432\u043d\u0435 \u0432\u0438\u0434\u0438\u043c\u043e\u0441\u0442\u0438 \u044d\u043a\u0440\u0430\u043d\u0430."

    .line 1458
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
