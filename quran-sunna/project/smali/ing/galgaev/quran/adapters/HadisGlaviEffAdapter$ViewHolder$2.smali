.class Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder$2;
.super Ljava/lang/Object;
.source "HadisGlaviEffAdapter.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;)V
    .locals 0

    .line 99
    iput-object p1, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 102
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 103
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;->ctx:Landroid/content/Context;

    const-class v1, Ling/galgaev/quran/activity/Hadis_Zubri_Activity;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 104
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;

    invoke-virtual {v0}, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;->getLayoutPosition()I

    move-result v0

    const-string v1, "page"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 105
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder$2;->this$1:Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;

    iget-object v0, v0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;

    iget-object v0, v0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const/4 p1, 0x1

    return p1
.end method
