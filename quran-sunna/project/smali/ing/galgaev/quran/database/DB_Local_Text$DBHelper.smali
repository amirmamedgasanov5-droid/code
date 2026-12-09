.class Ling/galgaev/quran/database/DB_Local_Text$DBHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "DB_Local_Text.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/database/DB_Local_Text;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DBHelper"
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/database/DB_Local_Text;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/database/DB_Local_Text;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V
    .locals 0

    .line 406
    iput-object p1, p0, Ling/galgaev/quran/database/DB_Local_Text$DBHelper;->this$0:Ling/galgaev/quran/database/DB_Local_Text;

    .line 407
    invoke-direct {p0, p2, p3, p4, p5}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method


# virtual methods
.method public declared-synchronized close()V
    .locals 1

    monitor-enter p0

    .line 419
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Text$DBHelper;->this$0:Ling/galgaev/quran/database/DB_Local_Text;

    invoke-static {v0}, Ling/galgaev/quran/database/DB_Local_Text;->access$100(Ling/galgaev/quran/database/DB_Local_Text;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 420
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Text$DBHelper;->this$0:Ling/galgaev/quran/database/DB_Local_Text;

    invoke-static {v0}, Ling/galgaev/quran/database/DB_Local_Text;->access$100(Ling/galgaev/quran/database/DB_Local_Text;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 421
    :cond_0
    invoke-super {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 422
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 2

    .line 414
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0411\u0430\u0437\u0430 \u0421\u041e\u0417\u0414\u0410\u041d\u0418\u0415 - \u041e\u0428\u0418\u0411\u041a\u0410 \u041d\u0435 \u041d\u0430\u0434\u043e \u0421\u041e\u0417\u0414\u0410\u0412\u0410\u0422\u042c, \u041d\u0430\u0434\u043e \u0432\u0437\u044f\u0442\u044c \u0438\u0437 \u0410\u0440\u0445\u0438\u0432\u0430"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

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
