.class Ling/galgaev/quran/iodata/TfsOutDb$DBHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "TfsOutDb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/iodata/TfsOutDb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DBHelper"
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/iodata/TfsOutDb;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/iodata/TfsOutDb;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V
    .locals 0

    .line 117
    iput-object p1, p0, Ling/galgaev/quran/iodata/TfsOutDb$DBHelper;->this$0:Ling/galgaev/quran/iodata/TfsOutDb;

    .line 118
    invoke-direct {p0, p2, p3, p4, p5}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method


# virtual methods
.method public declared-synchronized close()V
    .locals 1

    monitor-enter p0

    .line 163
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/iodata/TfsOutDb$DBHelper;->this$0:Ling/galgaev/quran/iodata/TfsOutDb;

    invoke-static {v0}, Ling/galgaev/quran/iodata/TfsOutDb;->access$000(Ling/galgaev/quran/iodata/TfsOutDb;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 164
    iget-object v0, p0, Ling/galgaev/quran/iodata/TfsOutDb$DBHelper;->this$0:Ling/galgaev/quran/iodata/TfsOutDb;

    invoke-static {v0}, Ling/galgaev/quran/iodata/TfsOutDb;->access$000(Ling/galgaev/quran/iodata/TfsOutDb;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 166
    :cond_0
    invoke-super {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 167
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 11

    const-string v0, "myLogs"

    const-string v1, "\u0411\u0430\u0437\u0430 \u0421\u041e\u0417\u0414\u0410\u041d\u0418\u0415"

    .line 124
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "CREATE TABLE tafsir (_id INTEGER PRIMARY KEY AUTOINCREMENT, sura INTEGER NOT NULL, aya INTEGER NOT NULL, text TEXT);"

    .line 133
    invoke-virtual {p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 137
    iget-object v1, p0, Ling/galgaev/quran/iodata/TfsOutDb$DBHelper;->this$0:Ling/galgaev/quran/iodata/TfsOutDb;

    iget-object v1, v1, Ling/galgaev/quran/iodata/TfsOutDb;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0335e6

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x72

    if-ge v3, v4, :cond_1

    .line 141
    iget-object v4, p0, Ling/galgaev/quran/iodata/TfsOutDb$DBHelper;->this$0:Ling/galgaev/quran/iodata/TfsOutDb;

    iget-object v4, v4, Ling/galgaev/quran/iodata/TfsOutDb;->ctx:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "tafkasir_ru"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v3, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v7, "array"

    const-string v8, "ing.galgaev.quran"

    invoke-virtual {v4, v5, v7, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 142
    iget-object v5, p0, Ling/galgaev/quran/iodata/TfsOutDb$DBHelper;->this$0:Ling/galgaev/quran/iodata/TfsOutDb;

    iget-object v5, v5, Ling/galgaev/quran/iodata/TfsOutDb;->ctx:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    .line 145
    :goto_1
    aget v7, v1, v3

    if-ge v5, v7, :cond_0

    .line 148
    new-instance v7, Landroid/content/ContentValues;

    invoke-direct {v7}, Landroid/content/ContentValues;-><init>()V

    .line 149
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const-string v9, "sura"

    invoke-virtual {v7, v9, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    add-int/lit8 v8, v5, 0x1

    .line 150
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "aya"

    invoke-virtual {v7, v10, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 151
    aget-object v5, v4, v5

    const-string v9, "text"

    invoke-virtual {v7, v9, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v5, 0x0

    const-string v9, "tafsir"

    .line 152
    invoke-virtual {p1, v9, v5, v7}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move v5, v8

    goto :goto_1

    :cond_0
    move v3, v6

    goto :goto_0

    :cond_1
    const-string p1, "\u0411\u0430\u0437\u0430 \u0422\u0430\u0431\u043b\u0438\u0446\u044b \u0414\u043b\u044f \u0442\u0430\u0439\u043c\u0438\u043d\u0433\u043e\u0432 \u0427\u0442\u0435\u0446\u043e\u0432"

    .line 156
    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    const-string p1, "myLogs"

    const-string p2, "\u0411\u0430\u0437\u0430 \u041e\u0411\u041d\u041e\u0412\u041b\u0415\u041d\u0418\u0415"

    .line 172
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
