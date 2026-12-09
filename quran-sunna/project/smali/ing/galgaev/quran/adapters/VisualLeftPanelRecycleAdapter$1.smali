.class Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$1;
.super Ljava/lang/Object;
.source "VisualLeftPanelRecycleAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;

.field final synthetic val$item:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;

.field final synthetic val$itemController:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$ListGroupViewHolder;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$ListGroupViewHolder;)V
    .locals 0

    .line 97
    iput-object p1, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$1;->this$0:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;

    iput-object p2, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$1;->val$item:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;

    iput-object p3, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$1;->val$itemController:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$ListGroupViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 100
    iget-object p1, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$1;->val$item:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;

    iget-object p1, p1, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    const/4 v0, 0x1

    if-nez p1, :cond_1

    .line 101
    iget-object p1, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$1;->val$item:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p1, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    const/4 p1, 0x0

    .line 103
    iget-object v1, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$1;->this$0:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;

    invoke-static {v1}, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;->access$000(Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;)Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$1;->val$itemController:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$ListGroupViewHolder;

    iget-object v2, v2, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$ListGroupViewHolder;->refferalItem:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;

    invoke-interface {v1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    .line 104
    :goto_0
    iget-object v2, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$1;->this$0:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;

    invoke-static {v2}, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;->access$000(Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v3, v1, 0x1

    if-le v2, v3, :cond_0

    iget-object v2, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$1;->this$0:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;

    invoke-static {v2}, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;->access$000(Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;

    iget v2, v2, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;->type:I

    if-ne v2, v0, :cond_0

    .line 105
    iget-object v2, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$1;->val$item:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;

    iget-object v2, v2, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    iget-object v4, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$1;->this$0:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;

    invoke-static {v4}, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;->access$000(Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 108
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$1;->this$0:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;

    invoke-virtual {v0, v3, p1}, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;->notifyItemRangeRemoved(II)V

    .line 109
    iget-object p1, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$1;->val$itemController:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$ListGroupViewHolder;

    iget-object p1, p1, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$ListGroupViewHolder;->btn_expand_toggle:Landroid/widget/ImageView;

    const v0, 0x7f080192

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_2

    .line 112
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$1;->this$0:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;

    invoke-static {p1}, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;->access$000(Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;)Ljava/util/List;

    move-result-object p1

    iget-object v1, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$1;->val$itemController:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$ListGroupViewHolder;

    iget-object v1, v1, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$ListGroupViewHolder;->refferalItem:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;

    invoke-interface {p1, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    add-int/lit8 v1, p1, 0x1

    .line 114
    iget-object v2, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$1;->val$item:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;

    iget-object v2, v2, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v3, v1

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;

    .line 115
    iget-object v5, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$1;->this$0:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;

    invoke-static {v5}, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;->access$000(Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v3, v4}, Ljava/util/List;->add(ILjava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 118
    :cond_2
    iget-object v2, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$1;->this$0:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;

    sub-int/2addr v3, p1

    sub-int/2addr v3, v0

    invoke-virtual {v2, v1, v3}, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;->notifyItemRangeInserted(II)V

    .line 119
    iget-object p1, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$1;->val$itemController:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$ListGroupViewHolder;

    iget-object p1, p1, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$ListGroupViewHolder;->btn_expand_toggle:Landroid/widget/ImageView;

    const v0, 0x7f080193

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 120
    iget-object p1, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$1;->val$item:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;

    const/4 v0, 0x0

    iput-object v0, p1, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    :goto_2
    return-void
.end method
