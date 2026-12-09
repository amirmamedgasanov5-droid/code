.class public Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;
.super Ljava/lang/Object;
.source "DB_DuaAdd_UpdateManager.java"


# instance fields
.field database:Landroid/database/sqlite/SQLiteDatabase;


# direct methods
.method constructor <init>(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;->database:Landroid/database/sqlite/SQLiteDatabase;

    return-void
.end method

.method private update(Ljava/lang/String;JJ)V
    .locals 1

    .line 73
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 74
    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-virtual {v0, p1, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 75
    iget-object p1, p0, Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;->database:Landroid/database/sqlite/SQLiteDatabase;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "dua_time_stamp = "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "dua_table"

    const/4 p4, 0x0

    invoke-virtual {p1, p3, v0, p2, p4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

.method private update(Ljava/lang/String;JLjava/lang/String;)V
    .locals 3

    .line 65
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 66
    invoke-virtual {v0, p1, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    iget-object p1, p0, Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;->database:Landroid/database/sqlite/SQLiteDatabase;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dua_time_stamp = "

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    const-string v1, "dua_table"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v0, p4, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    .line 69
    sget-object p4, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " - timeStamp  \u0418\u0437\u043c\u0435\u043d\u0438\u0442\u044c \u0414\u0423\u0410 \u2116 "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p4, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public arabic(JLjava/lang/String;)V
    .locals 1

    const-string v0, "arabic"

    .line 35
    invoke-direct {p0, v0, p1, p2, p3}, Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;->update(Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public comment(JLjava/lang/String;)V
    .locals 1

    const-string v0, "comment"

    .line 47
    invoke-direct {p0, v0, p1, p2, p3}, Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;->update(Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public date(JJ)V
    .locals 6

    const-string v1, "date"

    move-object v0, p0

    move-wide v2, p1

    move-wide v4, p3

    .line 51
    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;->update(Ljava/lang/String;JJ)V

    return-void
.end method

.method public dua(Ling/galgaev/quran/objects/ModelDua;)V
    .locals 4

    .line 19
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getTimeStamp()J

    move-result-wide v0

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;->title(JLjava/lang/String;)V

    .line 20
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getTimeStamp()J

    move-result-wide v0

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getArabic()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;->arabic(JLjava/lang/String;)V

    .line 21
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getTimeStamp()J

    move-result-wide v0

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getPerevod()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;->perevod(JLjava/lang/String;)V

    .line 22
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getTimeStamp()J

    move-result-wide v0

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getTransliteration()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;->trans(JLjava/lang/String;)V

    .line 23
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getTimeStamp()J

    move-result-wide v0

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getComment()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;->comment(JLjava/lang/String;)V

    .line 24
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getTimeStamp()J

    move-result-wide v0

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getDate()J

    move-result-wide v2

    invoke-virtual {p0, v0, v1, v2, v3}, Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;->date(JJ)V

    .line 25
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getTimeStamp()J

    move-result-wide v0

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getPriority()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;->priority(JI)V

    .line 26
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getTimeStamp()J

    move-result-wide v0

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getStatus()I

    move-result p1

    invoke-virtual {p0, v0, v1, p1}, Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;->status(JI)V

    return-void
.end method

.method public perevod(JLjava/lang/String;)V
    .locals 1

    const-string v0, "translit"

    .line 39
    invoke-direct {p0, v0, p1, p2, p3}, Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;->update(Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public priority(JI)V
    .locals 6

    int-to-long v4, p3

    const-string v1, "color"

    move-object v0, p0

    move-wide v2, p1

    .line 55
    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;->update(Ljava/lang/String;JJ)V

    return-void
.end method

.method public status(JI)V
    .locals 6

    int-to-long v4, p3

    const-string v1, "dua_status"

    move-object v0, p0

    move-wide v2, p1

    .line 59
    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;->update(Ljava/lang/String;JJ)V

    return-void
.end method

.method public title(JLjava/lang/String;)V
    .locals 1

    const-string v0, "title"

    .line 31
    invoke-direct {p0, v0, p1, p2, p3}, Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;->update(Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public trans(JLjava/lang/String;)V
    .locals 1

    const-string v0, "transliteration"

    .line 43
    invoke-direct {p0, v0, p1, p2, p3}, Ling/galgaev/quran/database/DB_DuaAdd_UpdateManager;->update(Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method
