.class Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "QuranSelecTextAdapteRecyle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ViewHolder"
.end annotation


# instance fields
.field cb:Landroid/widget/CheckBox;

.field clickListener:Landroid/view/View$OnClickListener;

.field ivDelete:Landroid/widget/ImageView;

.field ivLoad:Landroid/widget/ImageView;

.field longClickListener:Landroid/view/View$OnLongClickListener;

.field name:Landroid/widget/TextView;

.field final synthetic this$0:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;Landroid/view/View;)V
    .locals 1

    .line 104
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->this$0:Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;

    .line 105
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 122
    new-instance p1, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder$1;

    invoke-direct {p1, p0}, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder$1;-><init>(Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;)V

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->clickListener:Landroid/view/View$OnClickListener;

    .line 157
    new-instance p1, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder$2;

    invoke-direct {p1, p0}, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder$2;-><init>(Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;)V

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->longClickListener:Landroid/view/View$OnLongClickListener;

    const p1, 0x7f090305

    .line 107
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->name:Landroid/widget/TextView;

    const p1, 0x7f0900a7

    .line 109
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->cb:Landroid/widget/CheckBox;

    .line 110
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->cb:Landroid/widget/CheckBox;

    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->clickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090175

    .line 111
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->ivLoad:Landroid/widget/ImageView;

    .line 112
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->ivLoad:Landroid/widget/ImageView;

    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->clickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090174

    .line 114
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->ivDelete:Landroid/widget/ImageView;

    .line 115
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->ivDelete:Landroid/widget/ImageView;

    iget-object p2, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->clickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
