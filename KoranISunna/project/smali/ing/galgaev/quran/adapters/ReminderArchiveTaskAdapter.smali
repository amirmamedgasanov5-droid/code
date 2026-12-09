.class public Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter;
.super Ling/galgaev/quran/adapters/ReminderTaskAdapter;
.source "ReminderArchiveTaskAdapter.java"


# direct methods
.method public constructor <init>(Ling/galgaev/quran/fragments/ReminderDoneTaskFragment;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;-><init>(Ling/galgaev/quran/fragments/ReminderTaskFragment;)V

    return-void
.end method


# virtual methods
.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 8

    .line 47
    iget-object v0, p0, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/intrface/ItemReminder;

    .line 49
    invoke-interface {p2}, Ling/galgaev/quran/intrface/ItemReminder;->isTask()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 50
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 51
    move-object v5, p2

    check-cast v5, Ling/galgaev/quran/objects/ModelTask;

    .line 52
    move-object v4, p1

    check-cast v4, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;

    .line 54
    iget-object v7, v4, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->itemView:Landroid/view/View;

    .line 55
    invoke-virtual {v7}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    .line 57
    iget-object p1, v4, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->title:Landroid/widget/TextView;

    invoke-virtual {v5}, Ling/galgaev/quran/objects/ModelTask;->getTitle()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 58
    iget-object p1, v4, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->date:Landroid/widget/TextView;

    invoke-virtual {v5, v6}, Ling/galgaev/quran/objects/ModelTask;->getDataArchiveDescription(Landroid/content/res/Resources;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    .line 65
    invoke-virtual {v7, p1}, Landroid/view/View;->setVisibility(I)V

    .line 66
    iget-object p1, v4, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->priority:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 71
    iget-object p1, v4, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->title:Landroid/widget/TextView;

    const p2, 0x7f0600d0

    invoke-virtual {v6, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 72
    iget-object p1, v4, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->date:Landroid/widget/TextView;

    const p2, 0x7f0600e4

    invoke-virtual {v6, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 73
    iget-object p1, v4, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->priority:Landroid/widget/ImageView;

    invoke-virtual {v5}, Ling/galgaev/quran/objects/ModelTask;->getPriorityColor()I

    move-result p2

    invoke-virtual {v6, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 74
    iget-object p1, v4, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->priority:Landroid/widget/ImageView;

    const p2, 0x7f08016a

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 76
    new-instance p1, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$1;

    invoke-direct {p1, p0, v4}, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$1;-><init>(Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter;Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;)V

    invoke-virtual {v7, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 92
    iget-object p1, v4, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->priority:Landroid/widget/ImageView;

    new-instance p2, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;

    move-object v2, p2

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter$2;-><init>(Ling/galgaev/quran/adapters/ReminderArchiveTaskAdapter;Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;Ling/galgaev/quran/objects/ModelTask;Landroid/content/res/Resources;Landroid/view/View;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 8

    .line 34
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c00e1

    const/4 v1, 0x0

    .line 35
    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v4

    const p1, 0x7f09036a

    .line 36
    invoke-virtual {v4, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v5, p1

    check-cast v5, Landroid/widget/TextView;

    const p1, 0x7f090369

    .line 37
    invoke-virtual {v4, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v6, p1

    check-cast v6, Landroid/widget/TextView;

    const p1, 0x7f0900cb

    .line 38
    invoke-virtual {v4, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v7, p1

    check-cast v7, Landroid/widget/ImageView;

    .line 40
    new-instance p1, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;

    move-object v2, p1

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;-><init>(Ling/galgaev/quran/adapters/ReminderTaskAdapter;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;)V

    return-object p1
.end method
