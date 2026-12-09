.class Ling/galgaev/quran/iodata/ChteciOutDb$DBHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "ChteciOutDb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/iodata/ChteciOutDb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DBHelper"
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/iodata/ChteciOutDb;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/iodata/ChteciOutDb;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V
    .locals 0

    .line 326
    iput-object p1, p0, Ling/galgaev/quran/iodata/ChteciOutDb$DBHelper;->this$0:Ling/galgaev/quran/iodata/ChteciOutDb;

    .line 327
    invoke-direct {p0, p2, p3, p4, p5}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method


# virtual methods
.method public declared-synchronized close()V
    .locals 1

    monitor-enter p0

    .line 417
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/iodata/ChteciOutDb$DBHelper;->this$0:Ling/galgaev/quran/iodata/ChteciOutDb;

    invoke-static {v0}, Ling/galgaev/quran/iodata/ChteciOutDb;->access$000(Ling/galgaev/quran/iodata/ChteciOutDb;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 418
    iget-object v0, p0, Ling/galgaev/quran/iodata/ChteciOutDb$DBHelper;->this$0:Ling/galgaev/quran/iodata/ChteciOutDb;

    invoke-static {v0}, Ling/galgaev/quran/iodata/ChteciOutDb;->access$000(Ling/galgaev/quran/iodata/ChteciOutDb;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 420
    :cond_0
    invoke-super {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 421
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 12

    const-string v0, "myLogs"

    const-string v1, "\u0411\u0430\u0437\u0430 \u0421\u041e\u0417\u0414\u0410\u041d\u0418\u0415"

    .line 333
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "CREATE TABLE kalyama (_id INTEGER PRIMARY KEY AUTOINCREMENT, sura INTEGER NOT NULL, aya INTEGER NOT NULL, kalyama INTEGER NOT NULL);"

    .line 342
    invoke-virtual {p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 358
    iget-object v1, p0, Ling/galgaev/quran/iodata/ChteciOutDb$DBHelper;->this$0:Ling/galgaev/quran/iodata/ChteciOutDb;

    iget-object v1, v1, Ling/galgaev/quran/iodata/ChteciOutDb;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0335e6

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x72

    if-ge v3, v4, :cond_2

    .line 362
    aget v4, v1, v3

    const/4 v5, 0x0

    :cond_0
    if-ge v5, v4, :cond_1

    .line 366
    iget-object v6, p0, Ling/galgaev/quran/iodata/ChteciOutDb$DBHelper;->this$0:Ling/galgaev/quran/iodata/ChteciOutDb;

    iget-object v6, v6, Ling/galgaev/quran/iodata/ChteciOutDb;->ctx:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "s"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v8, v3, 0x1

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "_"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v9, "array"

    const-string v10, "ing.galgaev.quran"

    invoke-virtual {v6, v7, v9, v10}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    .line 367
    iget-object v7, p0, Ling/galgaev/quran/iodata/ChteciOutDb$DBHelper;->this$0:Ling/galgaev/quran/iodata/ChteciOutDb;

    iget-object v7, v7, Ling/galgaev/quran/iodata/ChteciOutDb;->ctx:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    .line 369
    :goto_1
    array-length v9, v6

    if-ge v7, v9, :cond_0

    .line 372
    new-instance v9, Landroid/content/ContentValues;

    invoke-direct {v9}, Landroid/content/ContentValues;-><init>()V

    .line 373
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const-string v11, "sura"

    invoke-virtual {v9, v11, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 374
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const-string v11, "aya"

    invoke-virtual {v9, v11, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    add-int/lit8 v7, v7, 0x1

    .line 375
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const-string v11, "kalyama"

    invoke-virtual {v9, v11, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const/4 v10, 0x0

    .line 376
    invoke-virtual {p1, v11, v10, v9}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    const-string v1, "\u0411\u0430\u0437\u0430 \u0422\u0430\u0431\u043b\u0438\u0446\u044b \u0414\u043b\u044f \u0442\u0430\u0439\u043c\u0438\u043d\u0433\u043e\u0432 \u0427\u0442\u0435\u0446\u043e\u0432"

    .line 382
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 384
    :goto_2
    sget-object v0, Ling/galgaev/quran/iodata/ChteciOutDb;->TABLES_CHTECI:[Ljava/lang/String;

    array-length v0, v0

    if-ge v2, v0, :cond_3

    .line 386
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CREATE TABLE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ling/galgaev/quran/iodata/ChteciOutDb;->TABLES_CHTECI:[Ljava/lang/String;

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "tag_id"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " INTEGER NOT NULL, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "val"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " INTEGER NOT NULL);"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 389
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_3
    const-string v0, "CREATE TABLE doshovla (tag_id INTEGER NOT NULL, ovla TEXT);"

    .line 395
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v0, "CREATE TABLE doshoz (tag_id INTEGER NOT NULL, dosha TEXT);"

    .line 400
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v0, "CREATE TABLE doshang (tag_id INTEGER NOT NULL, angler TEXT);"

    .line 405
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    const-string v0, "CREATE TABLE doshgaski (tag_id INTEGER NOT NULL, g1askhe TEXT);"

    .line 410
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    const-string p1, "myLogs"

    const-string p2, "\u0411\u0430\u0437\u0430 \u041e\u0411\u041d\u041e\u0412\u041b\u0415\u041d\u0418\u0415"

    .line 426
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
