.class Ling/galgaev/quran/adapters/QTxtPageObjectAdapter$2;
.super Ljava/lang/Object;
.source "QTxtPageObjectAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->modeList([Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;)V
    .locals 0

    .line 628
    iput-object p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter$2;->this$0:Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 632
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, ","

    .line 634
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    .line 635
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v0, v0, 0x1

    .line 636
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 638
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 639
    iget-object v2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter$2;->this$0:Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;

    invoke-static {v2}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->access$000(Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;)Landroid/content/Context;

    move-result-object v2

    const-class v3, Ling/galgaev/quran/Q_ListMiX;

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v2, "nomerSuri"

    .line 640
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "nomerAya"

    .line 641
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 642
    iget-object p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter$2;->this$0:Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;

    invoke-static {p1}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->access$000(Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
