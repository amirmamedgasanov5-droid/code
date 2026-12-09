.class Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "NiceReadListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/NiceReadListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ViewHolder"
.end annotation


# instance fields
.field clickListener:Landroid/view/View$OnClickListener;

.field longClickListener:Landroid/view/View$OnLongClickListener;

.field textChapShort:Landroid/widget/TextView;

.field textNumber:Landroid/widget/TextView;

.field final synthetic this$0:Ling/galgaev/quran/adapters/NiceReadListAdapter;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/adapters/NiceReadListAdapter;Landroid/view/View;)V
    .locals 2

    .line 84
    iput-object p1, p0, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/NiceReadListAdapter;

    .line 85
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 97
    new-instance v0, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder$1;-><init>(Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;->clickListener:Landroid/view/View$OnClickListener;

    .line 104
    new-instance v0, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder$2;-><init>(Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;->longClickListener:Landroid/view/View$OnLongClickListener;

    const v0, 0x7f09033e

    .line 87
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

    .line 88
    iget-object v0, p0, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

    iget-object v1, p1, Ling/galgaev/quran/adapters/NiceReadListAdapter;->tf:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v0, 0x7f090351

    .line 90
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;->textChapShort:Landroid/widget/TextView;

    .line 91
    iget-object v0, p0, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;->textChapShort:Landroid/widget/TextView;

    iget-object p1, p1, Ling/galgaev/quran/adapters/NiceReadListAdapter;->tf:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 93
    iget-object p1, p0, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;->longClickListener:Landroid/view/View$OnLongClickListener;

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 94
    iget-object p1, p0, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;->clickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public showToast(I)V
    .locals 4

    .line 114
    new-instance p1, Ling/galgaev/quran/saview/VaiToast;

    iget-object v0, p0, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/NiceReadListAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/NiceReadListAdapter;->ctx:Landroid/content/Context;

    const-string v1, "\u041a\u0440\u0430\u0441\u0438\u0432\u043e\u0435 \u0447\u0442\u0435\u043d\u0438\u0435"

    const/16 v2, 0x11

    const/4 v3, 0x0

    invoke-direct {p1, v0, v1, v2, v3}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    return-void
.end method
