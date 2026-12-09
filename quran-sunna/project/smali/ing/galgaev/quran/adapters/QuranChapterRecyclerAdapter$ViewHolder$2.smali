.class Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder$2;
.super Ljava/lang/Object;
.source "QuranChapterRecyclerAdapter.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;)V
    .locals 0

    .line 146
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 3

    .line 149
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->clickPeredast:Ling/galgaev/quran/intrface/MyAdapterClickListner;

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;

    iget-object v1, v1, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;

    iget-object v1, v1, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->allItems:Ljava/util/List;

    iget-object v2, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;

    invoke-virtual {v2}, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->getLayoutPosition()I

    move-result v2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Chapter_item;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/Chapter_item;->getPos_num()I

    move-result v1

    invoke-interface {v0, v1, p1}, Ling/galgaev/quran/intrface/MyAdapterClickListner;->longClick(ILandroid/view/View;)V

    const/4 p1, 0x0

    return p1
.end method
