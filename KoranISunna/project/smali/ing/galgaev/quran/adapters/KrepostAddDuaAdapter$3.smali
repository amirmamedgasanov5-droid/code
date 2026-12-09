.class Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$3;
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

.field final synthetic val$dua:Ling/galgaev/quran/objects/ModelDua;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;Ling/galgaev/quran/objects/ModelDua;)V
    .locals 0

    .line 146
    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$3;->this$0:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;

    iput-object p2, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$3;->val$dua:Ling/galgaev/quran/objects/ModelDua;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 150
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$3;->this$0:Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;

    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter$3;->val$dua:Ling/galgaev/quran/objects/ModelDua;

    invoke-virtual {p1, v0}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->showDuaEditDialog(Ling/galgaev/quran/objects/ModelDua;)V

    return-void
.end method
