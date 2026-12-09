.class public Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;
.super Ling/galgaev/quran/adapters/ReminderTaskAdapter;
.source "ReminderCurrentTasksAdapter.java"


# static fields
.field private static final TYPE_SEPARATOR:I = 0x1

.field private static final TYPE_TASK:I


# direct methods
.method public constructor <init>(Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;-><init>(Ling/galgaev/quran/fragments/ReminderTaskFragment;)V

    return-void
.end method


# virtual methods
.method public getItemViewType(I)I
    .locals 0

    .line 210
    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemReminder;

    move-result-object p1

    invoke-interface {p1}, Ling/galgaev/quran/intrface/ItemReminder;->isTask()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 7

    .line 61
    iget-object v0, p0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/intrface/ItemReminder;

    .line 62
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    .line 64
    invoke-interface {p2}, Ling/galgaev/quran/intrface/ItemReminder;->isTask()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 65
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 66
    move-object v4, p2

    check-cast v4, Ling/galgaev/quran/objects/ModelTask;

    .line 67
    move-object v3, p1

    check-cast v3, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;

    .line 69
    iget-object v6, v3, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->itemView:Landroid/view/View;

    .line 71
    iget-object p1, v3, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->title:Landroid/widget/TextView;

    invoke-virtual {v4}, Ling/galgaev/quran/objects/ModelTask;->getTitle()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    iget-object p1, v3, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->date:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Ling/galgaev/quran/objects/ModelTask;->getDataDescription(Landroid/content/res/Resources;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    .line 74
    invoke-virtual {v6, p1}, Landroid/view/View;->setVisibility(I)V

    .line 75
    iget-object p1, v3, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->priority:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 77
    invoke-virtual {v4}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result p1

    const/4 p2, 0x2

    if-ne p1, p2, :cond_1

    .line 78
    invoke-virtual {v4}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide p1

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_0

    invoke-virtual {v4}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide p1

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    cmp-long v2, p1, v0

    if-gez v2, :cond_0

    const p1, 0x3e99999a    # 0.3f

    .line 80
    invoke-virtual {v6, p1}, Landroid/view/View;->setAlpha(F)V

    goto :goto_0

    :cond_0
    const p1, 0x7f060088

    .line 83
    invoke-virtual {v5, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v6, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 86
    :cond_1
    :goto_0
    iget-object p1, v3, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->title:Landroid/widget/TextView;

    const p2, 0x7f0600ce

    invoke-virtual {v5, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 87
    iget-object p1, v3, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->date:Landroid/widget/TextView;

    const p2, 0x7f0600e2

    invoke-virtual {v5, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 88
    iget-object p1, v3, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->priority:Landroid/widget/ImageView;

    invoke-virtual {v4}, Ling/galgaev/quran/objects/ModelTask;->getPriorityColor()I

    move-result p2

    invoke-virtual {v5, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 89
    iget-object p1, v3, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->priority:Landroid/widget/ImageView;

    const p2, 0x7f08016a

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 91
    new-instance p1, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$1;

    invoke-direct {p1, p0, v4}, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$1;-><init>(Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;Ling/galgaev/quran/objects/ModelTask;)V

    invoke-virtual {v6, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 99
    new-instance p1, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$2;

    invoke-direct {p1, p0, v3}, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$2;-><init>(Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;)V

    invoke-virtual {v6, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 118
    iget-object p1, v3, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;->priority:Landroid/widget/ImageView;

    new-instance p2, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;

    move-object v1, p2

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter$3;-><init>(Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;Ling/galgaev/quran/objects/ModelTask;Landroid/content/res/Resources;Landroid/view/View;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1

    .line 200
    :cond_2
    check-cast p2, Ling/galgaev/quran/objects/ModelTaskSeparator;

    .line 201
    check-cast p1, Ling/galgaev/quran/adapters/ReminderTaskAdapter$SeparatorViewHolder;

    .line 203
    iget-object p1, p1, Ling/galgaev/quran/adapters/ReminderTaskAdapter$SeparatorViewHolder;->type:Landroid/widget/TextView;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/ModelTaskSeparator;->getType()I

    move-result p2

    invoke-virtual {v5, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 8

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    const/4 v1, 0x1

    if-eq p2, v1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 48
    :cond_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v1, 0x7f0c00e2

    invoke-virtual {p2, v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f090363

    .line 49
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 50
    new-instance v0, Ling/galgaev/quran/adapters/ReminderTaskAdapter$SeparatorViewHolder;

    invoke-direct {v0, p0, p1, p2}, Ling/galgaev/quran/adapters/ReminderTaskAdapter$SeparatorViewHolder;-><init>(Ling/galgaev/quran/adapters/ReminderTaskAdapter;Landroid/view/View;Landroid/widget/TextView;)V

    return-object v0

    .line 41
    :cond_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v1, 0x7f0c00e1

    invoke-virtual {p2, v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v4

    const p1, 0x7f09036a

    .line 42
    invoke-virtual {v4, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v5, p1

    check-cast v5, Landroid/widget/TextView;

    const p1, 0x7f090369

    .line 43
    invoke-virtual {v4, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v6, p1

    check-cast v6, Landroid/widget/TextView;

    const p1, 0x7f0900cb

    .line 44
    invoke-virtual {v4, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v7, p1

    check-cast v7, Landroid/widget/ImageView;

    .line 45
    new-instance p1, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;

    move-object v2, p1

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/adapters/ReminderTaskAdapter$TaskViewHolder;-><init>(Ling/galgaev/quran/adapters/ReminderTaskAdapter;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;)V

    return-object p1
.end method
