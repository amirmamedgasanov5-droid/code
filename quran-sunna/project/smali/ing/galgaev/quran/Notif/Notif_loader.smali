.class public Ling/galgaev/quran/Notif/Notif_loader;
.super Ljava/lang/Object;
.source "Notif_loader.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static boleanArrToInt([Z)I
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x7

    if-ge v0, v2, :cond_1

    .line 105
    aget-boolean v2, p0, v0

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    shl-int/2addr v2, v0

    or-int/2addr v1, v2

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static getBitInPos(II)Z
    .locals 0

    shr-int/2addr p0, p1

    const/4 p1, 0x1

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public static getTrueBitPosInRange(III)I
    .locals 2

    .line 124
    invoke-static {p0}, Ling/galgaev/quran/Notif/Notif_loader;->intToBooleanArr(I)[Z

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    if-gt p1, p2, :cond_1

    .line 126
    aget-boolean v1, p0, p1

    if-eqz v1, :cond_0

    move v0, p1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static intToBooleanArr(I)[Z
    .locals 6

    const/4 v0, 0x7

    new-array v1, v0, [Z

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_1

    const/4 v4, 0x1

    shl-int v5, v4, v3

    and-int/2addr v5, p0

    if-eqz v5, :cond_0

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    .line 95
    :goto_1
    aput-boolean v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public static modifyBit(III)I
    .locals 2

    const/4 v0, 0x1

    shl-int/2addr v0, p1

    xor-int/lit8 v1, v0, -0x1

    and-int/2addr p0, v1

    shl-int p1, p2, p1

    and-int/2addr p1, v0

    or-int/2addr p0, p1

    return p0
.end method

.method public static setAllRemindNotifications(Landroid/content/Context;)V
    .locals 6

    .line 22
    new-instance v0, Ling/galgaev/quran/database/DB_Reminder;

    invoke-direct {v0, p0}, Ling/galgaev/quran/database/DB_Reminder;-><init>(Landroid/content/Context;)V

    .line 23
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 26
    :try_start_0
    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Reminder;->query()Ling/galgaev/quran/database/DB_Reminder_QueryManager;

    move-result-object v0

    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Reminder_QueryManager;->getTasks()Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 34
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v4, "myLogs"

    if-eqz v0, :cond_2

    .line 38
    :goto_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v2, v5, :cond_1

    .line 39
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ling/galgaev/quran/objects/ModelTask;

    invoke-static {p0, v5}, Ling/galgaev/quran/Notif/Notif_loader;->setOneNotification(Landroid/content/Context;Ling/galgaev/quran/objects/ModelTask;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    const-string v1, " \u0423\u0441\u0442\u0430\u043d\u0430\u0432\u043b\u0438\u0432\u0430\u0435\u043c \u0411\u0440\u043e\u0434\u043a\u0430\u0441\u0442 \u043d\u0430 \u043f\u0435\u0440\u0435\u0433\u0440\u0443\u0437\u043a\u0443 \u041e\u0421 "

    .line 41
    invoke-static {v4, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    const-string v1, " \u0421\u043d\u0438\u043c\u0430\u0435\u043c \u0411\u0440\u043e\u0434\u043a\u0430\u0441\u0442 \u043d\u0430 \u043f\u0435\u0440\u0435\u0433\u0440\u0443\u0437\u043a\u0443 \u041e\u0421 "

    .line 43
    invoke-static {v4, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    if-eqz v0, :cond_3

    const/4 v0, 0x1

    goto :goto_3

    :cond_3
    const/4 v0, 0x2

    .line 48
    :goto_3
    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Ling/galgaev/quran/MyBroadReceivStartOS;

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 49
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 50
    invoke-virtual {p0, v1, v0, v3}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    return-void

    .line 28
    :catch_0
    invoke-static {p0}, Ling/galgaev/quran/database/DB_Reminder;->deleteBaseFile(Landroid/content/Context;)V

    return-void
.end method

.method public static setOneNotification(Landroid/content/Context;Ling/galgaev/quran/objects/ModelTask;)V
    .locals 8

    .line 55
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getStatus()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4

    .line 57
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result v0

    const/4 v1, 0x1

    if-eq v1, v0, :cond_0

    .line 59
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getTimeStamp()J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Ling/galgaev/quran/Notif/Notif_Scheduler;->removeAlarmTaskReminder(Landroid/content/Context;J)V

    .line 60
    invoke-static {p0, p1}, Ling/galgaev/quran/Notif/Notif_Scheduler;->setAlarmTaskReminder(Landroid/content/Context;Ling/galgaev/quran/objects/ModelTask;)V

    goto :goto_2

    .line 64
    :cond_0
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getBoolArrWeekDays()[Z

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x7

    if-ge v2, v3, :cond_1

    .line 68
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getTimeStamp()J

    move-result-wide v3

    int-to-long v5, v2

    add-long/2addr v3, v5

    invoke-static {p0, v3, v4}, Ling/galgaev/quran/Notif/Notif_Scheduler;->removeAlarmTaskReminder(Landroid/content/Context;J)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 71
    :cond_1
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getTimeStamp()J

    move-result-wide v4

    :goto_1
    if-ge v1, v3, :cond_3

    .line 74
    aget-boolean v2, v0, v1

    if-eqz v2, :cond_2

    add-int/lit8 v2, v1, 0x1

    .line 76
    invoke-virtual {p1, v2}, Ling/galgaev/quran/objects/ModelTask;->setBuffWeekDay(I)V

    int-to-long v6, v1

    add-long/2addr v6, v4

    .line 78
    invoke-virtual {p1, v6, v7}, Ling/galgaev/quran/objects/ModelTask;->setTimeStamp(J)V

    .line 79
    invoke-static {p0, p1}, Ling/galgaev/quran/Notif/Notif_Scheduler;->setAlarmTaskReminder(Landroid/content/Context;Ling/galgaev/quran/objects/ModelTask;)V

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 84
    :cond_3
    invoke-virtual {p1, v4, v5}, Ling/galgaev/quran/objects/ModelTask;->setTimeStamp(J)V

    :cond_4
    :goto_2
    return-void
.end method

.method public static setTrueInDigit(II)I
    .locals 1

    const/4 v0, 0x1

    shl-int p1, v0, p1

    or-int/2addr p0, p1

    return p0
.end method

.method public static splitTime(Ljava/lang/String;)[I
    .locals 3

    const-string v0, ":"

    .line 112
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 113
    array-length v0, p0

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 114
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 115
    aget-object v2, p0, v1

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method
