.class Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder$1;
.super Ljava/lang/Object;
.source "KrepostAllListAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 137
    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 140
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;

    invoke-virtual {p1}, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->getLayoutPosition()I

    move-result p1

    .line 143
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/KrepostAllListAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->krepArrIDs:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const v1, 0x7f0335f7

    if-eq v0, v1, :cond_0

    .line 144
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/KrepostAllListAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->openAzkarMoreAct(Landroid/content/Context;I)V

    return-void

    .line 151
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/KrepostAllListAdapter;

    invoke-static {v0}, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->access$000(Ling/galgaev/quran/adapters/KrepostAllListAdapter;)[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_1

    .line 152
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;

    iget-object p1, p1, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/KrepostAllListAdapter;

    iget-object p1, p1, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->ctx:Landroid/content/Context;

    invoke-static {p1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->openAzkarMoreMiniList(Landroid/content/Context;)V

    return-void

    .line 157
    :cond_1
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 158
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;

    iget-object v1, v1, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/KrepostAllListAdapter;

    iget-object v1, v1, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->ctx:Landroid/content/Context;

    const-class v2, Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 159
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;

    iget-object v1, v1, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/KrepostAllListAdapter;

    iget-object v1, v1, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->pageCorector:[I

    aget p1, v1, p1

    const-string v1, "page"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 160
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder$1;->this$1:Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;

    iget-object p1, p1, Ling/galgaev/quran/adapters/KrepostAllListAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/KrepostAllListAdapter;

    iget-object p1, p1, Ling/galgaev/quran/adapters/KrepostAllListAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
