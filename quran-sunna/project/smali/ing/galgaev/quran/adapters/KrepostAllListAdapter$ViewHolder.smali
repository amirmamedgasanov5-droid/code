.class Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "KrepostAllListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/KrepostAllListAdapter;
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

.field final synthetic this$0:Ling/galgaev/quran/adapters/KrepostAllListAdapter;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/adapters/KrepostAllListAdapter;Landroid/view/View;)V
    .locals 2

    .line 123
    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/KrepostAllListAdapter;

    .line 124
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 137
    new-instance v0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder$1;-><init>(Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->clickListener:Landroid/view/View$OnClickListener;

    .line 165
    new-instance v0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder$2;-><init>(Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->longClickListener:Landroid/view/View$OnLongClickListener;

    const v0, 0x7f09033e

    .line 126
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

    .line 127
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

    iget-object v1, p1, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->tf:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v0, 0x7f090351

    .line 129
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->textChapShort:Landroid/widget/TextView;

    .line 130
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->textChapShort:Landroid/widget/TextView;

    iget-object p1, p1, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->tf:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 132
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->longClickListener:Landroid/view/View$OnLongClickListener;

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 133
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->clickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public showToast(I)V
    .locals 4

    .line 174
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/KrepostAllListAdapter;

    iget-object v1, v1, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->ctx:Landroid/content/Context;

    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/KrepostAllListAdapter;

    invoke-static {v2}, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->access$100(Ling/galgaev/quran/adapters/KrepostAllListAdapter;)[Ljava/lang/String;

    move-result-object v2

    aget-object p1, v2, p1

    const/16 v2, 0x11

    const/4 v3, 0x0

    invoke-direct {v0, v1, p1, v2, v3}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    return-void
.end method
