.class public Ling/galgaev/quran/database/DB_Local_Text;
.super Ljava/lang/Object;
.source "DB_Local_Text.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/database/DB_Local_Text$DBHelper;
    }
.end annotation


# static fields
.field public static final COLUMN_AYA_INNER:Ljava/lang/String; = "aya"

.field public static final COLUMN_AYA_QA:Ljava/lang/String; = "c1ayah"

.field public static final COLUMN_PRIMARY_QA:Ljava/lang/String; = "c3primary"

.field public static final COLUMN_SURA_INNER:Ljava/lang/String; = "sura"

.field public static final COLUMN_SURA_QA:Ljava/lang/String; = "c0sura"

.field public static final COLUMN_TEXT_INNER:Ljava/lang/String; = "text"

.field public static final COLUMN_TEXT_QA:Ljava/lang/String; = "c2text"

.field public static final DB_NAME_KASIR_RU:Ljava/lang/String; = "tafkasir.ha"

.field public static final DB_NAME_SAADI_RU:Ljava/lang/String; = "asaaditaf.ha"

.field private static final DB_TABLE_INNER:Ljava/lang/String; = "tafsir"

.field private static final DB_TABLE_QA:Ljava/lang/String; = "verses_content"

.field private static final DB_VERSION:I = 0x1


# instance fields
.field private column_aya:Ljava/lang/String;

.field private column_sura:Ljava/lang/String;

.field private column_text:Ljava/lang/String;

.field private final db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

.field private db_name:Ljava/lang/String;

.field private db_path:Ljava/lang/String;

.field private db_path_and_base:Ljava/lang/String;

.field private db_table:Ljava/lang/String;

.field private isLocaleDB:Z

.field private final kol_aya_v_surah:[I

.field private final mCtx:Landroid/content/Context;

.field private mDB:Landroid/database/sqlite/SQLiteDatabase;

.field private mDBHelper:Ling/galgaev/quran/database/DB_Local_Text$DBHelper;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "tafsir"

    .line 57
    iput-object v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_table:Ljava/lang/String;

    const-string v0, "sura"

    .line 58
    iput-object v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->column_sura:Ljava/lang/String;

    const-string v0, "aya"

    .line 59
    iput-object v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->column_aya:Ljava/lang/String;

    const-string v0, "text"

    .line 60
    iput-object v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->column_text:Ljava/lang/String;

    const/4 v0, 0x1

    .line 174
    iput-boolean v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->isLocaleDB:Z

    .line 64
    iput-object p1, p0, Ling/galgaev/quran/database/DB_Local_Text;->mCtx:Landroid/content/Context;

    .line 65
    new-instance v0, Ling/galgaev/quran/database/DB_FileHelper;

    invoke-direct {v0, p1}, Ling/galgaev/quran/database/DB_FileHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

    .line 66
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0335e6

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/database/DB_Local_Text;->kol_aya_v_surah:[I

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/database/DB_Local_Text;)Landroid/content/Context;
    .locals 0

    .line 24
    iget-object p0, p0, Ling/galgaev/quran/database/DB_Local_Text;->mCtx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/database/DB_Local_Text;)Landroid/database/sqlite/SQLiteDatabase;
    .locals 0

    .line 24
    iget-object p0, p0, Ling/galgaev/quran/database/DB_Local_Text;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    return-object p0
.end method

.method private beginWork(Ljava/lang/String;)V
    .locals 0

    .line 155
    invoke-virtual {p0}, Ling/galgaev/quran/database/DB_Local_Text;->close()V

    .line 156
    invoke-direct {p0, p1}, Ling/galgaev/quran/database/DB_Local_Text;->setDB_Attribute(Ljava/lang/String;)V

    .line 158
    invoke-virtual {p0}, Ling/galgaev/quran/database/DB_Local_Text;->checkAndOpen()V

    return-void
.end method

.method private dbExits()V
    .locals 2

    .line 166
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_path_and_base:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 167
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "myLogs"

    const-string v1, "\u0412\u044b\u0431\u0440\u0430\u043d\u043d\u0430\u044f \u0431\u0430\u0437\u0430 \u041e\u0448\u0438\u0431\u043a\u0430, \u0441\u043a\u0438\u0434\u044b\u0432\u0430\u044e \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0443 \u043d\u0430 \u0440\u0443_\u0430\u0441\u0441\u0430\u0434\u0438"

    .line 168
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "asaaditaf.ha"

    .line 169
    invoke-direct {p0, v0}, Ling/galgaev/quran/database/DB_Local_Text;->setDB_StructureLocale(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private errorDataMsg(Ljava/lang/String;)V
    .locals 2

    .line 394
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Ling/galgaev/quran/database/DB_Local_Text;->mCtx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 395
    new-instance v1, Ling/galgaev/quran/database/DB_Local_Text$1;

    invoke-direct {v1, p0, p1}, Ling/galgaev/quran/database/DB_Local_Text$1;-><init>(Ling/galgaev/quran/database/DB_Local_Text;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private setDB_Attribute(Ljava/lang/String;)V
    .locals 3

    const-string v0, ""

    .line 178
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "asaaditaf.ha"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    if-eqz v0, :cond_0

    .line 179
    invoke-direct {p0, v1}, Ling/galgaev/quran/database/DB_Local_Text;->setDB_StructureLocale(Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "tafkasir.ha"

    .line 183
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_KASIR_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    if-eqz v1, :cond_1

    .line 184
    invoke-direct {p0, v0}, Ling/galgaev/quran/database/DB_Local_Text;->setDB_StructureLocale(Ljava/lang/String;)V

    return-void

    .line 188
    :cond_1
    invoke-direct {p0, p1}, Ling/galgaev/quran/database/DB_Local_Text;->setDB_StructureQuranAndroidApp(Ljava/lang/String;)V

    return-void
.end method

.method private setDB_StructureLocale(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    .line 192
    iput-boolean v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->isLocaleDB:Z

    .line 193
    iput-object p1, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_name:Ljava/lang/String;

    .line 195
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->mCtx:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_path:Ljava/lang/String;

    .line 196
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041f\u0443\u0442\u044c \u0411\u0410\u0417\u042b "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->mCtx:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_path_and_base:Ljava/lang/String;

    .line 200
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u0410\u0434\u0440\u0435\u0441 \u0411\u0410\u0417\u042b "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_path_and_base:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "tafsir"

    .line 201
    iput-object p1, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_table:Ljava/lang/String;

    const-string p1, "sura"

    .line 202
    iput-object p1, p0, Ling/galgaev/quran/database/DB_Local_Text;->column_sura:Ljava/lang/String;

    const-string p1, "aya"

    .line 203
    iput-object p1, p0, Ling/galgaev/quran/database/DB_Local_Text;->column_aya:Ljava/lang/String;

    const-string p1, "text"

    .line 204
    iput-object p1, p0, Ling/galgaev/quran/database/DB_Local_Text;->column_text:Ljava/lang/String;

    return-void
.end method

.method private setDB_StructureQuranAndroidApp(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    .line 210
    iput-boolean v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->isLocaleDB:Z

    .line 211
    iput-object p1, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_name:Ljava/lang/String;

    .line 213
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ling/galgaev/quran/database/DB_Local_Text;->mCtx:Landroid/content/Context;

    invoke-static {v1}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "dbx/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_path:Ljava/lang/String;

    .line 215
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_path_and_base:Ljava/lang/String;

    const-string p1, "verses_content"

    .line 217
    iput-object p1, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_table:Ljava/lang/String;

    const-string p1, "c0sura"

    .line 218
    iput-object p1, p0, Ling/galgaev/quran/database/DB_Local_Text;->column_sura:Ljava/lang/String;

    const-string p1, "c1ayah"

    .line 219
    iput-object p1, p0, Ling/galgaev/quran/database/DB_Local_Text;->column_aya:Ljava/lang/String;

    const-string p1, "c2text"

    .line 220
    iput-object p1, p0, Ling/galgaev/quran/database/DB_Local_Text;->column_text:Ljava/lang/String;

    return-void
.end method

.method private zatichka(I)[Ljava/lang/String;
    .locals 3

    .line 292
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->mCtx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ADEL:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "array"

    const-string v2, "ing.galgaev.quran"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 293
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->mCtx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public checkAndOpen()V
    .locals 10

    const-string v0, "dosh.to1"

    const-string v1, "\u041e\u0448\u0438\u0431\u043a\u0430: \u0434\u0430\u043d\u043d\u044b\u0435 \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0435\u043d\u044b"

    .line 87
    iget-object v2, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

    iget-object v3, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_path_and_base:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ling/galgaev/quran/database/DB_FileHelper;->checkDataBase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 90
    invoke-virtual {p0}, Ling/galgaev/quran/database/DB_Local_Text;->open()V

    goto :goto_1

    .line 92
    :cond_0
    iget-boolean v2, p0, Ling/galgaev/quran/database/DB_Local_Text;->isLocaleDB:Z

    const-string v3, "myLogs"

    if-eqz v2, :cond_1

    const-string v2, "\u0421\u041e\u0417\u0414\u0410\u0422\u042c \u0421\u041e\u0417\u0414\u0410\u0422\u042c \u0421\u041e\u0417\u0414\u0410\u0422\u042c \u0421\u041e\u0417\u0414\u0410\u0422\u042c }{ A"

    .line 93
    invoke-static {v3, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    new-instance v2, Ling/galgaev/quran/database/DB_Local_Text$DBHelper;

    iget-object v6, p0, Ling/galgaev/quran/database/DB_Local_Text;->mCtx:Landroid/content/Context;

    iget-object v7, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_path_and_base:Ljava/lang/String;

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object v4, v2

    move-object v5, p0

    invoke-direct/range {v4 .. v9}, Ling/galgaev/quran/database/DB_Local_Text$DBHelper;-><init>(Ling/galgaev/quran/database/DB_Local_Text;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    iput-object v2, p0, Ling/galgaev/quran/database/DB_Local_Text;->mDBHelper:Ling/galgaev/quran/database/DB_Local_Text$DBHelper;

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 98
    :try_start_0
    iget-object v4, p0, Ling/galgaev/quran/database/DB_Local_Text;->mDBHelper:Ling/galgaev/quran/database/DB_Local_Text$DBHelper;

    invoke-virtual {v4}, Ling/galgaev/quran/database/DB_Local_Text$DBHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v4

    iput-object v4, p0, Ling/galgaev/quran/database/DB_Local_Text;->mDB:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 101
    :try_start_1
    iget-object v4, p0, Ling/galgaev/quran/database/DB_Local_Text;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 102
    iget-object v4, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

    iget-object v5, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_path:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v4, v0, v5, v3, v2}, Ling/galgaev/quran/database/DB_FileHelper;->copyDataBase(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ling/galgaev/quran/intrface/UnzipSteps;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 104
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 105
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    iget-object v2, p0, Ling/galgaev/quran/database/DB_Local_Text;->mCtx:Landroid/content/Context;

    invoke-direct {v0, v2, v1}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    :catchall_0
    move-exception v4

    .line 101
    :try_start_2
    iget-object v5, p0, Ling/galgaev/quran/database/DB_Local_Text;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 102
    iget-object v5, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_fileCop:Ling/galgaev/quran/database/DB_FileHelper;

    iget-object v6, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_path:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v5, v0, v6, v3, v2}, Ling/galgaev/quran/database/DB_FileHelper;->copyDataBase(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ling/galgaev/quran/intrface/UnzipSteps;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    .line 104
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 105
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    iget-object v2, p0, Ling/galgaev/quran/database/DB_Local_Text;->mCtx:Landroid/content/Context;

    invoke-direct {v0, v2, v1}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 108
    :goto_0
    throw v4

    :cond_1
    const-string v0, "!!!!!!!!!!!!! \u0412\u043d\u0435\u0448\u043d\u0430\u044f \u0431\u0430\u0437\u0430 \u043f\u0440\u043e\u0431\u043b\u0435\u043c\u0430 \u0447\u0442\u0435\u043d\u0438\u044f, \u043b\u0443\u0447\u0448\u0435 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c \u0441\u043d\u043e\u0432\u0430?"

    .line 110
    invoke-static {v3, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method public close()V
    .locals 1

    .line 80
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->mDBHelper:Ling/galgaev/quran/database/DB_Local_Text$DBHelper;

    if-eqz v0, :cond_0

    .line 81
    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Local_Text$DBHelper;->close()V

    :cond_0
    return-void
.end method

.method public getAllMushaf()Landroid/database/Cursor;
    .locals 8

    .line 136
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    iget-object v1, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_table:Ljava/lang/String;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    iget-object v4, p0, Ling/galgaev/quran/database/DB_Local_Text;->column_sura:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    iget-object v4, p0, Ling/galgaev/quran/database/DB_Local_Text;->column_aya:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    iget-object v4, p0, Ling/galgaev/quran/database/DB_Local_Text;->column_text:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMushafAllStringByNameDB(Ljava/lang/String;)[[Ljava/lang/String;
    .locals 0

    .line 149
    invoke-direct {p0, p1}, Ling/galgaev/quran/database/DB_Local_Text;->beginWork(Ljava/lang/String;)V

    .line 150
    invoke-virtual {p0}, Ling/galgaev/quran/database/DB_Local_Text;->getMushafArray()[[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getMushafArray()[[Ljava/lang/String;
    .locals 10

    const/16 v0, 0x72

    new-array v1, v0, [[Ljava/lang/String;

    const/4 v2, 0x0

    .line 307
    :try_start_0
    invoke-virtual {p0}, Ling/galgaev/quran/database/DB_Local_Text;->getAllMushaf()Landroid/database/Cursor;

    move-result-object v3

    .line 308
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v0, :cond_1

    .line 312
    iget-object v6, p0, Ling/galgaev/quran/database/DB_Local_Text;->kol_aya_v_surah:[I

    aget v6, v6, v5

    .line 313
    new-array v7, v6, [Ljava/lang/String;

    aput-object v7, v1, v5

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v6, :cond_0

    .line 320
    aget-object v8, v1, v5

    const/4 v9, 0x2

    invoke-interface {v3, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v7

    .line 321
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 328
    :cond_1
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/database/CursorIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v0

    .line 349
    invoke-virtual {v0}, Landroid/database/CursorIndexOutOfBoundsException;->printStackTrace()V

    .line 350
    new-instance v1, Ljava/lang/Exception;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0431\u0430\u0437\u044b: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 351
    check-cast v2, [[Ljava/lang/String;

    return-object v2

    :catch_1
    move-exception v0

    .line 335
    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    .line 337
    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u041e\u0448\u0438\u0431\u043a\u0430 \u0431\u0430\u0437\u044b: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 338
    invoke-virtual {v1, v3}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_2

    :catch_2
    move-exception v3

    .line 340
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    .line 343
    :goto_2
    new-instance v3, Ljava/io/PrintWriter;

    invoke-direct {v3, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v0, v3}, Ljava/lang/NullPointerException;->printStackTrace(Ljava/io/PrintWriter;)V

    const-string v0, "\u041e\u0448\u0438\u0431\u043a\u0430: \u0447\u0442\u0435\u043d\u0438\u044f \u0434\u0430\u043d\u043d\u044b\u0445!"

    .line 346
    invoke-direct {p0, v0}, Ling/galgaev/quran/database/DB_Local_Text;->errorDataMsg(Ljava/lang/String;)V

    .line 347
    check-cast v2, [[Ljava/lang/String;

    return-object v2
.end method

.method public getMushafByOneSura()[[Ljava/lang/String;
    .locals 11

    const-string v0, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0431\u0430\u0437\u044b: "

    const/4 v1, 0x0

    const/16 v2, 0x72

    :try_start_0
    new-array v3, v2, [[Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v2, :cond_1

    .line 363
    iget-object v6, p0, Ling/galgaev/quran/database/DB_Local_Text;->kol_aya_v_surah:[I

    aget v6, v6, v5

    new-array v6, v6, [Ljava/lang/String;

    aput-object v6, v3, v5

    add-int/lit8 v6, v5, 0x1

    .line 365
    invoke-virtual {p0, v6}, Ling/galgaev/quran/database/DB_Local_Text;->getOneSura(I)Landroid/database/Cursor;

    move-result-object v7

    .line 366
    invoke-interface {v7}, Landroid/database/Cursor;->moveToFirst()Z

    const/4 v8, 0x0

    .line 368
    :goto_1
    invoke-interface {v7}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v9

    if-nez v9, :cond_0

    .line 370
    aget-object v9, v3, v5

    const/4 v10, 0x2

    invoke-interface {v7, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v8

    .line 371
    invoke-interface {v7}, Landroid/database/Cursor;->moveToNext()Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 375
    :cond_0
    invoke-interface {v7}, Landroid/database/Cursor;->close()V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/database/CursorIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    move v5, v6

    goto :goto_0

    :cond_1
    return-object v3

    :catch_0
    move-exception v2

    .line 387
    invoke-virtual {v2}, Landroid/database/CursorIndexOutOfBoundsException;->printStackTrace()V

    .line 388
    new-instance v3, Ljava/lang/Exception;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_name:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    .line 389
    check-cast v1, [[Ljava/lang/String;

    return-object v1

    :catch_1
    move-exception v2

    .line 381
    invoke-virtual {v2}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 382
    new-instance v3, Ljava/lang/Exception;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_name:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    const-string v0, "\u041e\u0448\u0438\u0431\u043a\u0430: \u043d\u0435\u0442 \u043f\u0440\u0430\u0432 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u0447\u0442\u0435\u043d\u0438\u044e \u0434\u0430\u043d\u043d\u044b\u0445!"

    .line 383
    invoke-direct {p0, v0}, Ling/galgaev/quran/database/DB_Local_Text;->errorDataMsg(Ljava/lang/String;)V

    .line 385
    check-cast v1, [[Ljava/lang/String;

    return-object v1
.end method

.method public getOneSura(I)Landroid/database/Cursor;
    .locals 8

    .line 127
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    iget-object v1, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_table:Ljava/lang/String;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    iget-object v4, p0, Ling/galgaev/quran/database/DB_Local_Text;->column_sura:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    iget-object v4, p0, Ling/galgaev/quran/database/DB_Local_Text;->column_aya:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    iget-object v4, p0, Ling/galgaev/quran/database/DB_Local_Text;->column_text:Ljava/lang/String;

    aput-object v4, v2, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Ling/galgaev/quran/database/DB_Local_Text;->column_sura:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getSuraArStringByNameDB(Ljava/lang/String;I)[Ljava/lang/String;
    .locals 0

    .line 144
    invoke-direct {p0, p1}, Ling/galgaev/quran/database/DB_Local_Text;->beginWork(Ljava/lang/String;)V

    .line 145
    invoke-virtual {p0, p2}, Ling/galgaev/quran/database/DB_Local_Text;->getSuraStringArray(I)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getSuraStringArray(I)[Ljava/lang/String;
    .locals 4

    .line 252
    :try_start_0
    invoke-virtual {p0, p1}, Ling/galgaev/quran/database/DB_Local_Text;->getOneSura(I)Landroid/database/Cursor;

    move-result-object v0

    .line 253
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 255
    iget-object v1, p0, Ling/galgaev/quran/database/DB_Local_Text;->kol_aya_v_surah:[I

    add-int/lit8 v2, p1, -0x1

    aget v1, v1, v2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    .line 257
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v3

    if-nez v3, :cond_0

    const/4 v3, 0x2

    .line 259
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 261
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 265
    :cond_0
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v0

    .line 272
    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    .line 274
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u041e\u0448\u0438\u0431\u043a\u0430 \u0431\u0430\u0437\u044b: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 275
    invoke-virtual {v1, v2}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v2

    .line 277
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 280
    :goto_1
    new-instance v2, Ljava/io/PrintWriter;

    invoke-direct {v2, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v0, v2}, Ljava/lang/NullPointerException;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 282
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041e\u0448\u0438\u0431\u043a\u0430: \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u0434\u0430\u043d\u043d\u044b\u043c! "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ling/galgaev/quran/database/DB_Local_Text;->errorDataMsg(Ljava/lang/String;)V

    .line 284
    invoke-direct {p0, p1}, Ling/galgaev/quran/database/DB_Local_Text;->zatichka(I)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public open()V
    .locals 8

    .line 71
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0411\u0430\u0437\u0430 \u0430\u0434\u0440\u0435\u0441 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_path_and_base:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    new-instance v0, Ling/galgaev/quran/database/DB_Local_Text$DBHelper;

    iget-object v4, p0, Ling/galgaev/quran/database/DB_Local_Text;->mCtx:Landroid/content/Context;

    iget-object v5, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_path_and_base:Ljava/lang/String;

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/database/DB_Local_Text$DBHelper;-><init>(Ling/galgaev/quran/database/DB_Local_Text;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    iput-object v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->mDBHelper:Ling/galgaev/quran/database/DB_Local_Text$DBHelper;

    .line 75
    iget-object v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->mDBHelper:Ling/galgaev/quran/database/DB_Local_Text$DBHelper;

    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Local_Text$DBHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    return-void
.end method

.method public setDB_StructureAcademyApp(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 9

    const/4 v0, 0x0

    .line 224
    iput-boolean v0, p0, Ling/galgaev/quran/database/DB_Local_Text;->isLocaleDB:Z

    .line 225
    iput-object p1, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_name:Ljava/lang/String;

    .line 227
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/database/DB_Local_Text;->mCtx:Landroid/content/Context;

    invoke-static {v2}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "dbx/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_path:Ljava/lang/String;

    .line 229
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_path:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/database/DB_Local_Text;->db_path_and_base:Ljava/lang/String;

    .line 237
    invoke-virtual {p0}, Ling/galgaev/quran/database/DB_Local_Text;->checkAndOpen()V

    .line 240
    iget-object v1, p0, Ling/galgaev/quran/database/DB_Local_Text;->mDB:Landroid/database/sqlite/SQLiteDatabase;

    const/4 p1, 0x4

    new-array v3, p1, [Ljava/lang/String;

    const-string p1, "surah"

    aput-object p1, v3, v0

    const-string p1, "ayah"

    const/4 v0, 0x1

    aput-object p1, v3, v0

    const-string p1, "word_number"

    const/4 v0, 0x2

    aput-object p1, v3, v0

    const-string p1, "text"

    const/4 v0, 0x3

    aput-object p1, v3, v0

    const-string v2, "words"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method
