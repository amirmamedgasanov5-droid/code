.class Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$1;
.super Ljava/lang/Object;
.source "KrepostAddDuaAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;

.field final synthetic val$duaViewHolder:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;)V
    .locals 0

    .line 122
    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$1;->this$0:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;

    iput-object p2, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$1;->val$duaViewHolder:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 125
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$1;->this$0:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;

    iget-object p1, p1, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->ctx:Landroid/content/Context;

    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$1;->val$duaViewHolder:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;

    invoke-virtual {v0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$DuaViewHolder;->getLayoutPosition()I

    move-result v0

    invoke-static {p1, v0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->openAzkarMoreAct(Landroid/content/Context;I)V

    return-void
.end method
