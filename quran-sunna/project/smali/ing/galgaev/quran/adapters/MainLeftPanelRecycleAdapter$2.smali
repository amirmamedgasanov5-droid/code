.class Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$2;
.super Ljava/lang/Object;
.source "MainLeftPanelRecycleAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;

.field final synthetic val$itemControl:Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListChildViewHolder;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;ILing/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListChildViewHolder;)V
    .locals 0

    .line 144
    iput-object p1, p0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;

    iput p2, p0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$2;->val$position:I

    iput-object p3, p0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$2;->val$itemControl:Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListChildViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 148
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "recycleRightPanel "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$2;->val$position:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 151
    iget-object p1, p0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$2;->val$itemControl:Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListChildViewHolder;

    iget-object p1, p1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListChildViewHolder;->child_title:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 167
    iget-object v0, p0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;

    invoke-static {v0}, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/First_Main_Activity;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/First_Main_Activity;->leftPanelSelected(Ljava/lang/String;)V

    return-void
.end method
