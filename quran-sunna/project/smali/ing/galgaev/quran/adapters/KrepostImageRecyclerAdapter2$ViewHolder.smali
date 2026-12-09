.class Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "KrepostImageRecyclerAdapter2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ViewHolder"
.end annotation


# instance fields
.field imageView:Landroid/widget/ImageView;

.field textView:Landroid/widget/TextView;

.field final synthetic this$0:Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;Landroid/view/View;)V
    .locals 0

    .line 83
    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2$ViewHolder;->this$0:Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2;

    .line 84
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    const p1, 0x7f090186

    .line 86
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2$ViewHolder;->imageView:Landroid/widget/ImageView;

    const p1, 0x7f090386

    .line 87
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostImageRecyclerAdapter2$ViewHolder;->textView:Landroid/widget/TextView;

    return-void
.end method
