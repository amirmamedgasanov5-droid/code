.class Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder$2;
.super Ljava/lang/Object;
.source "StarsListiRecyclerAdapter.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;)V
    .locals 0

    .line 113
    iput-object p1, p0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 116
    iget-object v0, p0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;->clickPeredast:Ling/galgaev/quran/intrface/MyAdapterClickListner;

    iget-object v1, p0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;

    invoke-virtual {v1}, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;->getLayoutPosition()I

    move-result v1

    invoke-interface {v0, v1, p1}, Ling/galgaev/quran/intrface/MyAdapterClickListner;->longClick(ILandroid/view/View;)V

    const/4 p1, 0x0

    return p1
.end method
