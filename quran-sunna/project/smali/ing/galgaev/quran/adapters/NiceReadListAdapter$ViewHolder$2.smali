.class Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder$2;
.super Ljava/lang/Object;
.source "NiceReadListAdapter.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;)V
    .locals 0

    .line 104
    iput-object p1, p0, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 107
    iget-object v0, p0, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/NiceReadListAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/NiceReadListAdapter;->clickPeredast:Ling/galgaev/quran/intrface/MyAdapterClickListner;

    iget-object v1, p0, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;

    invoke-virtual {v1}, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;->getLayoutPosition()I

    move-result v1

    invoke-interface {v0, v1, p1}, Ling/galgaev/quran/intrface/MyAdapterClickListner;->longClick(ILandroid/view/View;)V

    const/4 p1, 0x0

    return p1
.end method
