.class public Ling/galgaev/quran/database/DB_Doshlorg;
.super Ljava/lang/Object;
.source "DB_Doshlorg.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/database/DB_Doshlorg$DBHelper;
    }
.end annotation


# static fields
.field public static final COLUMN_ID:Ljava/lang/String; = "id"

.field public static final COLUMN_LETTERS:Ljava/lang/String; = "letters"

.field public static final COLUMN_LONG_WORDS:Ljava/lang/String; = "long_words"

.field public static final COLUMN_MEANING:Ljava/lang/String; = "meaning"

.field public static final COLUMN_OTHER:Ljava/lang/String; = "other"

.field public static final COLUMN_PLURAL_LETTERS:Ljava/lang/String; = "plural_letters"

.field public static final COLUMN_ROOT:Ljava/lang/String; = "root"

.field public static final COLUMN_SHORT_MEAN:Ljava/lang/String; = "short_meaning"

.field public static final COLUMN_SHORT_WORDS:Ljava/lang/String; = "short_words"

.field public static final COLUMN_WORD:Ljava/lang/String; = "word"

.field private static final DB_NAME:Ljava/lang/String; = "dosherse.ha"

.field private static final DB_TABLE:Ljava/lang/String; = "words"

.field private static final DB_VERSION:I = 0x1


# instance fields
.field allForOneWord:Ljava/lang/StringBuilder;

.field columns:[Ljava/lang/String;

.field private final ctx:Landroid/content/Context;

.field cutAR:Ling/galgaev/quran/common/ArabicNormalizer;

.field db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

.field private db_path:Ljava/lang/String;

.field private db_path_and_base:Ljava/lang/String;

.field private mDB:Landroid/database/sqlite/SQLiteDatabase;

.field private mDBHelper:Ling/galgaev/quran/database/DB_Doshlorg$DBHelper;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Ling/galgaev/quran/common/ArabicNormalizer;

    invoke-direct {v0}, Ling/galgaev/quran/common/ArabicNormalizer;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/database/DB_Doshlorg;->cutAR:Ling/galgaev/quran/common/ArabicNormalizer;

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "word"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "letters"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "meaning"

    aput-object v2, v0, v1

    .line 72
    iput-object v0, p0, Ling/galgaev/quran/database/DB_Doshlorg;->columns:[Ljava/lang/String;

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/database/DB_Doshlorg;->allForOneWord:Ljava/lang/StringBuilder;

    .line 48
    iput-object p1, p0, Ling/galgaev/quran/database/DB_Doshlorg;->ctx:Landroid/content/Context;

    .line 49
    new-instance v0, Ling/galgaev/quran/database/DB_FileHelper;

    invoke-direct {v0, p1}, Ling/galgaev/quran/database/DB_FileHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/database/DB_Doshlorg;->db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

    const-string v0, "dosherse.ha"

    .line 50
    invoke-virtual {p1, v0}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/database/DB_Doshlorg;->db_path_and_base:Ljava/lang/String;

    .line 51
    invoke-virtual {p1, v0}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/database/DB_Doshlorg;->db_path:Ljava/lang/String;

    return-void
.end method

.method private open()V
    .locals 8

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0411\u0430\u0437\u0430 \u0421\u043b\u043e\u0432\u0430\u0440\u044c \u0430\u0434\u0440\u0435\u0441 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/database/DB_Doshlorg;->db_path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    new-instance v0, Ling/galgaev/quran/database/DB_Doshlorg$DBHelper;

    iget-object v4, p0, Ling/galgaev/quran/database/DB_Doshlorg;->ctx:Landroid/content/Context;

    iget-object v5, p0, Ling/galgaev/quran/database/DB_Doshlorg;->db_path_and_base:Ljava/lang/String;

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/database/DB_Doshlorg$DBHelper;-><init>(Ling/galgaev/quran/database/DB_Doshlorg;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    iput-object v0, p0, Ling/galgaev/quran/database/DB_Doshlorg;->mDBHelper:Ling/galgaev/quran/database/DB_Doshlorg$DBHelper;

    .line 59
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Doshlorg;->mDBHelper:Ling/galgaev/quran/database/DB_Doshlorg$DBHelper;

    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Doshlorg$DBHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/database/DB_Doshlorg;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    return-void
.end method


# virtual methods
.method public checkAndOpen()V
    .locals 9

    const-string v0, "dosh.to1"

    const-string v1, "Error copying database"

    const-string v2, "myLogs"

    const-string v3, "\u0421\u041e\u0417\u0414\u0410\u0422\u042c \u0421\u041e\u0417\u0414\u0410\u0422\u042c \u0421\u041e\u0417\u0414\u0410\u0422\u042c \u0421\u041e\u0417\u0414\u0410\u0422\u042c \u0411\u0410\u0417\u0423  DOSH"

    .line 252
    invoke-static {v2, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    iget-object v2, p0, Ling/galgaev/quran/database/DB_Doshlorg;->db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

    iget-object v3, p0, Ling/galgaev/quran/database/DB_Doshlorg;->db_path_and_base:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ling/galgaev/quran/database/DB_FileHelper;->checkDataBase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 256
    invoke-direct {p0}, Ling/galgaev/quran/database/DB_Doshlorg;->open()V

    goto :goto_0

    .line 258
    :cond_0
    new-instance v2, Ling/galgaev/quran/database/DB_Doshlorg$DBHelper;

    iget-object v5, p0, Ling/galgaev/quran/database/DB_Doshlorg;->ctx:Landroid/content/Context;

    iget-object v6, p0, Ling/galgaev/quran/database/DB_Doshlorg;->db_path_and_base:Ljava/lang/String;

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v3, v2

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Ling/galgaev/quran/database/DB_Doshlorg$DBHelper;-><init>(Ling/galgaev/quran/database/DB_Doshlorg;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    iput-object v2, p0, Ling/galgaev/quran/database/DB_Doshlorg;->mDBHelper:Ling/galgaev/quran/database/DB_Doshlorg$DBHelper;

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 262
    :try_start_0
    iget-object v4, p0, Ling/galgaev/quran/database/DB_Doshlorg;->mDBHelper:Ling/galgaev/quran/database/DB_Doshlorg$DBHelper;

    invoke-virtual {v4}, Ling/galgaev/quran/database/DB_Doshlorg$DBHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v4

    iput-object v4, p0, Ling/galgaev/quran/database/DB_Doshlorg;->mDB:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 265
    :try_start_1
    iget-object v4, p0, Ling/galgaev/quran/database/DB_Doshlorg;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 266
    iget-object v4, p0, Ling/galgaev/quran/database/DB_Doshlorg;->db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

    iget-object v5, p0, Ling/galgaev/quran/database/DB_Doshlorg;->db_path:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v4, v0, v5, v3, v2}, Ling/galgaev/quran/database/DB_FileHelper;->copyDataBase(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ling/galgaev/quran/intrface/UnzipSteps;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :goto_0
    return-void

    .line 268
    :catch_0
    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0, v1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception v4

    .line 265
    :try_start_2
    iget-object v5, p0, Ling/galgaev/quran/database/DB_Doshlorg;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 266
    iget-object v5, p0, Ling/galgaev/quran/database/DB_Doshlorg;->db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

    iget-object v6, p0, Ling/galgaev/quran/database/DB_Doshlorg;->db_path:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v5, v0, v6, v3, v2}, Ling/galgaev/quran/database/DB_FileHelper;->copyDataBase(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ling/galgaev/quran/intrface/UnzipSteps;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 270
    throw v4

    .line 268
    :catch_1
    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0, v1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public close()V
    .locals 1

    .line 66
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Doshlorg;->mDBHelper:Ling/galgaev/quran/database/DB_Doshlorg$DBHelper;

    if-eqz v0, :cond_0

    .line 67
    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Doshlorg$DBHelper;->close()V

    :cond_0
    return-void
.end method

.method public getAllVariant(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "word= \'"

    const-string v3, "root= \'"

    const-string v4, "\'"

    :try_start_0
    const-string v5, "myLogs"

    .line 182
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getAllVariant COLUMN_ROOT"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, " OR "

    .line 184
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 185
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Ling/galgaev/quran/database/DB_Doshlorg;->cutAR:Ling/galgaev/quran/common/ArabicNormalizer;

    invoke-virtual {v3, v1}, Ling/galgaev/quran/common/ArabicNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 186
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "letters= \'"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Ling/galgaev/quran/database/DB_Doshlorg;->cutAR:Ling/galgaev/quran/common/ArabicNormalizer;

    invoke-virtual {v8, v1}, Ling/galgaev/quran/common/ArabicNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 187
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 188
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Ling/galgaev/quran/database/DB_Doshlorg;->cutAR:Ling/galgaev/quran/common/ArabicNormalizer;

    invoke-virtual {v2, v1}, Ling/galgaev/quran/common/ArabicNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 191
    iget-object v9, v0, Ling/galgaev/quran/database/DB_Doshlorg;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v10, "words"

    iget-object v11, v0, Ling/galgaev/quran/database/DB_Doshlorg;->columns:[Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-virtual/range {v9 .. v16}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    const/4 v1, 0x0

    return-object v1
.end method

.method public getLetter(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 11

    .line 136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0418\u0449\u0435\u043c  getLetter  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "word = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\' OR "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "letters"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " = \'"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "root"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 142
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0418\u0449\u0435\u043c COLUMN_LETTERS "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    iget-object v3, p0, Ling/galgaev/quran/database/DB_Doshlorg;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v4, "words"

    iget-object v5, p0, Ling/galgaev/quran/database/DB_Doshlorg;->columns:[Ljava/lang/String;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v3 .. v10}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getOneAyaRaw(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 2

    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SELECT * FROM words WHERE letters = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\'"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 223
    :try_start_0
    iget-object v1, p0, Ling/galgaev/quran/database/DB_Doshlorg;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v1, p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    return-object v0
.end method

.method public getRoot(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 9

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0418\u0449\u0435\u043c  getRoot  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "word = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' OR "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "root"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "= \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "letters"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " = \'"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Ling/galgaev/quran/database/DB_Doshlorg;->cutAR:Ling/galgaev/quran/common/ArabicNormalizer;

    invoke-virtual {v4, p1}, Ling/galgaev/quran/common/ArabicNormalizer;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\'"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 125
    :try_start_0
    iget-object v1, p0, Ling/galgaev/quran/database/DB_Doshlorg;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v2, "words"

    iget-object v3, p0, Ling/galgaev/quran/database/DB_Doshlorg;->columns:[Ljava/lang/String;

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

.method public declared-synchronized getWordDicTrans(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    monitor-enter p0

    .line 78
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Doshlorg;->allForOneWord:Ljava/lang/StringBuilder;

    const v1, 0x7fffffff

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    const-string v0, "root"

    .line 83
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 84
    invoke-virtual {p0, p1}, Ling/galgaev/quran/database/DB_Doshlorg;->getRoot(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p2

    goto :goto_0

    :cond_0
    const-string v0, "letters"

    .line 85
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    if-eqz p1, :cond_1

    .line 86
    invoke-virtual {p0, p1}, Ling/galgaev/quran/database/DB_Doshlorg;->getLetter(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p2

    goto :goto_0

    .line 88
    :cond_1
    invoke-virtual {p0, p1}, Ling/galgaev/quran/database/DB_Doshlorg;->getAllVariant(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p2

    :goto_0
    const-string v0, "myLogs"

    .line 92
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "--\u2192 dbase"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_3

    .line 93
    invoke-interface {p2}, Landroid/database/Cursor;->getCount()I

    move-result p1

    const/4 v0, 0x1

    if-lt p1, v0, :cond_3

    .line 94
    invoke-interface {p2}, Landroid/database/Cursor;->moveToFirst()Z

    .line 96
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/database/DB_Doshlorg;->allForOneWord:Ljava/lang/StringBuilder;

    const-string v0, "<font color=\"#ade6ac\"><big>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p2, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "</big></font><br>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x2

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "<br>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    invoke-interface {p2}, Landroid/database/Cursor;->moveToNext()Z

    move-result p1

    if-nez p1, :cond_2

    .line 109
    invoke-interface {p2}, Landroid/database/Cursor;->close()V

    .line 113
    :cond_3
    iget-object p1, p0, Ling/galgaev/quran/database/DB_Doshlorg;->allForOneWord:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method
