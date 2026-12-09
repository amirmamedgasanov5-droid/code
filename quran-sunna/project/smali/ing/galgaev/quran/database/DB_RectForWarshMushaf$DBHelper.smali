.class Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "DB_RectForWarshMushaf.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/database/DB_RectForWarshMushaf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DBHelper"
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/database/DB_RectForWarshMushaf;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/database/DB_RectForWarshMushaf;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V
    .locals 0

    .line 159
    iput-object p1, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;->this$0:Ling/galgaev/quran/database/DB_RectForWarshMushaf;

    .line 160
    invoke-direct {p0, p2, p3, p4, p5}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method


# virtual methods
.method public declared-synchronized close()V
    .locals 1

    monitor-enter p0

    .line 193
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;->this$0:Ling/galgaev/quran/database/DB_RectForWarshMushaf;

    invoke-static {v0}, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->access$000(Ling/galgaev/quran/database/DB_RectForWarshMushaf;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 194
    iget-object v0, p0, Ling/galgaev/quran/database/DB_RectForWarshMushaf$DBHelper;->this$0:Ling/galgaev/quran/database/DB_RectForWarshMushaf;

    invoke-static {v0}, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->access$000(Ling/galgaev/quran/database/DB_RectForWarshMushaf;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 196
    :cond_0
    invoke-super {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 198
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "\u0411\u0430\u0437\u0430 \u0421\u041e\u0417\u0414\u0410\u041d\u0418\u0415"

    .line 170
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onOpen(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    .line 186
    invoke-super {p0, p1}, Landroid/database/sqlite/SQLiteOpenHelper;->onOpen(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 187
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->disableWriteAheadLogging()V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    const-string p1, "myLogs"

    const-string p2, "\u0411\u0430\u0437\u0430 \u041e\u0411\u041d\u041e\u0412\u041b\u0415\u041d\u0418\u0415"

    .line 202
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
