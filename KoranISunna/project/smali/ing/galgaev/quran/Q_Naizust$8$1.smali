.class Ling/galgaev/quran/Q_Naizust$8$1;
.super Ljava/lang/Object;
.source "Q_Naizust.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/Q_Naizust$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/Q_Naizust$8;


# direct methods
.method constructor <init>(Ling/galgaev/quran/Q_Naizust$8;)V
    .locals 0

    .line 1346
    iput-object p1, p0, Ling/galgaev/quran/Q_Naizust$8$1;->this$1:Ling/galgaev/quran/Q_Naizust$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1350
    iget-object v0, p0, Ling/galgaev/quran/Q_Naizust$8$1;->this$1:Ling/galgaev/quran/Q_Naizust$8;

    iget-object v0, v0, Ling/galgaev/quran/Q_Naizust$8;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {v0}, Ling/galgaev/quran/Q_Naizust;->access$500(Ling/galgaev/quran/Q_Naizust;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 1353
    iget-object v2, p0, Ling/galgaev/quran/Q_Naizust$8$1;->this$1:Ling/galgaev/quran/Q_Naizust$8;

    iget-object v2, v2, Ling/galgaev/quran/Q_Naizust$8;->this$0:Ling/galgaev/quran/Q_Naizust;

    invoke-static {v2}, Ling/galgaev/quran/Q_Naizust;->access$500(Ling/galgaev/quran/Q_Naizust;)Landroid/widget/ListView;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1354
    sget v3, Ling/galgaev/quran/Q_Naizust;->NONE_SELECTED:I

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
