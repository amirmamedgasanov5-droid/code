.class public Ling/galgaev/quran/iodata/ChteciOutDb;
.super Ljava/lang/Object;
.source "ChteciOutDb.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/iodata/ChteciOutDb$DBHelper;
    }
.end annotation


# static fields
.field static final ARRAY:Ljava/lang/String; = "array"

.field private static final BASE_TABLE_NAME:Ljava/lang/String; = "kalyama"

.field public static final COLUMN_AYA:Ljava/lang/String; = "aya"

.field public static final COLUMN_AYA_AND:Ljava/lang/String; = " AND aya = "

.field public static final COLUMN_ID:Ljava/lang/String; = "_id"

.field public static final COLUMN_KALAMA:Ljava/lang/String; = "kalyama"

.field public static final COLUMN_KALAMA_AND:Ljava/lang/String; = " AND kalyama = "

.field public static final COLUMN_SURA:Ljava/lang/String; = "sura"

.field public static final COLUMN_SURA_RAVNO:Ljava/lang/String; = "sura = "

.field public static final COLUMN_TIME:Ljava/lang/String; = "val"

.field private static final DB_NAME:Ljava/lang/String; = "dosh.ha"

.field private static final DB_PATH:Ljava/lang/String; = "/data/data/ing.galgaev.quran/databases/"

.field private static final DB_VERSION:I = 0x1

.field public static final FILES_CHTECI:[Ljava/lang/String;

.field private static final KEY_AYA:Ljava/lang/String; = "ayah"

.field private static final KEY_SURA:Ljava/lang/String; = "surah"

.field static final PACKAGE:Ljava/lang/String; = "ing.galgaev.quran"

.field static final RES_WORDS:Ljava/lang/String; = "s"

.field public static final TABLES_CHTECI:[Ljava/lang/String;

.field public static final TAG_ID:Ljava/lang/String; = "tag_id"

.field static final UNDERSCORE:Ljava/lang/String; = "_"


# instance fields
.field private chtec:Ljava/lang/String;

.field columns:[Ljava/lang/String;

.field ctx:Landroid/content/Context;

.field private mDB:Landroid/database/sqlite/SQLiteDatabase;

.field private mDBHelper:Ling/galgaev/quran/iodata/ChteciOutDb$DBHelper;

.field selection:Ljava/lang/StringBuilder;


# direct methods
.method static constructor <clinit>()V
    .locals 15

    const/16 v0, 0xc

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "C1"

    aput-object v3, v1, v2

    const/4 v3, 0x1

    const-string v4, "C2"

    aput-object v4, v1, v3

    const/4 v4, 0x2

    const-string v5, "C3"

    aput-object v5, v1, v4

    const/4 v5, 0x3

    const-string v6, "C4"

    aput-object v6, v1, v5

    const/4 v6, 0x4

    const-string v7, "C5"

    aput-object v7, v1, v6

    const/4 v7, 0x5

    const-string v8, "C6"

    aput-object v8, v1, v7

    const/4 v8, 0x6

    const-string v9, "C7"

    aput-object v9, v1, v8

    const/4 v9, 0x7

    const-string v10, "C8"

    aput-object v10, v1, v9

    const/16 v10, 0x8

    const-string v11, "C9"

    aput-object v11, v1, v10

    const/16 v11, 0x9

    const-string v12, "C10"

    aput-object v12, v1, v11

    const/16 v12, 0xa

    const-string v13, "C11"

    aput-object v13, v1, v12

    const/16 v13, 0xb

    const-string v14, "C12"

    aput-object v14, v1, v13

    .line 35
    sput-object v1, Ling/galgaev/quran/iodata/ChteciOutDb;->TABLES_CHTECI:[Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Husary_Muallim_128kbps"

    aput-object v1, v0, v2

    const-string v1, "Mohammad_al_Tablaway_128kbps"

    aput-object v1, v0, v3

    const-string v1, "Abu_Bakr_Ash-Shaatree_128kbps"

    aput-object v1, v0, v4

    const-string v1, "Alafasy_128kbps"

    aput-object v1, v0, v5

    const-string v1, "Abdul_Basit_Mujawwad_128kbps"

    aput-object v1, v0, v6

    const-string v1, "Abdul_Basit_Murattal_64kbps"

    aput-object v1, v0, v7

    const-string v1, "Hani_Rifai_192kbps"

    aput-object v1, v0, v8

    const-string v1, "Abdurrahmaan_As-Sudais_192kbps"

    aput-object v1, v0, v9

    const-string v1, "Husary_64kbps"

    aput-object v1, v0, v10

    const-string v1, "Minshawy_Mujawwad_192kbps"

    aput-object v1, v0, v11

    const-string v1, "Minshawy_Murattal_128kbps"

    aput-object v1, v0, v12

    const-string v1, "Saood_ash-Shuraym_128kbps"

    aput-object v1, v0, v13

    .line 37
    sput-object v0, Ling/galgaev/quran/iodata/ChteciOutDb;->FILES_CHTECI:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    sget-object v0, Ling/galgaev/quran/iodata/ChteciOutDb;->FILES_CHTECI:[Ljava/lang/String;

    const/4 v1, 0x3

    aget-object v0, v0, v1

    iput-object v0, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->chtec:Ljava/lang/String;

    .line 164
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->selection:Ljava/lang/StringBuilder;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "_id"

    aput-object v2, v0, v1

    .line 169
    iput-object v0, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->columns:[Ljava/lang/String;

    .line 90
    iput-object p1, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->ctx:Landroid/content/Context;

    .line 91
    invoke-direct {p0}, Ling/galgaev/quran/iodata/ChteciOutDb;->start()V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/iodata/ChteciOutDb;)Landroid/database/sqlite/SQLiteDatabase;
    .locals 0

    .line 33
    iget-object p0, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    return-object p0
.end method

.method private copyDataBase()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 275
    new-instance v0, Ljava/io/FileInputStream;

    const-string v1, "/data/data/ing.galgaev.quran/databases/dosh.ha"

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 278
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->ctx:Landroid/content/Context;

    invoke-static {v2}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "dosh.ha"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 281
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x400

    new-array v1, v1, [B

    .line 286
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    const/4 v4, 0x0

    .line 287
    invoke-virtual {v2, v1, v4, v3}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 291
    :cond_0
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 292
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 293
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method private sortingJson(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 5

    .line 218
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 219
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 222
    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    const/4 v3, 0x0

    .line 223
    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 224
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 227
    :cond_0
    new-instance v3, Ling/galgaev/quran/iodata/ChteciOutDb$1;

    invoke-direct {v3, p0}, Ling/galgaev/quran/iodata/ChteciOutDb$1;-><init>(Ling/galgaev/quran/iodata/ChteciOutDb;)V

    invoke-static {v1, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 260
    :goto_1
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge p1, v3, :cond_1

    .line 261
    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 265
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_1
    return-object v0
.end method

.method private start()V
    .locals 2

    .line 96
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/ing.galgaev.quran/databases/dosh.ha"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 97
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 98
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    const-string v0, "myLogs"

    const-string v1, "\u0423\u0434\u0430\u043b\u0438\u043b \u043f\u0440\u0435\u0434. \u0431\u0430\u0437\u0443"

    .line 99
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/iodata/ChteciOutDb;->openDB()V

    .line 103
    invoke-direct {p0}, Ling/galgaev/quran/iodata/ChteciOutDb;->zapolnitChtec()V

    return-void
.end method

.method private zapolnitChtec()V
    .locals 14

    const-string v0, "ayah"

    const-string v1, "surah"

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 112
    :goto_0
    :try_start_0
    sget-object v4, Ling/galgaev/quran/iodata/ChteciOutDb;->FILES_CHTECI:[Ljava/lang/String;

    array-length v4, v4

    if-ge v3, v4, :cond_2

    .line 114
    sget-object v4, Ling/galgaev/quran/iodata/ChteciOutDb;->FILES_CHTECI:[Ljava/lang/String;

    aget-object v4, v4, v3

    iput-object v4, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->chtec:Ljava/lang/String;

    .line 116
    invoke-virtual {p0}, Ling/galgaev/quran/iodata/ChteciOutDb;->loadJSONFromAsset()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Ling/galgaev/quran/iodata/ChteciOutDb;->sortingJson(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    const/4 v5, 0x0

    .line 118
    :goto_1
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_1

    .line 119
    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "myLogs"

    .line 121
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0421\u043e\u0437\u0434\u0430\u044e ... "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->chtec:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    const-string v7, "segments"

    .line 124
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    const/4 v8, 0x0

    .line 126
    :goto_2
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_0

    .line 127
    invoke-virtual {v7, v8}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v9

    .line 129
    new-instance v10, Landroid/content/ContentValues;

    invoke-direct {v10}, Landroid/content/ContentValues;-><init>()V

    const-string v11, "tag_id"

    .line 131
    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {p0, v12, v13, v8}, Ling/galgaev/quran/iodata/ChteciOutDb;->getBookmarkID(III)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v10, v11, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v11, "val"

    const/4 v12, 0x2

    .line 132
    invoke-virtual {v9, v12}, Lorg/json/JSONArray;->getInt(I)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v10, v11, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 136
    iget-object v9, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    sget-object v11, Ling/galgaev/quran/iodata/ChteciOutDb;->TABLES_CHTECI:[Ljava/lang/String;

    aget-object v11, v11, v3

    const/4 v12, 0x0

    invoke-virtual {v9, v11, v12, v10}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :catch_1
    move-exception v0

    .line 151
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 154
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V

    .line 155
    iget-object v0, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 158
    :try_start_2
    invoke-direct {p0}, Ling/galgaev/quran/iodata/ChteciOutDb;->copyDataBase()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_3

    :catch_2
    move-exception v0

    .line 160
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_3
    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 313
    iget-object v0, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->mDBHelper:Ling/galgaev/quran/iodata/ChteciOutDb$DBHelper;

    if-eqz v0, :cond_0

    .line 314
    invoke-virtual {v0}, Ling/galgaev/quran/iodata/ChteciOutDb$DBHelper;->close()V

    :cond_0
    return-void
.end method

.method public getBookmarkID(III)I
    .locals 10

    .line 172
    iget-object v0, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->selection:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    const v2, 0x7fffffff

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 176
    iget-object v0, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->selection:Ljava/lang/StringBuilder;

    const-string v2, "sura = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " AND aya = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " AND kalyama = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 p1, 0x0

    .line 184
    :try_start_0
    iget-object v2, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v3, "kalyama"

    iget-object v4, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->columns:[Ljava/lang/String;

    iget-object p2, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->selection:Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    const/4 p2, -0x1

    if-eqz p1, :cond_0

    .line 186
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p3

    if-eqz p3, :cond_0

    .line 187
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const/4 p3, -0x1

    :goto_0
    if-eqz p1, :cond_1

    .line 190
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_1
    if-ne p3, p2, :cond_2

    .line 194
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u0437\u0430\u043f\u0440\u043e\u0441 \u043e\u0448\u0438\u0431\u043a\u0430!!! "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->selection:Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "myLogs"

    invoke-static {p2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return p3

    :catchall_0
    move-exception p2

    if-eqz p1, :cond_3

    .line 190
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 191
    :cond_3
    throw p2
.end method

.method public loadJSONFromAsset()Ljava/lang/String;
    .locals 3

    .line 202
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->chtec:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".json"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 203
    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v1

    .line 204
    new-array v1, v1, [B

    .line 205
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    .line 206
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 207
    new-instance v0, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 209
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public openDB()V
    .locals 8

    const-string v0, "myLogs"

    const-string v1, "\u0411\u0430\u0437\u0430 \u0430\u0434\u0440\u0435\u0441 /data/data/ing.galgaev.quran/databases/dosh.ha"

    .line 303
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 304
    new-instance v0, Ling/galgaev/quran/iodata/ChteciOutDb$DBHelper;

    iget-object v4, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->ctx:Landroid/content/Context;

    const-string v5, "/data/data/ing.galgaev.quran/databases/dosh.ha"

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/iodata/ChteciOutDb$DBHelper;-><init>(Ling/galgaev/quran/iodata/ChteciOutDb;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    iput-object v0, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->mDBHelper:Ling/galgaev/quran/iodata/ChteciOutDb$DBHelper;

    .line 305
    iget-object v0, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->mDBHelper:Ling/galgaev/quran/iodata/ChteciOutDb$DBHelper;

    invoke-virtual {v0}, Ling/galgaev/quran/iodata/ChteciOutDb$DBHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    .line 307
    iget-object v0, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 308
    iget-object v0, p0, Ling/galgaev/quran/iodata/ChteciOutDb;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->setLockingEnabled(Z)V

    return-void
.end method
