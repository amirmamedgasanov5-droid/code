.class Ling/galgaev/quran/adapters/HintAdapterLv$2;
.super Ljava/lang/Object;
.source "HintAdapterLv.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/HintAdapterLv;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/HintAdapterLv;

.field final synthetic val$ayaPos:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/HintAdapterLv;I)V
    .locals 0

    .line 98
    iput-object p1, p0, Ling/galgaev/quran/adapters/HintAdapterLv$2;->this$0:Ling/galgaev/quran/adapters/HintAdapterLv;

    iput p2, p0, Ling/galgaev/quran/adapters/HintAdapterLv$2;->val$ayaPos:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 101
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 102
    iget-object v0, p0, Ling/galgaev/quran/adapters/HintAdapterLv$2;->this$0:Ling/galgaev/quran/adapters/HintAdapterLv;

    invoke-static {v0}, Ling/galgaev/quran/adapters/HintAdapterLv;->access$400(Ling/galgaev/quran/adapters/HintAdapterLv;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Ling/galgaev/quran/activity/BookmarkDlg_Activity;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 103
    iget-object v0, p0, Ling/galgaev/quran/adapters/HintAdapterLv$2;->this$0:Ling/galgaev/quran/adapters/HintAdapterLv;

    invoke-static {v0}, Ling/galgaev/quran/adapters/HintAdapterLv;->access$000(Ling/galgaev/quran/adapters/HintAdapterLv;)I

    move-result v0

    const-string v1, "nomerSuri"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 104
    iget v0, p0, Ling/galgaev/quran/adapters/HintAdapterLv$2;->val$ayaPos:I

    add-int/lit8 v0, v0, 0x1

    const-string v1, "nomerAya"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 105
    iget-object v0, p0, Ling/galgaev/quran/adapters/HintAdapterLv$2;->this$0:Ling/galgaev/quran/adapters/HintAdapterLv;

    invoke-static {v0}, Ling/galgaev/quran/adapters/HintAdapterLv;->access$400(Ling/galgaev/quran/adapters/HintAdapterLv;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
