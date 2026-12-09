.class public Ling/galgaev/quran/dialog/DialogMushaf;
.super Landroidx/appcompat/app/AppCompatDialogFragment;
.source "DialogMushaf.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;
    }
.end annotation


# static fields
.field public static final AUDIO_PREF_KEY:Ljava/lang/String; = "audio_pref"

.field public static final DB_TXT_FOLDER:Ljava/lang/String; = "dbx/"

.field public static final DB_URL_BEGIN:Ljava/lang/String; = "http://s757007813.onlinehome.us/txt/dbx/"

.field public static final DIALOG_FRAGMENT_PROGRESS:I = 0x2711

.field public static final DIALOG_PROGRESS_DB_TXT:Ljava/lang/String; = "text_version"

.field public static final DIALOG_PROGRESS_LOCAL_PATH:Ljava/lang/String; = "data_locale_path"

.field public static final DIALOG_PROGRESS_TXT_KEY_TYPE:Ljava/lang/String; = "text_type"

.field public static final DIALOG_PROGRESS_URL:Ljava/lang/String; = "data_url"

.field public static final DIALOG_PROGRESS_ZIP_FILE:Ljava/lang/String; = "file_in_zip"

.field public static final MULTI_TEXTS_DEF:Ljava/lang/String;

.field public static final MULTI_TEXTS_KEY:Ljava/lang/String; = "Text_On_arr"

.field public static final MUSHAF_KEY:Ljava/lang/String; = "Choose_Quran_text"

.field public static final PEREVOD_KEY:Ljava/lang/String; = "Choose_Perevod"

.field public static final TAFSIR_KEY:Ljava/lang/String; = "Choose_Tafsir"

.field public static final TEXT_ARABIC:Ljava/lang/String; = "Choose_Quran_text"

.field public static final TEXT_CHANGE_VER:Ljava/lang/String; = "whatext"

.field public static final TEXT_PEREVOD:Ljava/lang/String; = "Choose_Perevod"

.field public static final TEXT_TAFSIR:Ljava/lang/String; = "Choose_Tafsir"

.field public static final TITLES_FIND_IN:[I

.field private static VAI_QURAN_DIR:Ljava/lang/String;

.field public static final VALUES_FIND_IN:[Ljava/lang/String;


# instance fields
.field final LOG_TAG:Ljava/lang/String;

.field final TITLES_PEREVODI:[I

.field final TITLES_TAFSIRS:[I

.field final VALUES_PEREVODI:[Ljava/lang/String;

.field final VALUES_TAFSIRS:[Ljava/lang/String;

.field curentText:Ljava/lang/String;

.field lvMain:Landroid/widget/ListView;

.field mushafValAr:[Ljava/lang/String;

.field mushafValArMore:[Ljava/lang/String;

.field private prishol_Ot:Ljava/lang/String;

.field private prishol_Ot_Audio:Ljava/lang/String;

.field sPref:Landroid/content/SharedPreferences;

.field private textsList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field titlesAr:[I

.field titlesArMore:[I

.field titlesLV:[I

.field titlesMushaf_ListMiX:[I

.field valMushaf_ListMiX:[Ljava/lang/String;

.field valuesLV:[Ljava/lang/String;

.field private whatTextChoose:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 17

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_NEW:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ADEL:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_KASIR_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf;->MULTI_TEXTS_DEF:Ljava/lang/String;

    const/16 v0, 0xf

    new-array v1, v0, [Ljava/lang/String;

    .line 190
    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_NEW:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ADEL:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/4 v5, 0x2

    aput-object v2, v1, v5

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/4 v6, 0x3

    aput-object v2, v1, v6

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_KASIR_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/4 v7, 0x4

    aput-object v2, v1, v7

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/4 v8, 0x5

    aput-object v2, v1, v8

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_BAGHAWY_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/4 v9, 0x6

    aput-object v2, v1, v9

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_WASEET_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/4 v10, 0x7

    aput-object v2, v1, v10

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_QURTUBI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/16 v11, 0x8

    aput-object v2, v1, v11

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_MUYASSAR_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/16 v12, 0x9

    aput-object v2, v1, v12

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_TABARI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/16 v13, 0xa

    aput-object v2, v1, v13

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_TANWEER_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/16 v14, 0xb

    aput-object v2, v1, v14

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_MUSAYEV_AZ:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/16 v15, 0xc

    aput-object v2, v1, v15

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ENGLISH_SAHIN_INT:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/16 v16, 0xd

    aput-object v2, v1, v16

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ENGLISH_KHAN_HILALI:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/16 v16, 0xe

    aput-object v2, v1, v16

    sput-object v1, Ling/galgaev/quran/dialog/DialogMushaf;->VALUES_FIND_IN:[Ljava/lang/String;

    new-array v0, v0, [I

    .line 191
    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v1, v0, v3

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_NEW:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v1, v0, v4

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ADEL:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v1, v0, v5

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ENGLISH_SAHIN_INT:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v1, v0, v6

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ENGLISH_KHAN_HILALI:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v1, v0, v7

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v1, v0, v8

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_KASIR_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v1, v0, v9

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v1, v0, v10

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_KASIR_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v1, v0, v11

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_QURTUBI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v1, v0, v12

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_TABARI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v1, v0, v13

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_TANWEER_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v1, v0, v14

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_BAGHAWY_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v1, v0, v15

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_WASEET_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    const/16 v2, 0xd

    aput v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_MUYASSAR_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    const/16 v2, 0xe

    aput v1, v0, v2

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf;->TITLES_FIND_IN:[I

    return-void
.end method

.method public constructor <init>()V
    .locals 13

    .line 75
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatDialogFragment;-><init>()V

    const/16 v0, 0x9

    new-array v1, v0, [Ljava/lang/String;

    .line 171
    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS_ING:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/4 v5, 0x2

    aput-object v2, v1, v5

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/4 v6, 0x3

    aput-object v2, v1, v6

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_SIMPLE_EXCH:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/4 v7, 0x4

    aput-object v2, v1, v7

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_TURKI:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/4 v8, 0x5

    aput-object v2, v1, v8

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_ME:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/4 v9, 0x6

    aput-object v2, v1, v9

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/4 v10, 0x7

    aput-object v2, v1, v10

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_CLEAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/16 v11, 0x8

    aput-object v2, v1, v11

    iput-object v1, p0, Ling/galgaev/quran/dialog/DialogMushaf;->mushafValArMore:[Ljava/lang/String;

    new-array v1, v0, [I

    .line 172
    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v3

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS_ING:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v4

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v5

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v6

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_SIMPLE_EXCH:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v7

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_TURKI:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v8

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_ME:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v9

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v10

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_CLEAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v11

    iput-object v1, p0, Ling/galgaev/quran/dialog/DialogMushaf;->titlesArMore:[I

    new-array v1, v10, [Ljava/lang/String;

    .line 175
    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v2, v1, v3

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v2, v1, v4

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_SIMPLE_EXCH:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v2, v1, v5

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_TURKI:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v2, v1, v6

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_ME:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v2, v1, v7

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v2, v1, v8

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_CLEAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v2, v1, v9

    iput-object v1, p0, Ling/galgaev/quran/dialog/DialogMushaf;->mushafValAr:[Ljava/lang/String;

    new-array v1, v10, [I

    .line 176
    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v3

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v4

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_SIMPLE_EXCH:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v5

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_TURKI:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v6

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_ME:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v7

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v8

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_CLEAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v9

    iput-object v1, p0, Ling/galgaev/quran/dialog/DialogMushaf;->titlesAr:[I

    new-array v1, v8, [Ljava/lang/String;

    .line 179
    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_SIMPLE_EXCH:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v2, v1, v3

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v2, v1, v4

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_ME:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v2, v1, v5

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_TURKI:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v2, v1, v6

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v2, v1, v7

    iput-object v1, p0, Ling/galgaev/quran/dialog/DialogMushaf;->valMushaf_ListMiX:[Ljava/lang/String;

    new-array v1, v8, [I

    .line 180
    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_SIMPLE_EXCH:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v3

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v4

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_ME:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v5

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_TURKI:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v6

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v7

    iput-object v1, p0, Ling/galgaev/quran/dialog/DialogMushaf;->titlesMushaf_ListMiX:[I

    new-array v1, v9, [Ljava/lang/String;

    .line 182
    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v2, v1, v3

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_NEW:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v2, v1, v4

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ADEL:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v2, v1, v5

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_MUSAYEV_AZ:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v2, v1, v6

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ENGLISH_SAHIN_INT:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v2, v1, v7

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ENGLISH_KHAN_HILALI:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v2, v1, v8

    iput-object v1, p0, Ling/galgaev/quran/dialog/DialogMushaf;->VALUES_PEREVODI:[Ljava/lang/String;

    new-array v1, v9, [I

    .line 183
    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v3

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_NEW:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v4

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ADEL:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v5

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_MUSAYEV_AZ:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v6

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ENGLISH_SAHIN_INT:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v7

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ENGLISH_KHAN_HILALI:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v8

    iput-object v1, p0, Ling/galgaev/quran/dialog/DialogMushaf;->TITLES_PEREVODI:[I

    const/16 v1, 0xa

    new-array v2, v1, [Ljava/lang/String;

    .line 185
    sget-object v12, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v12, v12, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v12, v2, v3

    sget-object v12, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_KASIR_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v12, v12, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v12, v2, v4

    sget-object v12, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v12, v12, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v12, v2, v5

    sget-object v12, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_KASIR_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v12, v12, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v12, v2, v6

    sget-object v12, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_QURTUBI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v12, v12, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v12, v2, v7

    sget-object v12, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_TABARI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v12, v12, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v12, v2, v8

    sget-object v12, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_TANWEER_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v12, v12, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v12, v2, v9

    sget-object v12, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_BAGHAWY_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v12, v12, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v12, v2, v10

    sget-object v12, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_WASEET_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v12, v12, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v12, v2, v11

    sget-object v12, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_MUYASSAR_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v12, v12, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    aput-object v12, v2, v0

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->VALUES_TAFSIRS:[Ljava/lang/String;

    new-array v1, v1, [I

    .line 186
    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v3

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_KASIR_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v4

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v5

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_KASIR_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v6

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_QURTUBI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v7

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_TABARI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v8

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_TANWEER_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v9

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_BAGHAWY_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v10

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_WASEET_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v11

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_MUYASSAR_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    aput v2, v1, v0

    iput-object v1, p0, Ling/galgaev/quran/dialog/DialogMushaf;->TITLES_TAFSIRS:[I

    const-string v0, "myLogs"

    .line 282
    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/dialog/DialogMushaf;)Ljava/util/List;
    .locals 0

    .line 75
    iget-object p0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->textsList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/dialog/DialogMushaf;Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences$Editor;Z)V
    .locals 0

    .line 75
    invoke-direct {p0, p1, p2, p3, p4}, Ling/galgaev/quran/dialog/DialogMushaf;->checkAndSet(Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences$Editor;Z)V

    return-void
.end method

.method private checkAndSet(Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences$Editor;Z)V
    .locals 2

    .line 680
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1, p2}, Ling/galgaev/quran/dialog/DialogMushaf;->dbPathMaker(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 682
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 684
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->isSingleChoice()Z

    move-result p4

    if-eqz p4, :cond_0

    .line 685
    invoke-interface {p3, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 688
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogMushaf;->textsList:Ljava/util/List;

    const-string p2, ";"

    invoke-static {p2, p1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "Text_On_arr"

    .line 689
    invoke-interface {p3, p2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 692
    :goto_0
    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    .line 695
    :cond_1
    invoke-direct {p0, p1, p2, p4}, Ling/galgaev/quran/dialog/DialogMushaf;->dowloadDialog(Ljava/lang/String;Ljava/lang/String;Z)V

    :goto_1
    return-void
.end method

.method private static contains([II)Z
    .locals 4

    .line 760
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget v3, p0, v2

    if-ne v3, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static dbPathMaker(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 734
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf;->VAI_QURAN_DIR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "dbx/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz p0, :cond_0

    .line 737
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 740
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u0410\u0434\u0440\u0435\u0441 \u0431\u0430\u0437\u044b \u0414\u0430\u043d\u043d\u044b\u0445 - "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "myLogs"

    invoke-static {p1, p0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private dowloadDialog(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 4

    .line 701
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "connectivity"

    .line 702
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 703
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 705
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p3, :cond_0

    const-string v0, ".zip"

    goto :goto_0

    :cond_0
    const-string v0, ""

    .line 710
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041f\u0440\u043e\u0431\u0443\u044e \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2, p2}, Ling/galgaev/quran/dialog/DialogMushaf;->dbPathMaker(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 712
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "http://s757007813.onlinehome.us/txt/dbx/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 713
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-static {v3, p2}, Ling/galgaev/quran/dialog/DialogMushaf;->dbPathMaker(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 p1, 0x1

    aput-object p2, v2, p1

    const/4 p1, 0x2

    aput-object v1, v2, p1

    const/4 p1, 0x3

    aput-object v0, v2, p1

    .line 721
    invoke-static {p3, v2}, Ling/galgaev/quran/dialog/DialogDowloadProgress;->newInstance(Z[Ljava/lang/String;)Ling/galgaev/quran/dialog/DialogDowloadProgress;

    move-result-object p1

    const/16 p2, 0x2711

    .line 722
    invoke-virtual {p1, p0, p2}, Landroidx/fragment/app/DialogFragment;->setTargetFragment(Landroidx/fragment/app/Fragment;I)V

    .line 723
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p2

    const-string p3, "DialogDowloadProgress"

    invoke-virtual {p1, p2, p3}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    goto :goto_1

    .line 727
    :cond_1
    new-instance p1, Ling/galgaev/quran/saview/VaiToast;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const/16 p3, 0x50

    const/16 v0, 0x64

    const-string v1, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0418\u043d\u0442\u0435\u0440\u043d\u0435\u0442"

    invoke-direct {p1, p2, v1, p3, v0}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    :goto_1
    return-void
.end method

.method private getKeyIndex([Ljava/lang/String;Ljava/lang/String;)I
    .locals 4

    .line 769
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v3, p1, v1

    .line 770
    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return v2
.end method

.method public static isArabicText(Ljava/lang/String;)Z
    .locals 1

    .line 254
    invoke-static {p0}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->getByKey(Ljava/lang/String;)Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    move-result-object p0

    .line 256
    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$2;->$SwitchMap$ing$galgaev$quran$dialog$DialogMushaf$Mushaf:[I

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    const/4 p0, 0x0

    return p0

    :pswitch_0
    const/4 p0, 0x1

    return p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x12
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static isExistDB(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    .line 781
    :try_start_0
    invoke-static {p1}, Ling/galgaev/quran/dialog/DialogMushaf;->isLocalTextData(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 784
    :cond_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "dbx/"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 785
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isLocalTextData(Ljava/lang/String;)Z
    .locals 2

    .line 224
    invoke-static {p0}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->getByKey(Ljava/lang/String;)Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    move-result-object v0

    .line 226
    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$2;->$SwitchMap$ing$galgaev$quran$dialog$DialogMushaf$Mushaf:[I

    invoke-virtual {v0}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/16 v1, 0xc

    if-eq v0, v1, :cond_0

    const/16 v1, 0xd

    if-eq v0, v1, :cond_0

    .line 232
    invoke-static {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->isTextFromRes(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isTextFromRes(Ljava/lang/String;)Z
    .locals 1

    .line 201
    invoke-static {p0}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->getByKey(Ljava/lang/String;)Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    move-result-object p0

    .line 203
    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$2;->$SwitchMap$ing$galgaev$quran$dialog$DialogMushaf$Mushaf:[I

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return p0

    :pswitch_0
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static isZipFile(Ljava/lang/String;)Z
    .locals 1

    .line 238
    invoke-static {p0}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->getByKey(Ljava/lang/String;)Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    move-result-object p0

    .line 240
    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$2;->$SwitchMap$ing$galgaev$quran$dialog$DialogMushaf$Mushaf:[I

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x1

    return p0

    :pswitch_0
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0xe
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private setArabicFontTafsir(Landroid/content/SharedPreferences$Editor;)V
    .locals 2

    const-string v0, "ChooseFont_Tafsir"

    const-string v1, "fonts/Quran_1.ttf"

    .line 666
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 667
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static setDefWordChtec(Landroid/content/Context;Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;)V
    .locals 8

    .line 748
    sget-object v0, Ling/galgaev/quran/activity/AudioDlg_Activity;->CHTECI_WORDS_INDX:[I

    const-string v1, "Indx_Chtec_Interval"

    const/4 v2, -0x1

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v0, v2}, Ling/galgaev/quran/dialog/DialogMushaf;->contains([II)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "Last_SelectedChtecInterval"

    const-string v2, "Husary_Muallim_128kbps"

    .line 752
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "SelectedChtecInterval"

    invoke-interface {p2, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const/16 v0, 0x1f

    const-string v2, "Last_Indx_Chtec_Interval"

    .line 753
    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    invoke-interface {p2, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 755
    new-instance v2, Ling/galgaev/quran/saview/VaiToast;

    const/16 v5, 0x50

    const/16 v6, 0x64

    const/4 v7, 0x0

    const-string v4, "C\u043f\u0438\u0441\u043e\u043a \u0447\u0442\u0435\u0446\u043e\u0432 - \u041f\u043e\u0441\u043b\u043e\u0432\u043d\u043e\u0439 \u041c\u0443\u0441\u0445\u0430\u0444"

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;III)V

    :goto_0
    return-void
.end method

.method private setFistChecked()V
    .locals 5

    .line 304
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->isSingleChoice()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 305
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->lvMain:Landroid/widget/ListView;

    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->valuesLV:[Ljava/lang/String;

    iget-object v3, p0, Ling/galgaev/quran/dialog/DialogMushaf;->curentText:Ljava/lang/String;

    invoke-direct {p0, v2, v3}, Ling/galgaev/quran/dialog/DialogMushaf;->getKeyIndex([Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2, v1}, Landroid/widget/ListView;->setItemChecked(IZ)V

    goto :goto_2

    :cond_0
    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 308
    :goto_0
    iget-object v3, p0, Ling/galgaev/quran/dialog/DialogMushaf;->valuesLV:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 309
    iget-object v3, p0, Ling/galgaev/quran/dialog/DialogMushaf;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v3, v2, v0}, Landroid/widget/ListView;->setItemChecked(IZ)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 311
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->textsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 312
    iget-object v3, p0, Ling/galgaev/quran/dialog/DialogMushaf;->lvMain:Landroid/widget/ListView;

    iget-object v4, p0, Ling/galgaev/quran/dialog/DialogMushaf;->valuesLV:[Ljava/lang/String;

    invoke-direct {p0, v4, v2}, Ling/galgaev/quran/dialog/DialogMushaf;->getKeyIndex([Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v3, v2, v1}, Landroid/widget/ListView;->setItemChecked(IZ)V

    goto :goto_1

    :cond_2
    :goto_2
    return-void
.end method

.method public static setRuFontPerevod(Landroid/content/SharedPreferences$Editor;)V
    .locals 2

    .line 672
    sget-object v0, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_23:Ljava/lang/String;

    const-string v1, "ChooseFont_Tafsir"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 673
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static textAvailableCheck(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 799
    invoke-static {p0, p1}, Ling/galgaev/quran/dialog/DialogMushaf;->isExistDB(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    move-object p1, p2

    :cond_0
    return-object p1
.end method


# virtual methods
.method isSingleChoice()Z
    .locals 2

    .line 463
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getChoiceMode()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 7

    const/16 v0, 0x2711

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    if-ne p2, p1, :cond_1

    const-string p1, "text_type"

    .line 813
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "text_version"

    .line 814
    invoke-virtual {p3, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 817
    iget-object p3, p0, Ling/galgaev/quran/dialog/DialogMushaf;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogMushaf;->isZipFile(Ljava/lang/String;)Z

    move-result v0

    invoke-direct {p0, p1, p2, p3, v0}, Ling/galgaev/quran/dialog/DialogMushaf;->checkAndSet(Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences$Editor;Z)V

    goto :goto_0

    :cond_1
    if-nez p2, :cond_2

    .line 821
    new-instance v1, Ling/galgaev/quran/saview/VaiToast;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const p1, 0x7f100178

    invoke-virtual {p0, p1}, Ling/galgaev/quran/dialog/DialogMushaf;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x50

    const/16 v5, 0x64

    const/4 v6, 0x0

    invoke-direct/range {v1 .. v6}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;III)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 488
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatDialogFragment;->onCancel(Landroid/content/DialogInterface;)V

    const-string p1, "myLogs"

    const-string v0, "Dialog 1: onCancel"

    .line 489
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 469
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f090058

    if-eq p1, v0, :cond_1

    const v0, 0x7f090065

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 472
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->dismiss()V

    goto :goto_0

    .line 476
    :cond_1
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->dismiss()V

    :goto_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 6

    .line 325
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->getDialog()Landroid/app/Dialog;

    move-result-object p3

    const-string v0, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043c\u0443\u0441\u0445\u0430\u0444"

    invoke-virtual {p3, v0}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    const/4 p3, 0x0

    const v0, 0x7f0c004e

    .line 326
    invoke-virtual {p1, v0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const-string p2, "myLogs"

    const-string v0, "\u0421\u041e\u0417\u0414\u0410\u041d\u0418\u0415 \u0424\u0420\u0410\u0413\u041c\u0415\u041d\u0422\u0410  DIALOG MUSHAF"

    .line 328
    invoke-static {p2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 329
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    .line 333
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Ling/galgaev/quran/dialog/DialogMushaf;->VAI_QURAN_DIR:Ljava/lang/String;

    .line 334
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Ling/galgaev/quran/dialog/DialogMushaf;->VAI_QURAN_DIR:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "dbx/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 335
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    .line 336
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    :cond_0
    const v1, 0x7f090065

    .line 340
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 343
    invoke-virtual {v1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v1, "otKogoPrishel"

    .line 346
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/dialog/DialogMushaf;->prishol_Ot:Ljava/lang/String;

    const-string v1, "audio_pref"

    .line 347
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/dialog/DialogMushaf;->prishol_Ot_Audio:Ljava/lang/String;

    const-string v1, "Choose_Quran_text"

    const-string v2, "whatext"

    .line 348
    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->whatTextChoose:Ljava/lang/String;

    .line 350
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0427\u0442\u043e \u0437\u0430 \u0442\u0435\u043a\u0441\u0442 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->whatTextChoose:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 352
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->prishol_Ot:Ljava/lang/String;

    invoke-virtual {p2, v0, p3}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->sPref:Landroid/content/SharedPreferences;

    .line 353
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->sPref:Landroid/content/SharedPreferences;

    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->whatTextChoose:Ljava/lang/String;

    const-string v2, "NONE"

    invoke-interface {p2, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->curentText:Ljava/lang/String;

    const p2, 0x7f0901b3

    .line 355
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ListView;

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->lvMain:Landroid/widget/ListView;

    .line 358
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->lvMain:Landroid/widget/ListView;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/widget/ListView;->setChoiceMode(I)V

    const p2, 0x109000f

    .line 363
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->prishol_Ot:Ljava/lang/String;

    const-string v3, "shower_pref"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->whatTextChoose:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 364
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->lvMain:Landroid/widget/ListView;

    const/4 v2, 0x2

    invoke-virtual {p2, v2}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 366
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf;->MULTI_TEXTS_DEF:Ljava/lang/String;

    const-string v4, "Text_On_arr"

    invoke-interface {p2, v4, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 368
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->textsList:Ljava/util/List;

    .line 370
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 371
    new-instance v2, Ljava/util/ArrayList;

    const-string v4, ";"

    invoke-virtual {p2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-direct {v2, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->textsList:Ljava/util/List;

    :cond_1
    const p2, 0x1090010

    goto :goto_0

    .line 377
    :cond_2
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v2, v0}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 381
    :goto_0
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v4, "WBW_Enable"

    invoke-interface {v2, v4, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 385
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->whatTextChoose:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 386
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->titlesMushaf_ListMiX:[I

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->titlesLV:[I

    .line 387
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->valMushaf_ListMiX:[Ljava/lang/String;

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->valuesLV:[Ljava/lang/String;

    .line 392
    :cond_3
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->prishol_Ot:Ljava/lang/String;

    const-string v4, "pref_Quran_Zubri"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    iget-object v4, p0, Ling/galgaev/quran/dialog/DialogMushaf;->prishol_Ot:Ljava/lang/String;

    const-string v5, "ing.galgaev.quran_preferences"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v2, v4

    iget-object v4, p0, Ling/galgaev/quran/dialog/DialogMushaf;->prishol_Ot:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v2, v3

    if-eqz v2, :cond_5

    .line 393
    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->whatTextChoose:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    if-eqz v0, :cond_4

    .line 395
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->titlesArMore:[I

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->titlesLV:[I

    .line 396
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->mushafValArMore:[Ljava/lang/String;

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->valuesLV:[Ljava/lang/String;

    goto :goto_1

    .line 398
    :cond_4
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->titlesAr:[I

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->titlesLV:[I

    .line 399
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->mushafValAr:[Ljava/lang/String;

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->valuesLV:[Ljava/lang/String;

    .line 404
    :cond_5
    :goto_1
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->whatTextChoose:Ljava/lang/String;

    const-string v1, "Choose_Perevod"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 405
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->TITLES_PEREVODI:[I

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->titlesLV:[I

    .line 406
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->VALUES_PEREVODI:[Ljava/lang/String;

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->valuesLV:[Ljava/lang/String;

    goto :goto_2

    .line 408
    :cond_6
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->whatTextChoose:Ljava/lang/String;

    const-string v1, "Choose_Tafsir"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 409
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->TITLES_TAFSIRS:[I

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->titlesLV:[I

    .line 410
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->VALUES_TAFSIRS:[Ljava/lang/String;

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->valuesLV:[Ljava/lang/String;

    .line 414
    :cond_7
    :goto_2
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogMushaf;->titlesLV:[I

    array-length v0, v0

    new-array v0, v0, [Ljava/lang/String;

    .line 416
    :goto_3
    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogMushaf;->titlesLV:[I

    array-length v2, v1

    if-ge p3, v2, :cond_8

    .line 417
    aget v1, v1, p3

    invoke-virtual {p0, v1}, Ling/galgaev/quran/dialog/DialogMushaf;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, p3

    add-int/lit8 p3, p3, 0x1

    goto :goto_3

    .line 421
    :cond_8
    new-instance p3, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {p3, v1, p2, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 422
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->lvMain:Landroid/widget/ListView;

    invoke-virtual {p2, p3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 426
    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->lvMain:Landroid/widget/ListView;

    new-instance p3, Ling/galgaev/quran/dialog/DialogMushaf$1;

    invoke-direct {p3, p0}, Ling/galgaev/quran/dialog/DialogMushaf$1;-><init>(Ling/galgaev/quran/dialog/DialogMushaf;)V

    invoke-virtual {p2, p3}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-object p1
.end method

.method public onDestroyView()V
    .locals 2

    .line 297
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->getRetainInstance()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 298
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setDismissMessage(Landroid/os/Message;)V

    .line 300
    :cond_0
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatDialogFragment;->onDestroyView()V

    return-void
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 483
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatDialogFragment;->onDismiss(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 319
    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->setFistChecked()V

    .line 320
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatDialogFragment;->onResume()V

    return-void
.end method

.method public setOneMushaf(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 10

    .line 495
    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->getByKey(Ljava/lang/String;)Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    move-result-object p2

    .line 496
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 498
    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$2;->$SwitchMap$ing$galgaev$quran$dialog$DialogMushaf$Mushaf:[I

    invoke-virtual {p2}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->ordinal()I

    move-result p2

    aget p2, v1, p2

    const-string v1, "PerevodVisibilityChb"

    const-string v2, "ChooseFont_Perevod"

    const/4 v3, 0x0

    const/4 v4, 0x1

    const-string v5, "ArabCentre"

    const-string v6, "Choose_Perevod"

    const-string v7, "Choose_Tafsir"

    const-string v8, "ChooseFont_Arab"

    const-string v9, "Choose_Quran_text"

    packed-switch p2, :pswitch_data_0

    goto/16 :goto_0

    .line 654
    :pswitch_0
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_WASEET_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sget-object p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_WASEET_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogMushaf;->isZipFile(Ljava/lang/String;)Z

    move-result p2

    invoke-direct {p0, v7, p1, v0, p2}, Ling/galgaev/quran/dialog/DialogMushaf;->checkAndSet(Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences$Editor;Z)V

    .line 655
    invoke-direct {p0, v0}, Ling/galgaev/quran/dialog/DialogMushaf;->setArabicFontTafsir(Landroid/content/SharedPreferences$Editor;)V

    goto/16 :goto_0

    .line 649
    :pswitch_1
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_BAGHAWY_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sget-object p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_BAGHAWY_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogMushaf;->isZipFile(Ljava/lang/String;)Z

    move-result p2

    invoke-direct {p0, v7, p1, v0, p2}, Ling/galgaev/quran/dialog/DialogMushaf;->checkAndSet(Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences$Editor;Z)V

    .line 650
    invoke-direct {p0, v0}, Ling/galgaev/quran/dialog/DialogMushaf;->setArabicFontTafsir(Landroid/content/SharedPreferences$Editor;)V

    goto/16 :goto_0

    .line 644
    :pswitch_2
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_TANWEER_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sget-object p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_TANWEER_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogMushaf;->isZipFile(Ljava/lang/String;)Z

    move-result p2

    invoke-direct {p0, v7, p1, v0, p2}, Ling/galgaev/quran/dialog/DialogMushaf;->checkAndSet(Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences$Editor;Z)V

    .line 645
    invoke-direct {p0, v0}, Ling/galgaev/quran/dialog/DialogMushaf;->setArabicFontTafsir(Landroid/content/SharedPreferences$Editor;)V

    goto/16 :goto_0

    .line 639
    :pswitch_3
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_TABARI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sget-object p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_TABARI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogMushaf;->isZipFile(Ljava/lang/String;)Z

    move-result p2

    invoke-direct {p0, v7, p1, v0, p2}, Ling/galgaev/quran/dialog/DialogMushaf;->checkAndSet(Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences$Editor;Z)V

    .line 640
    invoke-direct {p0, v0}, Ling/galgaev/quran/dialog/DialogMushaf;->setArabicFontTafsir(Landroid/content/SharedPreferences$Editor;)V

    goto/16 :goto_0

    .line 634
    :pswitch_4
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_QURTUBI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sget-object p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_QURTUBI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogMushaf;->isZipFile(Ljava/lang/String;)Z

    move-result p2

    invoke-direct {p0, v7, p1, v0, p2}, Ling/galgaev/quran/dialog/DialogMushaf;->checkAndSet(Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences$Editor;Z)V

    .line 635
    invoke-direct {p0, v0}, Ling/galgaev/quran/dialog/DialogMushaf;->setArabicFontTafsir(Landroid/content/SharedPreferences$Editor;)V

    goto/16 :goto_0

    .line 630
    :pswitch_5
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_KASIR_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sget-object p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_KASIR_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogMushaf;->isZipFile(Ljava/lang/String;)Z

    move-result p2

    invoke-direct {p0, v7, p1, v0, p2}, Ling/galgaev/quran/dialog/DialogMushaf;->checkAndSet(Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences$Editor;Z)V

    .line 631
    invoke-direct {p0, v0}, Ling/galgaev/quran/dialog/DialogMushaf;->setArabicFontTafsir(Landroid/content/SharedPreferences$Editor;)V

    goto/16 :goto_0

    .line 625
    :pswitch_6
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sget-object p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogMushaf;->isZipFile(Ljava/lang/String;)Z

    move-result p2

    invoke-direct {p0, v7, p1, v0, p2}, Ling/galgaev/quran/dialog/DialogMushaf;->checkAndSet(Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences$Editor;Z)V

    .line 626
    invoke-direct {p0, v0}, Ling/galgaev/quran/dialog/DialogMushaf;->setArabicFontTafsir(Landroid/content/SharedPreferences$Editor;)V

    goto/16 :goto_0

    .line 599
    :pswitch_7
    sget-object p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS_ING:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {v0, v9, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    sget-object v6, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS_ING:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v6, v6, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->font:Ljava/lang/String;

    .line 600
    invoke-interface {p2, v8, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 602
    invoke-interface {p2, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    sget-object v3, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_23:Ljava/lang/String;

    .line 603
    invoke-interface {p2, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 604
    invoke-interface {p2, v1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 606
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-static {p2, p1, v0}, Ling/galgaev/quran/dialog/DialogMushaf;->setDefWordChtec(Landroid/content/Context;Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;)V

    .line 607
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    .line 587
    :pswitch_8
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {v0, v9, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->font:Ljava/lang/String;

    .line 588
    invoke-interface {p1, v8, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 590
    invoke-interface {p1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object p2, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_23:Ljava/lang/String;

    .line 591
    invoke-interface {p1, v2, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 592
    invoke-interface {p1, v1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 595
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    .line 659
    :pswitch_9
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_MUYASSAR_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sget-object p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_MUYASSAR_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogMushaf;->isZipFile(Ljava/lang/String;)Z

    move-result p2

    invoke-direct {p0, v7, p1, v0, p2}, Ling/galgaev/quran/dialog/DialogMushaf;->checkAndSet(Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences$Editor;Z)V

    .line 660
    invoke-direct {p0, v0}, Ling/galgaev/quran/dialog/DialogMushaf;->setArabicFontTafsir(Landroid/content/SharedPreferences$Editor;)V

    goto/16 :goto_0

    .line 529
    :pswitch_a
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->PT_TRANSLITER_ENG:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sget-object p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->PT_TRANSLITER_ENG:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogMushaf;->isZipFile(Ljava/lang/String;)Z

    move-result p2

    invoke-direct {p0, v6, p1, v0, p2}, Ling/galgaev/quran/dialog/DialogMushaf;->checkAndSet(Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences$Editor;Z)V

    goto/16 :goto_0

    .line 516
    :pswitch_b
    sget-object p1, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_EMPTY:Ljava/lang/String;

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 517
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 518
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_MUSAYEV_AZ:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sget-object p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_MUSAYEV_AZ:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogMushaf;->isZipFile(Ljava/lang/String;)Z

    move-result p2

    invoke-direct {p0, v6, p1, v0, p2}, Ling/galgaev/quran/dialog/DialogMushaf;->checkAndSet(Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences$Editor;Z)V

    goto/16 :goto_0

    .line 521
    :pswitch_c
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ENGLISH_KHAN_HILALI:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sget-object p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ENGLISH_KHAN_HILALI:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogMushaf;->isZipFile(Ljava/lang/String;)Z

    move-result p2

    invoke-direct {p0, v6, p1, v0, p2}, Ling/galgaev/quran/dialog/DialogMushaf;->checkAndSet(Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences$Editor;Z)V

    goto/16 :goto_0

    .line 525
    :pswitch_d
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ENGLISH_SAHIN_INT:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sget-object p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ENGLISH_SAHIN_INT:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogMushaf;->isZipFile(Ljava/lang/String;)Z

    move-result p2

    invoke-direct {p0, v6, p1, v0, p2}, Ling/galgaev/quran/dialog/DialogMushaf;->checkAndSet(Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences$Editor;Z)V

    goto/16 :goto_0

    .line 620
    :pswitch_e
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_KASIR_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {v0, v7, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 621
    invoke-static {v0}, Ling/galgaev/quran/dialog/DialogMushaf;->setRuFontPerevod(Landroid/content/SharedPreferences$Editor;)V

    goto/16 :goto_0

    .line 614
    :pswitch_f
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {v0, v7, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 615
    invoke-static {v0}, Ling/galgaev/quran/dialog/DialogMushaf;->setRuFontPerevod(Landroid/content/SharedPreferences$Editor;)V

    goto/16 :goto_0

    .line 512
    :pswitch_10
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ADEL:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {v0, v6, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 513
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    .line 500
    :pswitch_11
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {v0, v6, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 501
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->prishol_Ot_Audio:Ljava/lang/String;

    const-string v1, "ru_old_ver"

    invoke-static {p1, p2, v1}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->setAudioTranslate(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 502
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    .line 506
    :pswitch_12
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_NEW:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {v0, v6, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 507
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    iget-object p2, p0, Ling/galgaev/quran/dialog/DialogMushaf;->prishol_Ot_Audio:Ljava/lang/String;

    const-string v1, "ru_new_ver"

    invoke-static {p1, p2, v1}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->setAudioTranslate(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 508
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    .line 580
    :pswitch_13
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {v0, v9, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 581
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->font:Ljava/lang/String;

    invoke-interface {v0, v8, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 583
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    .line 573
    :pswitch_14
    sget-object p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {v0, v9, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->font:Ljava/lang/String;

    .line 574
    invoke-interface {p2, v8, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 575
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogMushaf;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-static {p2, p1, v0}, Ling/galgaev/quran/dialog/DialogMushaf;->setDefWordChtec(Landroid/content/Context;Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;)V

    .line 576
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    .line 567
    :pswitch_15
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_TURKI:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {v0, v9, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_TURKI:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->font:Ljava/lang/String;

    .line 568
    invoke-interface {p1, v8, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 569
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 560
    :pswitch_16
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {v0, v9, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->font:Ljava/lang/String;

    .line 561
    invoke-interface {p1, v8, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 562
    invoke-interface {p1, v5, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 563
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 553
    :pswitch_17
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_ME:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {v0, v9, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_ME:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->font:Ljava/lang/String;

    .line 554
    invoke-interface {p1, v8, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 555
    invoke-interface {p1, v5, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 556
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 547
    :pswitch_18
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {v0, v9, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->font:Ljava/lang/String;

    .line 548
    invoke-interface {p1, v8, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 549
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 540
    :pswitch_19
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_SIMPLE_EXCH:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {v0, v9, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_SIMPLE_EXCH:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->font:Ljava/lang/String;

    .line 541
    invoke-interface {p1, v8, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 542
    invoke-interface {p1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 543
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 534
    :pswitch_1a
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_CLEAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {v0, v9, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_CLEAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object p2, p2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->font:Ljava/lang/String;

    .line 535
    invoke-interface {p1, v8, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 536
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
