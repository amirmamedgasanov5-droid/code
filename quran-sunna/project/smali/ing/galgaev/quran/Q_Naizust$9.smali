.class Ling/galgaev/quran/Q_Naizust$9;
.super Ljava/lang/Object;
.source "Q_Naizust.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_Naizust;->removeColorListItem(ILandroid/text/SpannableStringBuilder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/Q_Naizust;

.field final synthetic val$posElement:I

.field final synthetic val$spanText:Landroid/text/SpannableStringBuilder;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_Naizust;ILandroid/text/SpannableStringBuilder;)V
    .locals 0

    .line 1367
    iput-object p1, p0, Ling/galgaev/quran/Q_Naizust$9;->this$0:Ling/galgaev/quran/Q_Naizust;

    iput p2, p0, Ling/galgaev/quran/Q_Naizust$9;->val$posElement:I

    iput-object p3, p0, Ling/galgaev/quran/Q_Naizust$9;->val$spanText:Landroid/text/SpannableStringBuilder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1372
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust$9;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {v0}, Ling/galgaev/quran/Q_Naizust;->access$500(Ling/galgaev/quran/Q_Naizust;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v0

    .line 1376
    iget v1, p0, Ling/galgaev/quran/Q_Naizust$9;->val$posElement:I

    sub-int/2addr v1, v0

    .line 1379
    iget-object v2, p0, Ling/galgaev/quran/Q_Naizust$9;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {v2}, Ling/galgaev/quran/Q_Naizust;->access$500(Ling/galgaev/quran/Q_Naizust;)Landroid/widget/ListView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/ListView;->getChildCount()I

    move-result v2

    if-ltz v1, :cond_4

    if-lt v1, v2, :cond_0

    goto :goto_2

    .line 1387
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/Q_Naizust$9;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {v1}, Ling/galgaev/quran/Q_Naizust;->access$1100(Ling/galgaev/quran/Q_Naizust;)I

    move-result v1

    sub-int/2addr v1, v0

    const/4 v0, 0x1

    const/4 v3, 0x0

    if-ltz v1, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_0
    if-ge v1, v2, :cond_2

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    and-int/2addr v0, v4

    if-eqz v0, :cond_3

    .line 1391
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust$9;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {v0}, Ling/galgaev/quran/Q_Naizust;->access$500(Ling/galgaev/quran/Q_Naizust;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 1393
    sget v1, Ling/galgaev/quran/Q_Naizust;->NONE_SELECTED:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1399
    iget-object v1, p0, Ling/galgaev/quran/Q_Naizust$9;->val$spanText:Landroid/text/SpannableStringBuilder;

    if-eqz v1, :cond_3

    const v1, 0x7f09033a

    .line 1400
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mta/tehreer/widget/TLabel;

    .line 1401
    iget-object v1, p0, Ling/galgaev/quran/Q_Naizust$9;->val$spanText:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0, v1}, Lcom/mta/tehreer/widget/TLabel;->setSpanned(Landroid/text/Spanned;)V

    :cond_3
    return-void

    :cond_4
    :goto_2
    const-string v0, "myLogs"

    const-string v1, "\u041d\u0443\u0436\u043d\u0430\u044f \u043f\u043e\u0437\u0438\u0446\u0438\u044f, \u0432\u043d\u0435 \u0432\u0438\u0434\u0438\u043c\u043e\u0441\u0442\u0438 \u044d\u043a\u0440\u0430\u043d\u0430."

    .line 1383
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
