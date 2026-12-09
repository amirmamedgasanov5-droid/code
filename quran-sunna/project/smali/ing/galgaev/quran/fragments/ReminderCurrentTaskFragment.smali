.class public Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;
.super Ling/galgaev/quran/fragments/ReminderTaskFragment;
.source "ReminderCurrentTaskFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment$OnTaskDoneListener;
    }
.end annotation


# instance fields
.field onTaskDoneListener:Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment$OnTaskDoneListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ling/galgaev/quran/fragments/ReminderTaskFragment;-><init>()V

    return-void
.end method

.method private myAddTask(Ling/galgaev/quran/objects/ModelTask;)V
    .locals 3

    .line 280
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    const v0, 0x7f1001ab

    .line 281
    invoke-virtual {p1, v0}, Ling/galgaev/quran/objects/ModelTask;->setDateStatus(I)V

    .line 282
    iget-object v2, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    iget-boolean v2, v2, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorEveryDay:Z

    if-nez v2, :cond_2

    .line 283
    iget-object v2, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    iput-boolean v1, v2, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorEveryDay:Z

    .line 284
    new-instance v1, Ling/galgaev/quran/objects/ModelTaskSeparator;

    invoke-direct {v1, v0}, Ling/galgaev/quran/objects/ModelTaskSeparator;-><init>(I)V

    goto :goto_0

    .line 286
    :cond_0
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result v0

    if-ne v0, v1, :cond_1

    const v0, 0x7f1001aa

    .line 287
    invoke-virtual {p1, v0}, Ling/galgaev/quran/objects/ModelTask;->setDateStatus(I)V

    .line 288
    iget-object v2, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    iget-boolean v2, v2, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorDayInWeek:Z

    if-nez v2, :cond_2

    .line 289
    iget-object v2, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    iput-boolean v1, v2, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorDayInWeek:Z

    .line 290
    new-instance v1, Ling/galgaev/quran/objects/ModelTaskSeparator;

    invoke-direct {v1, v0}, Ling/galgaev/quran/objects/ModelTaskSeparator;-><init>(I)V

    goto :goto_0

    .line 292
    :cond_1
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    const v0, 0x7f1001ad

    .line 293
    invoke-virtual {p1, v0}, Ling/galgaev/quran/objects/ModelTask;->setDateStatus(I)V

    .line 294
    iget-object v2, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    iget-boolean v2, v2, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorOneTime:Z

    if-nez v2, :cond_2

    .line 295
    iget-object v2, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    iput-boolean v1, v2, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorOneTime:Z

    .line 296
    new-instance v1, Ling/galgaev/quran/objects/ModelTaskSeparator;

    invoke-direct {v1, v0}, Ling/galgaev/quran/objects/ModelTaskSeparator;-><init>(I)V

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_3

    .line 303
    iget-object v0, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v0, v1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->addItem(Ling/galgaev/quran/intrface/ItemReminder;)V

    .line 305
    :cond_3
    iget-object v0, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->addItem(Ling/galgaev/quran/intrface/ItemReminder;)V

    return-void
.end method


# virtual methods
.method public addTask(Ling/galgaev/quran/objects/ModelTask;Z)V
    .locals 8

    .line 82
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->checkAdapter()V

    const/4 v0, 0x0

    .line 86
    :goto_0
    iget-object v1, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItemCount()I

    move-result v1

    const/4 v2, -0x1

    if-ge v0, v1, :cond_1

    .line 87
    iget-object v1, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v1, v0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemReminder;

    move-result-object v1

    invoke-interface {v1}, Ling/galgaev/quran/intrface/ItemReminder;->isTask()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 88
    iget-object v1, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v1, v0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemReminder;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/ModelTask;

    .line 90
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result v3

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result v1

    if-ne v3, v1, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    :goto_1
    if-eq v0, v2, :cond_3

    move v1, v0

    .line 100
    :goto_2
    iget-object v3, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v3}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItemCount()I

    move-result v3

    if-ge v1, v3, :cond_3

    .line 101
    iget-object v3, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v3, v1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemReminder;

    move-result-object v3

    invoke-interface {v3}, Ling/galgaev/quran/intrface/ItemReminder;->isTask()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 102
    iget-object v3, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v3, v1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemReminder;

    move-result-object v3

    check-cast v3, Ling/galgaev/quran/objects/ModelTask;

    .line 104
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result v4

    invoke-virtual {v3}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result v5

    if-ne v4, v5, :cond_2

    .line 106
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v4

    invoke-virtual {v3}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v6

    cmp-long v3, v4, v6

    if-gez v3, :cond_2

    move v0, v1

    goto :goto_3

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 116
    :cond_3
    :goto_3
    sget-object v1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u041d\u0410\u0428\u0415\u041b \u043f\u043e\u0437\u0438\u0446\u0438\u044e - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result v1

    const/4 v3, 0x1

    if-nez v1, :cond_4

    const v1, 0x7f1001ab

    .line 120
    invoke-virtual {p1, v1}, Ling/galgaev/quran/objects/ModelTask;->setDateStatus(I)V

    .line 121
    iget-object v4, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    iget-boolean v4, v4, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorEveryDay:Z

    if-nez v4, :cond_6

    .line 122
    iget-object v4, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    iput-boolean v3, v4, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorEveryDay:Z

    .line 123
    new-instance v3, Ling/galgaev/quran/objects/ModelTaskSeparator;

    invoke-direct {v3, v1}, Ling/galgaev/quran/objects/ModelTaskSeparator;-><init>(I)V

    goto :goto_4

    .line 125
    :cond_4
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result v1

    if-ne v1, v3, :cond_5

    const v1, 0x7f1001aa

    .line 126
    invoke-virtual {p1, v1}, Ling/galgaev/quran/objects/ModelTask;->setDateStatus(I)V

    .line 127
    iget-object v4, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    iget-boolean v4, v4, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorDayInWeek:Z

    if-nez v4, :cond_6

    .line 128
    iget-object v4, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    iput-boolean v3, v4, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorDayInWeek:Z

    .line 129
    new-instance v3, Ling/galgaev/quran/objects/ModelTaskSeparator;

    invoke-direct {v3, v1}, Ling/galgaev/quran/objects/ModelTaskSeparator;-><init>(I)V

    goto :goto_4

    .line 131
    :cond_5
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result v1

    const/4 v4, 0x2

    if-ne v1, v4, :cond_6

    const v1, 0x7f1001ad

    .line 132
    invoke-virtual {p1, v1}, Ling/galgaev/quran/objects/ModelTask;->setDateStatus(I)V

    .line 133
    iget-object v4, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    iget-boolean v4, v4, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorOneTime:Z

    if-nez v4, :cond_6

    .line 134
    iget-object v4, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    iput-boolean v3, v4, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->containsSeparatorOneTime:Z

    .line 135
    new-instance v3, Ling/galgaev/quran/objects/ModelTaskSeparator;

    invoke-direct {v3, v1}, Ling/galgaev/quran/objects/ModelTaskSeparator;-><init>(I)V

    goto :goto_4

    :cond_6
    const/4 v3, 0x0

    :goto_4
    if-eq v0, v2, :cond_9

    .line 180
    iget-object v1, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    add-int/lit8 v2, v0, -0x1

    invoke-virtual {v1, v2}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemReminder;

    move-result-object v1

    invoke-interface {v1}, Ling/galgaev/quran/intrface/ItemReminder;->isTask()Z

    move-result v1

    if-nez v1, :cond_7

    add-int/lit8 v1, v0, -0x2

    if-ltz v1, :cond_7

    .line 182
    iget-object v2, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v2, v1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemReminder;

    move-result-object v2

    invoke-interface {v2}, Ling/galgaev/quran/intrface/ItemReminder;->isTask()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 184
    sget-object v2, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u043e\u0442 \u043d\u0430\u0439\u0434\u0435\u043d\u043d\u043e\u0439  \u043d\u0430 2 \u043f\u043e\u0437\u0438\u0446\u0438\u0438  \u043d\u0430\u0437\u0430\u0434 \u041d\u0430\u043f\u043e\u043c\u0438\u043d\u0430\u043d\u0438\u0435? "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 185
    iget-object v2, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v2, v1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->getItem(I)Ling/galgaev/quran/intrface/ItemReminder;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/ModelTask;

    .line 189
    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelTask;->getDateStatus()I

    move-result v1

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getDateStatus()I

    move-result v2

    if-ne v1, v2, :cond_7

    add-int/lit8 v0, v0, -0x1

    .line 191
    sget-object v1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0421\u0442\u0430\u0442\u0443\u0441\u044b \u0441\u043e\u0448\u043b\u0438\u0441\u044c "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    if-eqz v3, :cond_8

    .line 204
    iget-object v1, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    add-int/lit8 v2, v0, -0x1

    invoke-virtual {v1, v2, v3}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->addItem(ILing/galgaev/quran/intrface/ItemReminder;)V

    .line 207
    :cond_8
    iget-object v1, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v1, v0, p1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->addItem(ILing/galgaev/quran/intrface/ItemReminder;)V

    goto :goto_5

    :cond_9
    if-eqz v3, :cond_a

    .line 214
    iget-object v1, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v1, v3}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->addItem(Ling/galgaev/quran/intrface/ItemReminder;)V

    .line 217
    :cond_a
    iget-object v1, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v1, p1}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->addItem(Ling/galgaev/quran/intrface/ItemReminder;)V

    .line 219
    sget-object v1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041f\u0440\u043e\u0441\u0442\u043e \u0434\u043e\u0431\u0430\u0432\u0438\u043b \u0432 \u043a\u043e\u043d\u0435\u0446 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_5
    if-eqz p2, :cond_b

    .line 223
    iget-object p2, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->activity:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    iget-object p2, p2, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->db_reminder:Ling/galgaev/quran/database/DB_Reminder;

    invoke-virtual {p2, p1}, Ling/galgaev/quran/database/DB_Reminder;->saveTask(Ling/galgaev/quran/objects/ModelTask;)V

    :cond_b
    return-void
.end method

.method public addTaskFromDB()V
    .locals 6

    .line 260
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->checkAdapter()V

    .line 261
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x1

    .line 264
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v1, v4

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 267
    iget-object v2, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->activity:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    iget-object v2, v2, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->db_reminder:Ling/galgaev/quran/database/DB_Reminder;

    invoke-virtual {v2}, Ling/galgaev/quran/database/DB_Reminder;->query()Ling/galgaev/quran/database/DB_Reminder_QueryManager;

    move-result-object v2

    const-string v3, "rmd_status = ? OR rmd_status = ?"

    const-string v5, "rmd_repeat"

    invoke-virtual {v2, v3, v1, v5}, Ling/galgaev/quran/database/DB_Reminder_QueryManager;->getTasks(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 269
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v4, v1, :cond_0

    .line 272
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/ModelTask;

    invoke-direct {p0, v1}, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->myAddTask(Ling/galgaev/quran/objects/ModelTask;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public checkAdapter()V
    .locals 3

    .line 69
    iget-object v0, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    if-nez v0, :cond_1

    .line 71
    iget-object v0, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->activity:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    iget-object v0, v0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->db_reminder:Ling/galgaev/quran/database/DB_Reminder;

    if-nez v0, :cond_0

    .line 72
    iget-object v0, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->activity:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    new-instance v1, Ling/galgaev/quran/database/DB_Reminder;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/fragment/app/FragmentActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Ling/galgaev/quran/database/DB_Reminder;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->db_reminder:Ling/galgaev/quran/database/DB_Reminder;

    .line 73
    :cond_0
    new-instance v0, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;-><init>(Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    .line 74
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->addTaskFromDB()V

    :cond_1
    return-void
.end method

.method public findTasks(Ljava/lang/String;)V
    .locals 5

    .line 230
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->checkAdapter()V

    .line 232
    iget-object v0, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {v0}, Ling/galgaev/quran/adapters/ReminderTaskAdapter;->removeAllItems()V

    .line 233
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    .line 236
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "%"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, p1

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x2

    aput-object p1, v1, v3

    .line 239
    iget-object p1, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->activity:Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    iget-object p1, p1, Ling/galgaev/quran/activity/ReminderAll_List_Activity;->db_reminder:Ling/galgaev/quran/database/DB_Reminder;

    invoke-virtual {p1}, Ling/galgaev/quran/database/DB_Reminder;->query()Ling/galgaev/quran/database/DB_Reminder_QueryManager;

    move-result-object p1

    const-string v3, "rmd_title LIKE ? AND rmd_status = ? OR rmd_status = ?"

    const-string v4, "rmd_date"

    invoke-virtual {p1, v3, v1, v4}, Ling/galgaev/quran/database/DB_Reminder_QueryManager;->getTasks(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const/4 p1, 0x0

    .line 241
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_0

    .line 242
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Title = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {v3}, Ling/galgaev/quran/objects/ModelTask;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "data"

    invoke-static {v3, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 243
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/ModelTask;

    invoke-virtual {p0, v1, v2}, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->addTask(Ling/galgaev/quran/objects/ModelTask;Z)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public moveTask(Ling/galgaev/quran/objects/ModelTask;)V
    .locals 3

    .line 327
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getTimeStamp()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Ling/galgaev/quran/Notif/Notif_Scheduler;->removeAlarmTaskReminder(Landroid/content/Context;J)V

    .line 328
    iget-object v0, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->onTaskDoneListener:Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment$OnTaskDoneListener;

    invoke-interface {v0, p1}, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment$OnTaskDoneListener;->onTaskDone(Ling/galgaev/quran/objects/ModelTask;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c00df

    const/4 v0, 0x0

    .line 49
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f090270

    .line 51
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 53
    new-instance p2, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    invoke-direct {p2, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->layoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    .line 55
    iget-object p2, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p3, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->layoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 57
    new-instance p2, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;

    invoke-direct {p2, p0}, Ling/galgaev/quran/adapters/ReminderCurrentTasksAdapter;-><init>(Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;)V

    iput-object p2, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    .line 58
    iget-object p2, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p3, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->adapter:Ling/galgaev/quran/adapters/ReminderTaskAdapter;

    invoke-virtual {p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 60
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment$OnTaskDoneListener;

    iput-object p2, p0, Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment;->onTaskDoneListener:Ling/galgaev/quran/fragments/ReminderCurrentTaskFragment$OnTaskDoneListener;

    return-object p1
.end method
