.class public Ling/galgaev/quran/activity/AudioDlg_Activity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "AudioDlg_Activity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field public static final AUTO_INTERVAL_CHTEC:Ljava/lang/String; = "Dynamic_chtec"

.field public static final CHTECI_WORDS_INDX:[I

.field public static final DEFAULT_BEZiNTRVL_INDX:I = 0x11

.field public static final DEFAULT_CHTEC_BEZiNTRVL:Ljava/lang/String; = "nasser_bin_ali_alqatami"

.field public static final DEFAULT_CHTEC_INTERVAL:Ljava/lang/String; = "Alafasy_128kbps"

.field public static final DEFAULT_INTERVAL_INDX:I = 0x11

.field public static final IS_BEZiNTERVAL_MODE:Ljava/lang/String; = "Bez_intervalnoe_chtenie"

.field public static final IZBRANNIE_CHTECI:Ljava/lang/String; = "stars_interval"

.field public static final PLAYER_CHTEC_MODE:Ljava/lang/String; = "mp_chtec_mode"

.field public static final PLAY_AFTER_NEXT_SURA:Ljava/lang/String; = "GoToNextSura"

.field public static final PLAY_RANDOM_STARS:Ljava/lang/String; = "StarDynamChtec"

.field public static final QIRAAT_DEFAULT:I = 0x1

.field public static final QIRAAT_QURAN_VER:Ljava/lang/String; = "Qiraat"

.field public static final QIRAAT_WARSH:I = 0x6

.field public static final QIRAAT_WARSH_CHTEC_HADDAD:Ljava/lang/String; = "ahmad_al_haddad"

.field public static final SELECTED_CHTEC_BEZiNTRVL:Ljava/lang/String; = "SelectedChtecBezintrvl"

.field public static final SELECTED_CHTEC_BEZiNTRVL_INDX:Ljava/lang/String; = "Indx_Chtec_Bezintrvl"

.field public static final SELECTED_CHTEC_INTERVAL:Ljava/lang/String; = "SelectedChtecInterval"

.field public static final SELECTED_CHTEC_INTRVL_INDX:Ljava/lang/String; = "Indx_Chtec_Interval"

.field public static final SELECTED_TEXT_TRANSLATE:Ljava/lang/String; = "SelectedTRANSLATE"

.field public static final SELECTED_TEXT_TRANSLATE_TAFSIR:Ljava/lang/String; = "SelectedTRANSLATE_Tafsir"

.field public static final SHOW_STARS:Ljava/lang/String; = "is_chteci_sorting"

.field public static final STARTS_BEZiNTRVL:Ljava/lang/String; = "stars_bez_interval"

.field public static final TEXT_TRANSLATE_NEW:Ljava/lang/String; = "ru_new_ver"

.field public static final TEXT_TRANSLATE_OLD:Ljava/lang/String; = "ru_old_ver"

.field public static final TEXT_TRANS_TAFSIR_NEW:Ljava/lang/String; = "ru_tafsir_new_ver"

.field public static final TEXT_TRANS_TAFSIR_OLD:Ljava/lang/String; = "ru_tafsir_old_ver"

.field public static final VERSION_BASMALLA:Ljava/lang/String; = "basmaLlah_ver"

.field private static final WHAT_PLAYER_PREF:Ljava/lang/String; = "otKogoPrishel"


# instance fields
.field private final MP_AI_RANDOM:I

.field private final MP_ONE_CHTEC:I

.field private final MP_STARS_RANDOM:I

.field adapter:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

.field private btEffects:Landroid/widget/ImageView;

.field private btInterval:Landroid/widget/ImageView;

.field private btMpChtechMode:Landroid/widget/ImageView;

.field private btMpTranslate:Landroid/widget/ImageView;

.field private btSettings:Landroid/widget/ImageView;

.field private btSort:Landroid/widget/ImageView;

.field private btVolume:Landroid/widget/ImageView;

.field private child_ID:I

.field private chtecKorana_adr:Ljava/lang/String;

.field dlgFX:Ling/galgaev/quran/dialog/DialogSoundFX;

.field dlgPowerFX:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

.field dlgTransDictor:Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;

.field dlgVolume:Ling/galgaev/quran/dialog/DialogSoundVolume;

.field fragManager:Landroidx/fragment/app/FragmentManager;

.field private group_ID:I

.field private indx_Cthec:I

.field private isBez_interval:Z

.field private isDynamic_chtec:Z

.field private isMushafWords:Z

.field private isShowOnlyStar:Z

.field private isStarDynamChtech:Z

.field lvMain:Landroid/widget/ListView;

.field private mpPlayerChtecMode:I

.field private nomerAyaInt:I

.field private nomerSuriInt:I

.field private prishol_Ot:Ljava/lang/String;

.field private sPref:Landroid/content/SharedPreferences;

.field wordsChteciIndx:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x15

    new-array v0, v0, [I

    .line 257
    fill-array-data v0, :array_0

    sput-object v0, Ling/galgaev/quran/activity/AudioDlg_Activity;->CHTECI_WORDS_INDX:[I

    return-void

    :array_0
    .array-data 4
        0x1
        0x2
        0x3
        0x9
        0xa
        0xb
        0xc
        0x11
        0x12
        0x17
        0x18
        0x1c
        0x1e
        0x1f
        0x29
        0x2a
        0x2b
        0x2c
        0x2d
        0x3b
        0x3c
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x1

    .line 66
    iput v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->MP_ONE_CHTEC:I

    const/4 v0, 0x2

    iput v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->MP_STARS_RANDOM:I

    const/4 v0, 0x3

    iput v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->MP_AI_RANDOM:I

    return-void
.end method

.method public static createWordsChteciList()Ljava/util/ArrayList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 283
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 284
    :goto_0
    sget-object v2, Ling/galgaev/quran/activity/AudioDlg_Activity;->CHTECI_WORDS_INDX:[I

    array-length v3, v2

    if-ge v1, v3, :cond_0

    .line 285
    aget v2, v2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private interval()V
    .locals 5

    .line 411
    iget-boolean v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isBez_interval:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isBez_interval:Z

    .line 413
    iget-boolean v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isBez_interval:Z

    const-string v2, "Bez_intervalnoe_chtenie"

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    .line 414
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btInterval:Landroid/widget/ImageView;

    const v4, 0x7f0801aa

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 415
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btInterval:Landroid/widget/ImageView;

    const v4, 0x7f08024f

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 416
    invoke-direct {p0, v2, v1}, Ling/galgaev/quran/activity/AudioDlg_Activity;->saveStateInPref(Ljava/lang/String;Z)V

    const-string v0, "<b>\u0411\u0435\u0437\u0438\u043d\u0442\u0435\u0440\u0432\u0430\u043b\u044c\u043d\u044b\u0439</b> \u0440\u0435\u0436\u0438\u043c<br/><small>(\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u044b \u0421\u043c\u044b\u0441\u043b\u044b, \u0422\u0430\u0444\u0441\u0438\u0440)"

    .line 417
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->setChanges(Ljava/lang/String;)V

    .line 419
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btVolume:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 420
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btEffects:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 421
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btMpTranslate:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 423
    invoke-direct {p0, v3}, Ling/galgaev/quran/activity/AudioDlg_Activity;->mpSimpleMode(Z)V

    .line 424
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->lvMain:Landroid/widget/ListView;

    iget v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->indx_Cthec:I

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setSelection(I)V

    goto :goto_0

    .line 431
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btInterval:Landroid/widget/ImageView;

    const v1, 0x7f0801ab

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 432
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btInterval:Landroid/widget/ImageView;

    const v1, 0x7f080250

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 433
    invoke-direct {p0, v2, v3}, Ling/galgaev/quran/activity/AudioDlg_Activity;->saveStateInPref(Ljava/lang/String;Z)V

    const-string v0, "<b>\u0418\u043d\u0442\u0435\u0440\u0432\u0430\u043b\u044c\u043d\u044b\u0439</b> \u0440\u0435\u0436\u0438\u043c<br/><small>(\u0411\u043e\u043b\u044c\u0448\u0435 \u0447\u0442\u0435\u0446\u043e\u0432)"

    .line 434
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->setChanges(Ljava/lang/String;)V

    .line 436
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btVolume:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 437
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btEffects:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 438
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btMpTranslate:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 440
    invoke-direct {p0, v3}, Ling/galgaev/quran/activity/AudioDlg_Activity;->mpSimpleMode(Z)V

    .line 441
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->lvMain:Landroid/widget/ListView;

    iget v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->indx_Cthec:I

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setSelection(I)V

    :goto_0
    return-void
.end method

.method private loadSpref()V
    .locals 4

    .line 292
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "is_chteci_sorting"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isShowOnlyStar:Z

    .line 293
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->sPref:Landroid/content/SharedPreferences;

    const/4 v2, 0x1

    const-string v3, "Bez_intervalnoe_chtenie"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isBez_interval:Z

    .line 294
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "mp_chtec_mode"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->mpPlayerChtecMode:I

    .line 297
    iget-boolean v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isBez_interval:Z

    const-string v2, "myLogs"

    if-eqz v0, :cond_0

    const-string v0, "\u0411\u0435\u0437\u0438\u043d\u0442\u0435\u0440\u0432\u0430\u043b\u044c\u043d\u044b\u0439 \u0440\u0435\u0436\u0438\u043c \u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430"

    .line 298
    invoke-static {v2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "SelectedChtecBezintrvl"

    const-string v3, "nasser_bin_ali_alqatami"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->chtecKorana_adr:Ljava/lang/String;

    .line 300
    iput-boolean v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isDynamic_chtec:Z

    goto :goto_0

    :cond_0
    const-string v0, "\u0418\u043d\u0442\u0435\u0440\u0432\u0430\u043b\u044c\u043d\u044b\u0439 \u0440\u0435\u0436\u0438\u043c"

    .line 303
    invoke-static {v2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 304
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "SelectedChtecInterval"

    const-string v3, "Alafasy_128kbps"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->chtecKorana_adr:Ljava/lang/String;

    .line 305
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "Dynamic_chtec"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isDynamic_chtec:Z

    .line 306
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "StarDynamChtec"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isStarDynamChtech:Z

    :goto_0
    return-void
.end method

.method private makeChteciSpisok(Z)Ljava/util/ArrayList;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/ChtecObj;",
            ">;"
        }
    .end annotation

    .line 318
    iget-boolean v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isBez_interval:Z

    if-eqz v0, :cond_0

    const v0, 0x7f0334ae

    const v1, 0x7f0334b2

    .line 322
    iget-object v2, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->sPref:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v4, "stars_bez_interval"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    .line 323
    iget-object v3, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->sPref:Landroid/content/SharedPreferences;

    const/16 v4, 0xf

    const-string v5, "Indx_Chtec_Bezintrvl"

    invoke-interface {v3, v5, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->indx_Cthec:I

    goto :goto_0

    :cond_0
    const v0, 0x7f0334af

    const v1, 0x7f0334b1

    .line 328
    iget-boolean v2, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isMushafWords:Z

    .line 333
    iget-object v2, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->sPref:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v4, "stars_interval"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    .line 334
    iget-object v3, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->sPref:Landroid/content/SharedPreferences;

    const/16 v4, 0x11

    const-string v5, "Indx_Chtec_Interval"

    invoke-interface {v3, v5, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->indx_Cthec:I

    .line 338
    :goto_0
    invoke-virtual {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 339
    invoke-virtual {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 342
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 343
    array-length v4, v0

    .line 345
    invoke-virtual {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f0334ab

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v5

    .line 346
    invoke-virtual {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f0334ac

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v6

    .line 347
    iget-boolean v7, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isBez_interval:Z

    if-eqz v7, :cond_1

    .line 348
    array-length v7, v5

    add-int/2addr v4, v7

    .line 352
    :cond_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u041a\u043e\u043b\u0438\u0447\u0435\u0441\u0442\u0432\u043e \u0447\u0442\u0435\u0446\u043e\u0432 =  "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v8, v0

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "myLogs"

    invoke-static {v8, v7}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_1
    if-ge v8, v4, :cond_a

    .line 358
    array-length v9, v0

    if-ge v8, v9, :cond_2

    .line 359
    aget-object v9, v0, v8

    .line 360
    aget-object v10, v1, v8

    goto :goto_2

    .line 363
    :cond_2
    array-length v9, v0

    sub-int v9, v8, v9

    aget-object v9, v5, v9

    .line 365
    array-length v10, v0

    sub-int v10, v8, v10

    aget-object v10, v6, v10

    .line 369
    :goto_2
    new-instance v11, Ling/galgaev/quran/objects/ChtecObj;

    invoke-direct {v11}, Ling/galgaev/quran/objects/ChtecObj;-><init>()V

    .line 370
    invoke-virtual {v11, v10}, Ling/galgaev/quran/objects/ChtecObj;->setValue(Ljava/lang/String;)V

    .line 371
    invoke-virtual {v11, v9}, Ling/galgaev/quran/objects/ChtecObj;->setTitle(Ljava/lang/String;)V

    .line 372
    invoke-virtual {v11, v8}, Ling/galgaev/quran/objects/ChtecObj;->setIndxPos(I)V

    .line 373
    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    .line 379
    invoke-interface {v2, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    const/4 v10, 0x1

    if-eqz v9, :cond_3

    .line 380
    invoke-virtual {v11, v10}, Ling/galgaev/quran/objects/ChtecObj;->setSelected(Z)V

    .line 385
    :cond_3
    iget-boolean v9, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isMushafWords:Z

    if-eqz v9, :cond_4

    iget-object v9, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->wordsChteciIndx:Ljava/util/ArrayList;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    if-eqz p1, :cond_4

    invoke-virtual {v11}, Ling/galgaev/quran/objects/ChtecObj;->isSelected()Z

    move-result v9

    if-eqz v9, :cond_4

    .line 386
    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_4
    if-nez p1, :cond_5

    .line 388
    iget-boolean v9, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isMushafWords:Z

    if-eqz v9, :cond_5

    iget-object v9, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->wordsChteciIndx:Ljava/util/ArrayList;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 389
    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 391
    :cond_5
    :goto_3
    iget-boolean v9, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isMushafWords:Z

    if-eqz v9, :cond_6

    goto :goto_5

    :cond_6
    if-eqz p1, :cond_8

    .line 395
    invoke-virtual {v11}, Ling/galgaev/quran/objects/ChtecObj;->isSelected()Z

    move-result v9

    iget v12, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->indx_Cthec:I

    if-ne v8, v12, :cond_7

    goto :goto_4

    :cond_7
    const/4 v10, 0x0

    :goto_4
    or-int/2addr v9, v10

    if-eqz v9, :cond_8

    .line 396
    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_8
    if-nez p1, :cond_9

    .line 398
    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9
    :goto_5
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_1

    :cond_a
    return-object v3
.end method

.method private mpAutoMode()V
    .locals 9

    const/4 v0, 0x3

    .line 535
    iput v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->mpPlayerChtecMode:I

    .line 537
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 538
    iget-object v2, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btMpChtechMode:Landroid/widget/ImageView;

    const v3, 0x7f0801a6

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    const-string v2, "StarDynamChtec"

    const/4 v3, 0x0

    .line 540
    invoke-direct {p0, v2, v3}, Ling/galgaev/quran/activity/AudioDlg_Activity;->saveStateInPref(Ljava/lang/String;Z)V

    const-string v2, "Dynamic_chtec"

    const/4 v3, 0x1

    .line 541
    invoke-direct {p0, v2, v3}, Ling/galgaev/quran/activity/AudioDlg_Activity;->saveStateInPref(Ljava/lang/String;Z)V

    const-string v2, "mp_chtec_mode"

    .line 542
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 544
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 545
    new-instance v3, Ling/galgaev/quran/saview/VaiToast;

    const-string v5, "<small>\u041f\u043b\u0435\u0435\u0440</small><br/><b>\"\u0410\u0412\u0422\u041e\"</b><br/>(\u043f\u043e\u0434\u0431\u043e\u0440 \u0447\u0442\u0435\u0446\u043e\u0432)"

    const/16 v6, 0x50

    const/16 v7, 0x96

    const/4 v8, 0x0

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;III)V

    return-void
.end method

.method private mpSimpleMode()V
    .locals 1

    const/4 v0, 0x1

    .line 551
    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->mpSimpleMode(Z)V

    return-void
.end method

.method private mpSimpleMode(Z)V
    .locals 9

    const/4 v0, 0x1

    .line 556
    iput v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->mpPlayerChtecMode:I

    .line 558
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 559
    iget-object v2, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btMpChtechMode:Landroid/widget/ImageView;

    const v3, 0x7f0801a7

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v2, 0x0

    const-string v3, "StarDynamChtec"

    .line 560
    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v3, "Dynamic_chtec"

    .line 561
    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v2, "mp_chtec_mode"

    .line 562
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 564
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    if-eqz p1, :cond_0

    .line 568
    new-instance v3, Ling/galgaev/quran/saview/VaiToast;

    const/16 v6, 0x50

    const/16 v7, 0x96

    const/4 v8, 0x0

    const-string v5, "<small>\u041f\u043b\u0435\u0435\u0440</small><br/><b>\u0412\u044b\u0431\u0440\u0430\u043d\u043d\u044b\u0439 \u0447\u0442\u0435\u0446</b><br/><small>(\u0442\u043e\u043b\u044c\u043a\u043e \u041e\u0434\u0438\u043d)"

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;III)V

    :cond_0
    return-void
.end method

.method private mpStarsMode()V
    .locals 9

    const/4 v0, 0x2

    .line 519
    iput v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->mpPlayerChtecMode:I

    .line 521
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 522
    iget-object v2, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btMpChtechMode:Landroid/widget/ImageView;

    const v3, 0x7f0801a8

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    const-string v2, "StarDynamChtec"

    const/4 v3, 0x1

    .line 524
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v2, "Dynamic_chtec"

    const/4 v3, 0x0

    .line 525
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v2, "mp_chtec_mode"

    .line 526
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 529
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 530
    new-instance v3, Ling/galgaev/quran/saview/VaiToast;

    const-string v5, "<small>\u041f\u043b\u0435\u0435\u0440</small><br/><b>\"\u0418\u0437\u0431\u0440\u0430\u043d\u043d\u044b\u0435\"<br/></b>\u0441\u043b\u0443\u0447\u0430\u0439\u043d\u044b\u0439 \u043f\u043e\u0440\u044f\u0434\u043e\u043a<br/><i>\u0432\u0430\u0448\u0438\u0445 \u0447\u0442\u0435\u0446\u043e\u0432"

    const/16 v6, 0x50

    const/16 v7, 0x96

    const/4 v8, 0x0

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;III)V

    return-void
.end method

.method private openFXdialog()V
    .locals 3

    .line 689
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 690
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->prishol_Ot:Ljava/lang/String;

    const-string v2, "otKogoPrishel"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 691
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->dlgFX:Ling/galgaev/quran/dialog/DialogSoundFX;

    invoke-virtual {v1, v0}, Ling/galgaev/quran/dialog/DialogSoundFX;->setArguments(Landroid/os/Bundle;)V

    .line 692
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->dlgFX:Ling/galgaev/quran/dialog/DialogSoundFX;

    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->fragManager:Landroidx/fragment/app/FragmentManager;

    const-string v2, "dlgFX"

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/dialog/DialogSoundFX;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method private openPowerFXdialog()V
    .locals 3

    .line 702
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 703
    const-class v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 704
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->prishol_Ot:Ljava/lang/String;

    const-string v2, "otKogoPrishel"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 705
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private saveStateInPref(Ljava/lang/String;Z)V
    .locals 1

    .line 574
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 575
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 576
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method private settings()V
    .locals 6

    .line 581
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->prishol_Ot:Ljava/lang/String;

    const-string v1, "pref_qGroups"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 585
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 587
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->prishol_Ot:Ljava/lang/String;

    const-string v2, "pref_Quran_VisualPlayer"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    const-string v3, ":android:no_headers"

    const-string v4, ":android:show_fragment"

    if-eqz v1, :cond_1

    .line 589
    const-class v1, Ling/galgaev/quran/menu/MenuSoundActivity;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 591
    const-class v1, Ling/galgaev/quran/menu/MenuSoundFragment_Audio;

    .line 593
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 591
    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 595
    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 597
    :cond_1
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->prishol_Ot:Ljava/lang/String;

    const-string v5, "audio_nastr"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 598
    const-class v1, Ling/galgaev/quran/menu/MenuMAIN;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 599
    const-class v1, Ling/galgaev/quran/menu/MenuF_Audio;

    .line 600
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 599
    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 602
    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 605
    :cond_2
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->prishol_Ot:Ljava/lang/String;

    const-string v2, "pref_Quran_Zubri"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 606
    const-class v1, Ling/galgaev/quran/activity/quran_zubri_pref;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 610
    :cond_3
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->startActivity(Landroid/content/Intent;)V

    .line 611
    invoke-virtual {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->finish()V

    return-void
.end method

.method private showStars()V
    .locals 4

    .line 455
    iget-boolean v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isShowOnlyStar:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isShowOnlyStar:Z

    .line 457
    iget-boolean v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isShowOnlyStar:Z

    const-string v2, "is_chteci_sorting"

    if-eqz v0, :cond_0

    .line 458
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btSort:Landroid/widget/ImageView;

    const v3, 0x7f0801d4

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 459
    invoke-direct {p0, v2, v1}, Ling/galgaev/quran/activity/AudioDlg_Activity;->saveStateInPref(Ljava/lang/String;Z)V

    const-string v0, "<small>\u0421\u043f\u0438\u0441\u043e\u043a</small><br/><b>\u0418\u0417\u0411\u0420\u0410\u041d\u041d\u042b\u0415"

    .line 461
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->setChanges(Ljava/lang/String;)V

    goto :goto_0

    .line 468
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btSort:Landroid/widget/ImageView;

    const v1, 0x7f0801d5

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v0, 0x0

    .line 469
    invoke-direct {p0, v2, v0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->saveStateInPref(Ljava/lang/String;Z)V

    const-string v0, "<small>\u0421\u043f\u0438\u0441\u043e\u043a</small><br/><b>\u0412\u0421\u0415</b>"

    .line 471
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->setChanges(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private shuffle()V
    .locals 5

    .line 493
    iget-boolean v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isBez_interval:Z

    const/4 v1, 0x2

    const/4 v2, 0x3

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    .line 499
    :goto_0
    iget v3, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->mpPlayerChtecMode:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    iput v3, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->mpPlayerChtecMode:I

    .line 500
    iget v3, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->mpPlayerChtecMode:I

    if-le v3, v0, :cond_1

    .line 501
    iput v4, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->mpPlayerChtecMode:I

    .line 504
    :cond_1
    iget v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->mpPlayerChtecMode:I

    if-ne v0, v4, :cond_2

    .line 505
    invoke-direct {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->mpSimpleMode()V

    goto :goto_1

    :cond_2
    if-ne v0, v1, :cond_3

    .line 508
    invoke-direct {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->mpStarsMode()V

    goto :goto_1

    :cond_3
    if-ne v0, v2, :cond_4

    .line 511
    invoke-direct {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->mpAutoMode()V

    :cond_4
    :goto_1
    return-void
.end method

.method public static switchAudioTranslate(Landroid/content/Context;Ljava/lang/String;)V
    .locals 9

    const/4 v0, 0x0

    .line 669
    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "SelectedTRANSLATE"

    const-string v1, "ru_old_ver"

    .line 671
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 672
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    if-eqz v2, :cond_0

    const-string v1, "ru_new_ver"

    .line 673
    :cond_0
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 674
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 676
    new-instance v3, Ling/galgaev/quran/saview/VaiToast;

    if-eqz v2, :cond_1

    const-string p1, "\u0421\u043c\u044b\u0441\u043b\u044b. o\u0437\u0432\u0443\u0447\u043a\u0430 2016 \u0433. - \u0425\u0430\u043b\u044f\u0444 \u0414\u0436\u0430\u0444\u0430\u0440\u043e\u0432"

    goto :goto_0

    :cond_1
    const-string p1, "\u0421\u043c\u044b\u0441\u043b\u044b. \u043e\u0437\u0432\u0443\u0447\u043a\u0430 2005 \u0433."

    :goto_0
    move-object v5, p1

    const/16 v6, 0x50

    const/16 v7, 0x96

    const/4 v8, 0x0

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;III)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 618
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 645
    :sswitch_0
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 646
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->prishol_Ot:Ljava/lang/String;

    const-string v1, "otKogoPrishel"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 647
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->dlgVolume:Ling/galgaev/quran/dialog/DialogSoundVolume;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/dialog/DialogSoundVolume;->setArguments(Landroid/os/Bundle;)V

    .line 649
    iget-object p1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->dlgVolume:Ling/galgaev/quran/dialog/DialogSoundVolume;

    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->fragManager:Landroidx/fragment/app/FragmentManager;

    const-string v1, "dlgVolume"

    invoke-virtual {p1, v0, v1}, Ling/galgaev/quran/dialog/DialogSoundVolume;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    goto :goto_0

    .line 641
    :sswitch_1
    invoke-direct {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->settings()V

    goto :goto_0

    .line 637
    :sswitch_2
    invoke-direct {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->shuffle()V

    goto :goto_0

    .line 653
    :sswitch_3
    iget-object p1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->prishol_Ot:Ljava/lang/String;

    const-string v0, "pref_Quran_Zubri"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->prishol_Ot:Ljava/lang/String;

    const-string v1, "pref_qGroups"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    or-int/2addr p1, v0

    if-eqz p1, :cond_0

    .line 655
    invoke-direct {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->openPowerFXdialog()V

    goto :goto_0

    .line 659
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->showFXdialogAfterPermission()V

    goto :goto_0

    .line 632
    :sswitch_4
    invoke-virtual {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->showDialogTranslateVer()V

    goto :goto_0

    .line 625
    :sswitch_5
    invoke-direct {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->showStars()V

    goto :goto_0

    .line 621
    :sswitch_6
    invoke-direct {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->interval()V

    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f0901d0 -> :sswitch_6
        0x7f0901d1 -> :sswitch_5
        0x7f0901d5 -> :sswitch_4
        0x7f0901d7 -> :sswitch_3
        0x7f0901e3 -> :sswitch_2
        0x7f0901e9 -> :sswitch_1
        0x7f0901ed -> :sswitch_0
    .end sparse-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 113
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 116
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/AudioDlg_Activity;->requestWindowFeature(I)Z

    .line 117
    invoke-virtual {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 120
    invoke-virtual {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->fragManager:Landroidx/fragment/app/FragmentManager;

    .line 121
    new-instance v0, Ling/galgaev/quran/dialog/DialogSoundVolume;

    invoke-direct {v0}, Ling/galgaev/quran/dialog/DialogSoundVolume;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->dlgVolume:Ling/galgaev/quran/dialog/DialogSoundVolume;

    .line 122
    new-instance v0, Ling/galgaev/quran/dialog/DialogSoundFX;

    invoke-direct {v0}, Ling/galgaev/quran/dialog/DialogSoundFX;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->dlgFX:Ling/galgaev/quran/dialog/DialogSoundFX;

    .line 123
    new-instance v0, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;

    invoke-direct {v0}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->dlgTransDictor:Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;

    const v0, 0x7f0c0028

    .line 125
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->setContentView(I)V

    const v0, 0x7f090004

    .line 127
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 129
    invoke-virtual {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "otKogoPrishel"

    .line 130
    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->prishol_Ot:Ljava/lang/String;

    .line 132
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AudioDlg_Activity prishol_Ot "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->prishol_Ot:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "myLogs"

    invoke-static {v3, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->prishol_Ot:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Ling/galgaev/quran/activity/AudioDlg_Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->sPref:Landroid/content/SharedPreferences;

    .line 137
    invoke-direct {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->loadSpref()V

    const v1, 0x7f0901d0

    .line 139
    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/AudioDlg_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btInterval:Landroid/widget/ImageView;

    .line 140
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btInterval:Landroid/widget/ImageView;

    invoke-virtual {v1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0901d5

    .line 142
    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/AudioDlg_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btMpTranslate:Landroid/widget/ImageView;

    .line 143
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btMpTranslate:Landroid/widget/ImageView;

    invoke-virtual {v1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 144
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btMpTranslate:Landroid/widget/ImageView;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    const v1, 0x7f0901d1

    .line 147
    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/AudioDlg_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btSort:Landroid/widget/ImageView;

    .line 148
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btSort:Landroid/widget/ImageView;

    invoke-virtual {v1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0901e3

    .line 150
    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/AudioDlg_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btMpChtechMode:Landroid/widget/ImageView;

    .line 151
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btMpChtechMode:Landroid/widget/ImageView;

    invoke-virtual {v1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0901e9

    .line 153
    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/AudioDlg_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btSettings:Landroid/widget/ImageView;

    .line 154
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btSettings:Landroid/widget/ImageView;

    invoke-virtual {v1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0901ed

    .line 156
    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/AudioDlg_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btVolume:Landroid/widget/ImageView;

    .line 157
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btVolume:Landroid/widget/ImageView;

    invoke-virtual {v1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btVolume:Landroid/widget/ImageView;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    const v1, 0x7f0901d7

    .line 160
    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/AudioDlg_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btEffects:Landroid/widget/ImageView;

    .line 161
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btEffects:Landroid/widget/ImageView;

    invoke-virtual {v1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 162
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btEffects:Landroid/widget/ImageView;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 165
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->prishol_Ot:Ljava/lang/String;

    const v4, 0x7f0600fb

    if-eqz v1, :cond_2

    const-string v5, "audio_nastr"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 167
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->prishol_Ot:Ljava/lang/String;

    const-string v5, "pref_Quran_VisualPlayer"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const v1, 0x7f060022

    .line 168
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    goto :goto_1

    .line 169
    :cond_1
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->prishol_Ot:Ljava/lang/String;

    const-string v5, "pref_Quran_Zubri"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    iget-object v5, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->prishol_Ot:Ljava/lang/String;

    const-string v6, "pref_qGroups"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v1, v5

    if-eqz v1, :cond_3

    .line 172
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btEffects:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 174
    new-instance v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    invoke-direct {v1}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->dlgPowerFX:Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    .line 176
    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    .line 177
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btInterval:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 180
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v4, "Choose_Quran_text"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    invoke-virtual {v1}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 181
    iput-boolean p1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isMushafWords:Z

    .line 184
    invoke-static {}, Ling/galgaev/quran/activity/AudioDlg_Activity;->createWordsChteciList()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->wordsChteciIndx:Ljava/util/ArrayList;

    .line 187
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btMpChtechMode:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    const v0, 0x7f090357

    .line 190
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 166
    :cond_2
    :goto_0
    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    .line 195
    :cond_3
    :goto_1
    iget-boolean v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isBez_interval:Z

    if-eqz v0, :cond_4

    .line 196
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btInterval:Landroid/widget/ImageView;

    const v1, 0x7f0801aa

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 197
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btInterval:Landroid/widget/ImageView;

    const v1, 0x7f08024f

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 198
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btVolume:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 199
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btEffects:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 200
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btMpTranslate:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 202
    :cond_4
    iget-boolean v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isShowOnlyStar:Z

    if-eqz v0, :cond_5

    .line 203
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btSort:Landroid/widget/ImageView;

    const v1, 0x7f0801d4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 205
    :cond_5
    iget v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->mpPlayerChtecMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_6

    .line 206
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btMpChtechMode:Landroid/widget/ImageView;

    const v1, 0x7f0801a8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 207
    :cond_6
    iget v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->mpPlayerChtecMode:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_7

    .line 208
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->btMpChtechMode:Landroid/widget/ImageView;

    const v1, 0x7f0801a6

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_7
    const v0, 0x7f0901b4

    .line 210
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->lvMain:Landroid/widget/ListView;

    .line 213
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->lvMain:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 216
    iget-boolean v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isShowOnlyStar:Z

    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->makeChteciSpisok(Z)Ljava/util/ArrayList;

    move-result-object v0

    .line 220
    iget-boolean v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isShowOnlyStar:Z

    if-eqz v1, :cond_8

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ne v1, p1, :cond_8

    .line 221
    new-instance p1, Ling/galgaev/quran/saview/VaiToast;

    const/16 v0, 0x11

    const-string v1, "\u0423 \u0432\u0430\u0441 \u043d\u0435\u0442 \u2605 \u0447\u0442\u0435\u0446\u043e\u0432, \u043e\u0442\u043a\u043b\u044e\u0447\u0430\u044e \u2606 \u0441\u043e\u0440\u0442\u0438\u0440\u043e\u0432\u043a\u0443, \u043f\u043e\u043a\u0430 \u0432\u044b \u0438\u0445 \u043d\u0435 \u0434\u043e\u0431\u0430\u0432\u0438\u0442\u0435"

    invoke-direct {p1, p0, v1, v0, v2}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    .line 222
    invoke-direct {p0, v2}, Ling/galgaev/quran/activity/AudioDlg_Activity;->makeChteciSpisok(Z)Ljava/util/ArrayList;

    move-result-object v0

    :cond_8
    move-object v5, v0

    .line 226
    new-instance p1, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    iget-object v3, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->sPref:Landroid/content/SharedPreferences;

    iget-boolean v4, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isBez_interval:Z

    iget-object v6, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->prishol_Ot:Ljava/lang/String;

    move-object v1, p1

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;-><init>(Landroid/content/Context;Landroid/content/SharedPreferences;ZLjava/util/List;Ljava/lang/String;)V

    iput-object p1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->adapter:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    .line 227
    iget-object p1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->lvMain:Landroid/widget/ListView;

    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->adapter:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 228
    iget-object p1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->lvMain:Landroid/widget/ListView;

    iget v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->indx_Cthec:I

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setSelection(I)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    const/16 p2, 0x65

    if-ne p1, p2, :cond_1

    const/4 p1, 0x0

    .line 729
    aget p2, p3, p1

    if-nez p2, :cond_0

    .line 731
    invoke-direct {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->openFXdialog()V

    goto :goto_0

    .line 733
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const-string p3, "\u041d\u0435\u0442 \u043f\u0440\u0430\u0432 \u043d\u0430 \u043c\u0438\u043a\u0440\u043e\u0444\u043e\u043d, \u0410\u0443\u0434\u0438\u043e \u044d\u0444\u0444\u0435\u043a\u0442\u044b \u043d\u0435 \u043c\u043e\u0433 \u0431\u044b\u0442\u044c \u0437\u0430\u0434\u0435\u0439\u0441\u0442\u0432\u043e\u0432\u0430\u043d\u044b"

    invoke-static {p2, p3, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 734
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_1
    :goto_0
    return-void
.end method

.method setChanges(Ljava/lang/String;)V
    .locals 9

    .line 484
    iget-boolean v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isShowOnlyStar:Z

    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->makeChteciSpisok(Z)Ljava/util/ArrayList;

    move-result-object v0

    .line 485
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->adapter:Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;

    iget-boolean v2, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->isBez_interval:Z

    invoke-virtual {v1, v2, v0}, Ling/galgaev/quran/adapters/QuranChteciListChooseAdapter;->refreshAdapter(ZLjava/util/List;)V

    .line 487
    new-instance v3, Ling/galgaev/quran/saview/VaiToast;

    const/16 v6, 0x50

    const/16 v7, 0x96

    const/4 v8, 0x0

    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v3 .. v8}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;III)V

    return-void
.end method

.method public showDialogTranslateVer()V
    .locals 3

    .line 681
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 682
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->prishol_Ot:Ljava/lang/String;

    const-string v2, "audio_pref"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 683
    iget-object v1, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->dlgTransDictor:Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;

    invoke-virtual {v1, v0}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->setArguments(Landroid/os/Bundle;)V

    .line 684
    iget-object v0, p0, Ling/galgaev/quran/activity/AudioDlg_Activity;->dlgTransDictor:Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;

    invoke-virtual {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    const-string v2, "dlgTransDictor"

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/dialog/DialogSelectAudioTranslate;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method showFXdialogAfterPermission()V
    .locals 4

    .line 712
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_1

    const-string v0, "android.permission.RECORD_AUDIO"

    .line 714
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_0

    .line 715
    invoke-direct {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->openFXdialog()V

    goto :goto_0

    .line 717
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x1

    const-string v3, "\u0410\u0443\u0434\u0438\u043e \u044d\u0444\u0444\u0435\u043a\u0442\u044b - \u043d\u0443\u0436\u043d\u044b \u043f\u0440\u0430\u0432\u0430 \u043d\u0430 \u043c\u0438\u043a\u0440\u043e\u0444\u043e\u043d"

    invoke-static {v1, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    new-array v1, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/16 v0, 0x65

    .line 718
    invoke-virtual {p0, v1, v0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_0

    .line 722
    :cond_1
    invoke-direct {p0}, Ling/galgaev/quran/activity/AudioDlg_Activity;->openFXdialog()V

    :goto_0
    return-void
.end method
