.class Ling/galgaev/quran/database/DB_Timings$DBHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "DB_Timings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/database/DB_Timings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DBHelper"
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/database/DB_Timings;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/database/DB_Timings;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V
    .locals 0

    .line 93
    iput-object p1, p0, Ling/galgaev/quran/database/DB_Timings$DBHelper;->this$0:Ling/galgaev/quran/database/DB_Timings;

    .line 94
    invoke-direct {p0, p2, p3, p4, p5}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method

.method private download_DB()V
    .locals 0

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    .line 102
    invoke-direct {p0}, Ling/galgaev/quran/database/DB_Timings$DBHelper;->download_DB()V

    const-string p1, "myLogs"

    const-string v0, "\u0411\u0430\u0437\u0430 \u0421\u041e\u0417\u0414\u0410\u041d\u0418\u0415"

    .line 104
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    const-string p1, "myLogs"

    const-string p2, "\u0411\u0430\u0437\u0430 \u041e\u0411\u041d\u041e\u0412\u041b\u0415\u041d\u0418\u0415"

    .line 119
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
