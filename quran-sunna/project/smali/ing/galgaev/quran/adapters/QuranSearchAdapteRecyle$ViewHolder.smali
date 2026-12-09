.class Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "QuranSearchAdapteRecyle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ViewHolder"
.end annotation


# instance fields
.field name:Landroid/widget/TextView;

.field final synthetic this$0:Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;Landroid/view/View;)V
    .locals 1

    .line 88
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;->this$0:Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;

    .line 89
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    const v0, 0x7f090305

    .line 91
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;->name:Landroid/widget/TextView;

    .line 94
    new-instance v0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder$1;

    invoke-direct {v0, p0, p1}, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder$1;-><init>(Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 103
    new-instance v0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder$2;

    invoke-direct {v0, p0, p1}, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder$2;-><init>(Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method
