.class public Ling/galgaev/quran/database/DB_Corpus;
.super Ljava/lang/Object;
.source "DB_Corpus.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/database/DB_Corpus$DBHelper;
    }
.end annotation


# static fields
.field public static final COLUMN_AR1:Ljava/lang/String; = "ar1"

.field public static final COLUMN_AR2:Ljava/lang/String; = "ar2"

.field public static final COLUMN_AR3:Ljava/lang/String; = "ar3"

.field public static final COLUMN_AR4:Ljava/lang/String; = "ar4"

.field public static final COLUMN_AR5:Ljava/lang/String; = "ar5"

.field public static final COLUMN_AYAH:Ljava/lang/String; = "ayah"

.field public static final COLUMN_COUNT:Ljava/lang/String; = "count"

.field public static final COLUMN_ID:Ljava/lang/String; = "id"

.field public static final COLUMN_LEMMA:Ljava/lang/String; = "lemma"

.field public static final COLUMN_POS1:Ljava/lang/String; = "pos1"

.field public static final COLUMN_POS2:Ljava/lang/String; = "pos2"

.field public static final COLUMN_POS3:Ljava/lang/String; = "pos3"

.field public static final COLUMN_POS4:Ljava/lang/String; = "pos4"

.field public static final COLUMN_POS5:Ljava/lang/String; = "pos5"

.field public static final COLUMN_ROOT_AR:Ljava/lang/String; = "root_ar"

.field public static final COLUMN_SURAH:Ljava/lang/String; = "surah"

.field public static final COLUMN_VERB_TYPE:Ljava/lang/String; = "verb_type"

.field public static final COLUMN_VERF_FORM:Ljava/lang/String; = "verf_form"

.field public static final COLUMN_WORD:Ljava/lang/String; = "word"

.field private static final DB_NAME:Ljava/lang/String; = "corpus.ha"

.field private static final DB_PATH:Ljava/lang/String; = "/data/data/ing.galgaev.quran/databases/"

.field private static final DB_TABLE_MAIN:Ljava/lang/String; = "corpus"

.field public static final DB_TABLE_VERBS_FORMS:Ljava/lang/String; = "verbs_with_six_forms"

.field private static final DB_VERSION:I = 0x9

.field public static final VF_COLUMN_ACTIVE_PARTICIPLE:Ljava/lang/String; = "active_participle"

.field public static final VF_COLUMN_IMPERATIVE:Ljava/lang/String; = "imperative"

.field public static final VF_COLUMN_IMPERFECT:Ljava/lang/String; = "imperfect"

.field public static final VF_COLUMN_PASSIVE_PARTICIPLE:Ljava/lang/String; = "passive_participle"

.field public static final VF_COLUMN_PERFECT:Ljava/lang/String; = "perfect"

.field public static final VF_COLUMN_ROOT:Ljava/lang/String; = "root"

.field public static final VF_COLUMN_VERBAL_NOUN:Ljava/lang/String; = "verbal_noun"

.field public static final VF_COLUMN_VERB_TYPE:Ljava/lang/String; = "verb_type"


# instance fields
.field allForOneWord:Ljava/lang/StringBuilder;

.field private final ctx:Landroid/content/Context;

.field cutAR:Ling/galgaev/quran/common/ArabicNormalizer;

.field private final db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

.field private final db_path:Ljava/lang/String;

.field private final db_path_and_base:Ljava/lang/String;

.field private mDB:Landroid/database/sqlite/SQLiteDatabase;

.field private mDBHelper:Ling/galgaev/quran/database/DB_Corpus$DBHelper;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    new-instance v0, Ling/galgaev/quran/common/ArabicNormalizer;

    invoke-direct {v0}, Ling/galgaev/quran/common/ArabicNormalizer;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/database/DB_Corpus;->cutAR:Ling/galgaev/quran/common/ArabicNormalizer;

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/database/DB_Corpus;->allForOneWord:Ljava/lang/StringBuilder;

    .line 97
    iput-object p1, p0, Ling/galgaev/quran/database/DB_Corpus;->ctx:Landroid/content/Context;

    .line 98
    new-instance v0, Ling/galgaev/quran/database/DB_FileHelper;

    invoke-direct {v0, p1}, Ling/galgaev/quran/database/DB_FileHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/database/DB_Corpus;->db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

    const-string v0, "corpus.ha"

    .line 99
    invoke-virtual {p1, v0}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/database/DB_Corpus;->db_path_and_base:Ljava/lang/String;

    .line 100
    iget-object p1, p0, Ling/galgaev/quran/database/DB_Corpus;->db_path_and_base:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/database/DB_Corpus;->db_path:Ljava/lang/String;

    return-void
.end method

.method private setFilds(Landroid/database/Cursor;Ling/galgaev/quran/objects/GramFromdb;I)V
    .locals 1

    const-string v0, "ar1"

    .line 232
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ling/galgaev/quran/objects/GramFromdb;->setAr1(Ljava/lang/String;)V

    const-string v0, "pos1"

    .line 233
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ling/galgaev/quran/objects/GramFromdb;->setPos1(Ljava/lang/String;)V

    const/4 v0, 0x2

    if-eq p3, v0, :cond_3

    const/4 v0, 0x3

    if-eq p3, v0, :cond_2

    const/4 v0, 0x4

    if-eq p3, v0, :cond_1

    const/4 v0, 0x5

    if-eq p3, v0, :cond_0

    goto :goto_0

    :cond_0
    const-string p3, "ar5"

    .line 236
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p3

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ling/galgaev/quran/objects/GramFromdb;->setAr5(Ljava/lang/String;)V

    const-string p3, "pos5"

    .line 237
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p3

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ling/galgaev/quran/objects/GramFromdb;->setPos5(Ljava/lang/String;)V

    :cond_1
    const-string p3, "ar4"

    .line 239
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p3

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ling/galgaev/quran/objects/GramFromdb;->setAr4(Ljava/lang/String;)V

    const-string p3, "pos4"

    .line 240
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p3

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ling/galgaev/quran/objects/GramFromdb;->setPos4(Ljava/lang/String;)V

    :cond_2
    const-string p3, "ar3"

    .line 242
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p3

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ling/galgaev/quran/objects/GramFromdb;->setAr3(Ljava/lang/String;)V

    const-string p3, "pos3"

    .line 243
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p3

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ling/galgaev/quran/objects/GramFromdb;->setPos3(Ljava/lang/String;)V

    :cond_3
    const-string p3, "ar2"

    .line 245
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p3

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ling/galgaev/quran/objects/GramFromdb;->setAr2(Ljava/lang/String;)V

    const-string p3, "pos2"

    .line 246
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p3

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ling/galgaev/quran/objects/GramFromdb;->setPos2(Ljava/lang/String;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public checkAndOpen()V
    .locals 9

    const-string v0, "dosh.to1"

    const-string v1, "Error copying database"

    const-string v2, "myLogs"

    const-string v3, "\u0421\u041e\u0417\u0414\u0410\u0422\u042c \u0421\u041e\u0417\u0414\u0410\u0422\u042c \u0421\u041e\u0417\u0414\u0410\u0422\u042c \u0421\u041e\u0417\u0414\u0410\u0422\u042c \u0411\u0410\u0417\u0423  DOSH"

    .line 257
    invoke-static {v2, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    iget-object v2, p0, Ling/galgaev/quran/database/DB_Corpus;->db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

    iget-object v3, p0, Ling/galgaev/quran/database/DB_Corpus;->db_path_and_base:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ling/galgaev/quran/database/DB_FileHelper;->checkDataBase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 261
    invoke-virtual {p0}, Ling/galgaev/quran/database/DB_Corpus;->open()V

    goto :goto_0

    .line 263
    :cond_0
    new-instance v2, Ling/galgaev/quran/database/DB_Corpus$DBHelper;

    iget-object v5, p0, Ling/galgaev/quran/database/DB_Corpus;->ctx:Landroid/content/Context;

    iget-object v6, p0, Ling/galgaev/quran/database/DB_Corpus;->db_path_and_base:Ljava/lang/String;

    const/4 v7, 0x0

    const/16 v8, 0x9

    move-object v3, v2

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Ling/galgaev/quran/database/DB_Corpus$DBHelper;-><init>(Ling/galgaev/quran/database/DB_Corpus;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    iput-object v2, p0, Ling/galgaev/quran/database/DB_Corpus;->mDBHelper:Ling/galgaev/quran/database/DB_Corpus$DBHelper;

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 267
    :try_start_0
    iget-object v4, p0, Ling/galgaev/quran/database/DB_Corpus;->mDBHelper:Ling/galgaev/quran/database/DB_Corpus$DBHelper;

    invoke-virtual {v4}, Ling/galgaev/quran/database/DB_Corpus$DBHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v4

    iput-object v4, p0, Ling/galgaev/quran/database/DB_Corpus;->mDB:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 270
    :try_start_1
    iget-object v4, p0, Ling/galgaev/quran/database/DB_Corpus;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 271
    iget-object v4, p0, Ling/galgaev/quran/database/DB_Corpus;->db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

    iget-object v5, p0, Ling/galgaev/quran/database/DB_Corpus;->db_path:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v4, v0, v5, v3, v2}, Ling/galgaev/quran/database/DB_FileHelper;->copyDataBase(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ling/galgaev/quran/intrface/UnzipSteps;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :goto_0
    return-void

    .line 273
    :catch_0
    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0, v1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception v4

    .line 270
    :try_start_2
    iget-object v5, p0, Ling/galgaev/quran/database/DB_Corpus;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 271
    iget-object v5, p0, Ling/galgaev/quran/database/DB_Corpus;->db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

    iget-object v6, p0, Ling/galgaev/quran/database/DB_Corpus;->db_path:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v5, v0, v6, v3, v2}, Ling/galgaev/quran/database/DB_FileHelper;->copyDataBase(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ling/galgaev/quran/intrface/UnzipSteps;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 275
    throw v4

    .line 273
    :catch_1
    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0, v1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public close()V
    .locals 1

    .line 117
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Corpus;->mDBHelper:Ling/galgaev/quran/database/DB_Corpus$DBHelper;

    if-eqz v0, :cond_0

    .line 118
    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Corpus$DBHelper;->close()V

    :cond_0
    return-void
.end method

.method public getGrammarAyaArray(II)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/GramFromdb;",
            ">;"
        }
    .end annotation

    .line 194
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/database/DB_Corpus;->getOneAya(II)Landroid/database/Cursor;

    move-result-object p1

    .line 195
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "-!!!- Cursor  = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "myLogs"

    invoke-static {v0, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_1

    .line 199
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_1

    .line 201
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 205
    :cond_0
    new-instance v0, Ling/galgaev/quran/objects/GramFromdb;

    invoke-direct {v0}, Ling/galgaev/quran/objects/GramFromdb;-><init>()V

    const-string v1, "count"

    .line 206
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 208
    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/GramFromdb;->setCont(I)V

    .line 209
    invoke-direct {p0, p1, v0, v1}, Ling/galgaev/quran/database/DB_Corpus;->setFilds(Landroid/database/Cursor;Ling/galgaev/quran/objects/GramFromdb;I)V

    const-string v1, "surah"

    .line 211
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/GramFromdb;->setnSura(I)V

    const-string v1, "ayah"

    .line 212
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/GramFromdb;->setnAya(I)V

    const-string v1, "word"

    .line 213
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/GramFromdb;->setnWord(I)V

    const-string v1, "root_ar"

    .line 216
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/GramFromdb;->setRoot_ar(Ljava/lang/String;)V

    const-string v1, "lemma"

    .line 217
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/GramFromdb;->setLemma(Ljava/lang/String;)V

    const-string v1, "verb_type"

    .line 218
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/GramFromdb;->setVerb_type(Ljava/lang/String;)V

    const-string v1, "verf_form"

    .line 219
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/GramFromdb;->setVerf_form(Ljava/lang/String;)V

    .line 222
    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 223
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-nez v0, :cond_0

    .line 224
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_1
    return-object p2
.end method

.method public getOneAya(II)Landroid/database/Cursor;
    .locals 9

    .line 172
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "surah = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " AND "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "ayah"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 174
    iget-object v1, p0, Ling/galgaev/quran/database/DB_Corpus;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v2, "corpus"

    const/4 v3, 0x0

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

.method public getOneSura(I)Landroid/database/Cursor;
    .locals 10

    .line 161
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "surah = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 163
    iget-object v2, p0, Ling/galgaev/quran/database/DB_Corpus;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v3, "corpus"

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getOneWord(III)Landroid/database/Cursor;
    .locals 11

    const-string v0, " = "

    const-string v1, " AND "

    .line 183
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "surah = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "ayah"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "word"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 185
    iget-object v3, p0, Ling/galgaev/quran/database/DB_Corpus;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const-string v4, "corpus"

    const/4 v5, 0x0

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

.method public declared-synchronized getWord(III)Ljava/lang/String;
    .locals 3

    monitor-enter p0

    .line 127
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Corpus;->allForOneWord:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    const v2, 0x7fffffff

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 128
    invoke-virtual {p0, p1, p2, p3}, Ling/galgaev/quran/database/DB_Corpus;->getOneWord(III)Landroid/database/Cursor;

    move-result-object p1

    const-string p2, "count"

    .line 131
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p2

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getInt(I)I

    const-string p2, "myLogs"

    .line 133
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Cursor c =  "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    .line 135
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result p2

    const/4 p3, 0x1

    if-lt p2, p3, :cond_1

    .line 136
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 138
    :cond_0
    iget-object p2, p0, Ling/galgaev/quran/database/DB_Corpus;->allForOneWord:Ljava/lang/StringBuilder;

    const-string p3, "<font color=\"#ade6ac\"><big>"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p3, 0x3

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "</big></font><br>"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p3, 0x2

    invoke-interface {p1, p3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "<br>"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2

    if-nez p2, :cond_0

    .line 151
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 155
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/database/DB_Corpus;->allForOneWord:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_1

    :goto_0
    throw p1

    :goto_1
    goto :goto_0
.end method

.method public open()V
    .locals 8

    .line 109
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0411\u0430\u0437\u0430 \u0421\u043b\u043e\u0432\u0430\u0440\u044c \u0430\u0434\u0440\u0435\u0441 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/database/DB_Corpus;->db_path_and_base:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    new-instance v0, Ling/galgaev/quran/database/DB_Corpus$DBHelper;

    iget-object v4, p0, Ling/galgaev/quran/database/DB_Corpus;->ctx:Landroid/content/Context;

    iget-object v5, p0, Ling/galgaev/quran/database/DB_Corpus;->db_path_and_base:Ljava/lang/String;

    const/4 v6, 0x0

    const/16 v7, 0x9

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/database/DB_Corpus$DBHelper;-><init>(Ling/galgaev/quran/database/DB_Corpus;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    iput-object v0, p0, Ling/galgaev/quran/database/DB_Corpus;->mDBHelper:Ling/galgaev/quran/database/DB_Corpus$DBHelper;

    .line 111
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Corpus;->mDBHelper:Ling/galgaev/quran/database/DB_Corpus$DBHelper;

    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Corpus$DBHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/database/DB_Corpus;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    return-void
.end method
