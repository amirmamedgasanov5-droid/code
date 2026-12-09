.class public Ling/galgaev/quran/database/DB_Reminder_UpdateManager;
.super Ljava/lang/Object;
.source "DB_Reminder_UpdateManager.java"


# instance fields
.field database:Landroid/database/sqlite/SQLiteDatabase;


# direct methods
.method constructor <init>(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->database:Landroid/database/sqlite/SQLiteDatabase;

    return-void
.end method

.method private update(Ljava/lang/String;JJ)V
    .locals 1

    .line 81
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 82
    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-virtual {v0, p1, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 83
    iget-object p1, p0, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->database:Landroid/database/sqlite/SQLiteDatabase;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "rmd_time_stamp = "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "reminders_table"

    const/4 p4, 0x0

    invoke-virtual {p1, p3, v0, p2, p4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

.method private update(Ljava/lang/String;JLjava/lang/String;)V
    .locals 2

    .line 75
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 76
    invoke-virtual {v0, p1, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    iget-object p1, p0, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->database:Landroid/database/sqlite/SQLiteDatabase;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "rmd_time_stamp = "

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "reminders_table"

    const/4 p4, 0x0

    invoke-virtual {p1, p3, v0, p2, p4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public action(JI)V
    .locals 6

    int-to-long v4, p3

    const-string v1, "rmd_action"

    move-object v0, p0

    move-wide v2, p1

    .line 29
    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->update(Ljava/lang/String;JJ)V

    return-void
.end method

.method public date(JJ)V
    .locals 6

    const-string v1, "rmd_date"

    move-object v0, p0

    move-wide v2, p1

    move-wide v4, p3

    .line 43
    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->update(Ljava/lang/String;JJ)V

    return-void
.end method

.method public link(JLjava/lang/String;)V
    .locals 1

    const-string v0, "rmd_link"

    .line 22
    invoke-direct {p0, v0, p1, p2, p3}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->update(Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public plusMinutes(JI)V
    .locals 6

    int-to-long v4, p3

    const-string v1, "rmd_minutes_plus"

    move-object v0, p0

    move-wide v2, p1

    .line 35
    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->update(Ljava/lang/String;JJ)V

    return-void
.end method

.method public preferences(JI)V
    .locals 6

    int-to-long v4, p3

    const-string v1, "rmd_prefs"

    move-object v0, p0

    move-wide v2, p1

    .line 56
    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->update(Ljava/lang/String;JJ)V

    return-void
.end method

.method public priority(JI)V
    .locals 6

    int-to-long v4, p3

    const-string v1, "rmd_priority"

    move-object v0, p0

    move-wide v2, p1

    .line 48
    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->update(Ljava/lang/String;JJ)V

    return-void
.end method

.method public repeatDaysInWeek(JI)V
    .locals 8

    .line 39
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " \u0417\u0430\u043f\u0438\u0441\u044c \u041d\u043e\u0432\u044b\u0439 int \u041d\u0435\u0434\u0435\u043b\u0438\u0414\u043d\u0438 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    int-to-long v6, p3

    const-string v3, "rmd_days_in_week"

    move-object v2, p0

    move-wide v4, p1

    .line 40
    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->update(Ljava/lang/String;JJ)V

    return-void
.end method

.method public repeatMode(JI)V
    .locals 6

    int-to-long v4, p3

    const-string v1, "rmd_repeat"

    move-object v0, p0

    move-wide v2, p1

    .line 32
    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->update(Ljava/lang/String;JJ)V

    return-void
.end method

.method public status(JI)V
    .locals 6

    int-to-long v4, p3

    const-string v1, "rmd_status"

    move-object v0, p0

    move-wide v2, p1

    .line 52
    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->update(Ljava/lang/String;JJ)V

    return-void
.end method

.method public task(Ling/galgaev/quran/objects/ModelTask;)V
    .locals 4

    .line 60
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getTimeStamp()J

    move-result-wide v0

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->title(JLjava/lang/String;)V

    .line 61
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getTimeStamp()J

    move-result-wide v0

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getLink()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->link(JLjava/lang/String;)V

    .line 62
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getTimeStamp()J

    move-result-wide v0

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getType()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->type(JI)V

    .line 63
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getTimeStamp()J

    move-result-wide v0

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getAction()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->action(JI)V

    .line 64
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getTimeStamp()J

    move-result-wide v0

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getMinutesPlus()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->plusMinutes(JI)V

    .line 65
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getTimeStamp()J

    move-result-wide v0

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getRepeatMode()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->repeatMode(JI)V

    .line 66
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getTimeStamp()J

    move-result-wide v0

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getIntDaysWeek()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->repeatDaysInWeek(JI)V

    .line 67
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getTimeStamp()J

    move-result-wide v0

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getDate()J

    move-result-wide v2

    invoke-virtual {p0, v0, v1, v2, v3}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->date(JJ)V

    .line 68
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getTimeStamp()J

    move-result-wide v0

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getPriority()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->priority(JI)V

    .line 69
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getTimeStamp()J

    move-result-wide v0

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getStatus()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->status(JI)V

    .line 70
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getTimeStamp()J

    move-result-wide v0

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelTask;->getPreferences()I

    move-result p1

    invoke-virtual {p0, v0, v1, p1}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->preferences(JI)V

    return-void
.end method

.method public title(JLjava/lang/String;)V
    .locals 1

    const-string v0, "rmd_title"

    .line 19
    invoke-direct {p0, v0, p1, p2, p3}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->update(Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public type(JI)V
    .locals 6

    int-to-long v4, p3

    const-string v1, "rmd_type"

    move-object v0, p0

    move-wide v2, p1

    .line 25
    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/database/DB_Reminder_UpdateManager;->update(Ljava/lang/String;JJ)V

    return-void
.end method
