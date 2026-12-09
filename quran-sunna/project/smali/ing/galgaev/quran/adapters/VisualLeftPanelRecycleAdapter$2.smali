.class Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$2;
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

.field final synthetic val$itemControl:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$ListChildViewHolder;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;ILing/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$ListChildViewHolder;)V
    .locals 0

    .line 145
    iput-object p1, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;

    iput p2, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$2;->val$position:I

    iput-object p3, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$2;->val$itemControl:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$ListChildViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 149
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "recycleRightPanel "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$2;->val$position:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 152
    iget-object p1, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$2;->val$itemControl:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$ListChildViewHolder;

    iget-object p1, p1, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$ListChildViewHolder;->child_title:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 154
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x2e08c0c4

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v0, v1, :cond_2

    const v1, -0x13c75ba6

    if-eq v0, v1, :cond_1

    const v1, 0x736e61ae

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "\u041d\u0430\u0441\u0442\u0440\u043e\u0438\u0442\u044c \u0428\u0440\u0438\u0444\u0442"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    const-string v0, "\u041a\u0430\u043b\u043b\u0438\u0433\u0440\u0430\u0444\u0438\u044f"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    const-string v0, "\u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0438"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x2

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v0, -0x1

    :goto_1
    if-eqz v0, :cond_6

    if-eq v0, v3, :cond_5

    if-eq v0, v2, :cond_4

    goto :goto_2

    .line 166
    :cond_4
    iget-object v0, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;

    invoke-static {v0}, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {v0}, Ling/galgaev/quran/Q_VisualAya;->startBookmarks()V

    goto :goto_2

    .line 162
    :cond_5
    iget-object v0, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;

    invoke-static {v0}, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {v0}, Ling/galgaev/quran/Q_VisualAya;->startCaligraph()V

    goto :goto_2

    .line 158
    :cond_6
    iget-object v0, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;

    invoke-static {v0}, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {v0}, Ling/galgaev/quran/Q_VisualAya;->startChangePrefText()V

    :goto_2
    const-string v0, "^\\D*$"

    .line 174
    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "\\D+"

    const-string v1, ""

    .line 176
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 178
    iget-object v0, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;

    invoke-static {v0}, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/Q_VisualAya;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1, v3}, Ling/galgaev/quran/Q_VisualAya;->perehodSura(II)V

    .line 184
    :cond_7
    iget-object p1, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;

    invoke-static {p1}, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/Q_VisualAya;

    iget-object p1, p1, Ling/galgaev/quran/Q_VisualAya;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    iget-object v0, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$2;->this$0:Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;

    invoke-static {v0}, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;->access$100(Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/Q_VisualAya;

    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya;->recyclerview:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawer(Landroid/view/View;)V

    return-void
.end method
