.class Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder$1;
.super Ljava/lang/Object;
.source "QuranChapterAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;)V
    .locals 0

    .line 158
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 161
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/QuranChapterAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranChapterAdapter;->clickPeredast:Ling/galgaev/quran/intrface/MyAdapterClickListner;

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;

    invoke-virtual {v1}, Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;->getLayoutPosition()I

    move-result v1

    invoke-interface {v0, v1, p1}, Ling/galgaev/quran/intrface/MyAdapterClickListner;->simpleClick(ILandroid/view/View;)V

    return-void
.end method
