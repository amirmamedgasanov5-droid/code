.class Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter$ViewHolder$2;
.super Ljava/lang/Object;
.source "CommonListGlaviRecyclerAdapter.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter$ViewHolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter$ViewHolder;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter$ViewHolder;)V
    .locals 0

    .line 106
    iput-object p1, p0, Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter$ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 109
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter$ViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter;->clickPeredast:Ling/galgaev/quran/intrface/MyAdapterClickListner;

    iget-object v1, p0, Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter$ViewHolder;

    invoke-virtual {v1}, Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter$ViewHolder;->getLayoutPosition()I

    move-result v1

    invoke-interface {v0, v1, p1}, Ling/galgaev/quran/intrface/MyAdapterClickListner;->longClick(ILandroid/view/View;)V

    const/4 p1, 0x0

    return p1
.end method
