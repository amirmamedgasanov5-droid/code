.class Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "DB_Local_Timings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/database/DB_Local_Timings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DBHelper"
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/database/DB_Local_Timings;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/database/DB_Local_Timings;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V
    .locals 0

    .line 668
    iput-object p1, p0, Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;->this$0:Ling/galgaev/quran/database/DB_Local_Timings;

    .line 669
    invoke-direct {p0, p2, p3, p4, p5}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method


# virtual methods
.method public declared-synchronized close()V
    .locals 1

    monitor-enter p0

    .line 699
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;->this$0:Ling/galgaev/quran/database/DB_Local_Timings;

    invoke-static {v0}, Ling/galgaev/quran/database/DB_Local_Timings;->access$000(Ling/galgaev/quran/database/DB_Local_Timings;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 700
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;->this$0:Ling/galgaev/quran/database/DB_Local_Timings;

    invoke-static {v0}, Ling/galgaev/quran/database/DB_Local_Timings;->access$000(Ling/galgaev/quran/database/DB_Local_Timings;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 702
    :cond_0
    invoke-super {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 704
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

    const-string v0, "\u0411\u0430\u0437\u0430 \u0421\u041e\u0417\u0414\u0410\u041d\u0418\u0415 - onCreate(SQLiteDatabase db)"

    .line 679
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "------------------------------\u0411\u0430\u0437\u0430 \u041e\u0411\u041d\u041e\u0412\u041b\u0415\u041d\u0418\u0415"

    .line 708
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    const/4 p2, 0x2

    if-ne p3, p2, :cond_0

    const-string p2, "CREATE TABLE doshgaski (tag_id INTEGER NOT NULL, g1askhe TEXT);"

    .line 715
    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 719
    :try_start_0
    iget-object p1, p0, Ling/galgaev/quran/database/DB_Local_Timings$DBHelper;->this$0:Ling/galgaev/quran/database/DB_Local_Timings;

    invoke-static {p1}, Ling/galgaev/quran/database/DB_Local_Timings;->access$100(Ling/galgaev/quran/database/DB_Local_Timings;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 721
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method
