.class Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder$2;
.super Ljava/lang/Object;
.source "KrepostAllListAdapter.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;)V
    .locals 0

    .line 165
    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 168
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;

    invoke-virtual {p1}, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->getLayoutPosition()I

    move-result v0

    invoke-virtual {p1, v0}, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->showToast(I)V

    const/4 p1, 0x1

    return p1
.end method
