.class Ling/galgaev/quran/Q_Naizust$7$1;
.super Ljava/lang/Object;
.source "Q_Naizust.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_Naizust$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/Q_Naizust$7;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_Naizust$7;)V
    .locals 0

    .line 1303
    iput-object p1, p0, Ling/galgaev/quran/Q_Naizust$7$1;->this$1:Ling/galgaev/quran/Q_Naizust$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1308
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust$7$1;->this$1:Ling/galgaev/quran/Q_Naizust$7;

    iget-object v0, v0, Ling/galgaev/quran/Q_Naizust$7;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {v0}, Ling/galgaev/quran/Q_Naizust;->access$500(Ling/galgaev/quran/Q_Naizust;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v0

    .line 1312
    iget-object v1, p0, Ling/galgaev/quran/Q_Naizust$7$1;->this$1:Ling/galgaev/quran/Q_Naizust$7;

    iget v1, v1, Ling/galgaev/quran/Q_Naizust$7;->val$posElement:I

    sub-int/2addr v1, v0

    .line 1315
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust$7$1;->this$1:Ling/galgaev/quran/Q_Naizust$7;

    iget-object v0, v0, Ling/galgaev/quran/Q_Naizust$7;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {v0}, Ling/galgaev/quran/Q_Naizust;->access$500(Ling/galgaev/quran/Q_Naizust;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getChildCount()I

    move-result v0

    .line 1318
    iget-object v2, p0, Ling/galgaev/quran/Q_Naizust$7$1;->this$1:Ling/galgaev/quran/Q_Naizust$7;

    iget-object v2, v2, Ling/galgaev/quran/Q_Naizust$7;->this$0:Ling/galgaev/quran/Q_Naizust;

    iget-object v3, p0, Ling/galgaev/quran/Q_Naizust$7$1;->this$1:Ling/galgaev/quran/Q_Naizust$7;

    iget v3, v3, Ling/galgaev/quran/Q_Naizust$7;->val$posElement:I

    invoke-static {v2, v3}, Ling/galgaev/quran/Q_Naizust;->access$1102(Ling/galgaev/quran/Q_Naizust;I)I

    if-ltz v1, :cond_1

    if-lt v1, v0, :cond_0

    goto :goto_0

    .line 1326
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust$7$1;->this$1:Ling/galgaev/quran/Q_Naizust$7;

    iget-object v0, v0, Ling/galgaev/quran/Q_Naizust$7;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {v0}, Ling/galgaev/quran/Q_Naizust;->access$500(Ling/galgaev/quran/Q_Naizust;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 1329
    sget v1, Ling/galgaev/quran/Q_Naizust;->SELECTED:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    return-void

    :cond_1
    :goto_0
    const-string v0, "myLogs"

    const-string v1, "\u041d\u0443\u0436\u043d\u0430\u044f \u043f\u043e\u0437\u0438\u0446\u0438\u044f, \u0432\u043d\u0435 \u0432\u0438\u0434\u0438\u043c\u043e\u0441\u0442\u0438 \u044d\u043a\u0440\u0430\u043d\u0430."

    .line 1322
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
