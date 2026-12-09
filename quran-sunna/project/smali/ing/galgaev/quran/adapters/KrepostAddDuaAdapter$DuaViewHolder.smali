.class public Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "KrepostAddDuaAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "DuaViewHolder"
.end annotation


# instance fields
.field protected date:Landroid/widget/TextView;

.field protected priority:Landroid/widget/ImageView;

.field final synthetic this$0:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;

.field protected title:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;)V
    .locals 0

    .line 393
    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;->this$0:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;

    .line 394
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 395
    iput-object p3, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;->title:Landroid/widget/TextView;

    .line 396
    iput-object p4, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;->date:Landroid/widget/TextView;

    .line 397
    iput-object p5, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;->priority:Landroid/widget/ImageView;

    return-void
.end method
