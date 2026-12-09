.class public Ling/galgaev/quran/database/DB_Timings;
.super Ljava/lang/Object;
.source "DB_Timings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/database/DB_Timings$DBHelper;
    }
.end annotation


# static fields
.field public static final COLUMN_AYA:Ljava/lang/String; = "ayah"

.field public static final COLUMN_SURA:Ljava/lang/String; = "sura"

.field public static final COLUMN_TIME:Ljava/lang/String; = "time"

.field private static final DB_TABLE:Ljava/lang/String; = "timings"

.field private static final DB_VERSION:I = 0x1


# instance fields
.field private DB_NAME:Ljava/lang/String;

.field private DB_PATH:Ljava/lang/String;

.field private final ctx:Landroid/content/Context;

.field private mDB:Landroid/database/sqlite/SQLiteDatabase;

.field private mDBHelper:Ling/galgaev/quran/database/DB_Timings$DBHelper;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Ling/galgaev/quran/database/DB_Timings;->ctx:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 47
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Timings;->mDBHelper:Ling/galgaev/quran/database/DB_Timings$DBHelper;

    if-eqz v0, :cond_0

    .line 48
    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Timings$DBHelper;->close()V

    :cond_0
    return-void
.end method

.method public getOneSura(I)Landroid/database/Cursor;
    .locals 9

    const/4 v0, 0x1

    new-array v3, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "time"

    aput-object v1, v3, v0

    .line 80
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sura ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 83
    :try_start_0
    iget-object v1, p0, Ling/galgaev/quran/database/DB_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v2, "timings"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getTimingArray(I)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 53
    invoke-virtual {p0, p1}, Ling/galgaev/quran/database/DB_Timings;->getOneSura(I)Landroid/database/Cursor;

    move-result-object p1

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_1

    .line 59
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    :cond_0
    const/4 v1, 0x0

    .line 64
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 66
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 68
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_1
    return-object v0
.end method

.method public open(Ljava/lang/String;)V
    .locals 6

    .line 39
    iput-object p1, p0, Ling/galgaev/quran/database/DB_Timings;->DB_PATH:Ljava/lang/String;

    .line 41
    new-instance p1, Ling/galgaev/quran/database/DB_Timings$DBHelper;

    iget-object v2, p0, Ling/galgaev/quran/database/DB_Timings;->ctx:Landroid/content/Context;

    iget-object v3, p0, Ling/galgaev/quran/database/DB_Timings;->DB_PATH:Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v0, p1

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/database/DB_Timings$DBHelper;-><init>(Ling/galgaev/quran/database/DB_Timings;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    iput-object p1, p0, Ling/galgaev/quran/database/DB_Timings;->mDBHelper:Ling/galgaev/quran/database/DB_Timings$DBHelper;

    .line 42
    iget-object p1, p0, Ling/galgaev/quran/database/DB_Timings;->mDBHelper:Ling/galgaev/quran/database/DB_Timings$DBHelper;

    invoke-virtual {p1}, Ling/galgaev/quran/database/DB_Timings$DBHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/database/DB_Timings;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    return-void
.end method
