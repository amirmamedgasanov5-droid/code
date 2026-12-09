.class Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder$1;
.super Ljava/lang/Object;
.source "NamesChapterAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;)V
    .locals 0

    .line 101
    iput-object p1, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 104
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 105
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/NamesChapterAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->ctx:Landroid/content/Context;

    const-class v1, Ling/galgaev/quran/activity/Names_Activity;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 106
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/NamesChapterAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->pageCorector:[I

    iget-object v1, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;

    iget-object v1, v1, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/NamesChapterAdapter;

    iget-object v1, v1, Ling/galgaev/quran/adapters/NamesChapterAdapter;->allItems:Ljava/util/List;

    iget-object v2, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;

    invoke-virtual {v2}, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->getLayoutPosition()I

    move-result v2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Chapter_item;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/Chapter_item;->getPos_num()I

    move-result v1

    aget v0, v0, v1

    add-int/lit8 v0, v0, -0x1

    const-string v1, "page"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 107
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/NamesChapterAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
