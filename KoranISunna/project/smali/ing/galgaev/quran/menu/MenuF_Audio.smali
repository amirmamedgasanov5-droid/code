.class public Ling/galgaev/quran/menu/MenuF_Audio;
.super Landroid/preference/PreferenceFragment;
.source "MenuF_Audio.java"


# static fields
.field public static DATA_PATH:Ljava/lang/String; = "DataStorage_Path"

.field public static PREF_AUDIO:Ljava/lang/String; = "audio_nastr"

.field public static VAI_FOLDER:Ljava/lang/String; = "/vaiQuran/"


# instance fields
.field Audio_Quran:Landroid/preference/CheckBoxPreference;

.field Audio_Translate:Landroid/preference/CheckBoxPreference;

.field Bez_intervalnoe_chtenie:Landroid/preference/SwitchPreference;

.field Dynamic_chtec:Landroid/preference/CheckBoxPreference;

.field ListChteciKorana:Landroid/preference/ListPreference;

.field ListStoragePlace:Landroid/preference/ListPreference;

.field ListSyncTime:Landroid/preference/ListPreference;

.field Star_DynamChtech:Landroid/preference/CheckBoxPreference;

.field bez_interval:Z

.field isDontSave:Z

.field paths:[Ljava/lang/String;

.field pathsEntries:[Ljava/lang/String;

.field reverb_Quran:Landroid/preference/CheckBoxPreference;

.field reverb_inEND_Quran:Landroid/preference/CheckBoxPreference;

.field private sCommonPref:Landroid/content/SharedPreferences;

.field sPref:Landroid/content/SharedPreferences;

.field volume_SAWin:Landroid/preference/CheckBoxPreference;

.field volume_SoftIn:Landroid/preference/CheckBoxPreference;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 30
    invoke-direct {p0}, Landroid/preference/PreferenceFragment;-><init>()V

    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\u041f\u0430\u043f\u043a\u0430 vaiQuran"

    aput-object v2, v0, v1

    const/4 v2, 0x1

    const-string v3, "\u0412\u043d\u0443\u0442\u0440\u0435\u043d\u043d\u044f\u044f \u043f\u0430\u043c\u044f\u0442\u044c"

    aput-object v3, v0, v2

    const/4 v2, 0x2

    const-string v3, "\u0421\u044a\u0435\u043c\u043d\u044b\u0439 \u043d\u043e\u0441\u0438\u0442\u0435\u043b\u044c"

    aput-object v3, v0, v2

    const/4 v2, 0x3

    const-string v3, "\u0414\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0435 \u0445\u0440\u0430\u043d\u0438\u043b\u0438\u0449\u0435 1"

    aput-object v3, v0, v2

    const/4 v2, 0x4

    const-string v3, "\u0414\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0435 \u0445\u0440\u0430\u043d\u0438\u043b\u0438\u0449\u0435 2"

    aput-object v3, v0, v2

    const/4 v2, 0x5

    const-string v3, "\u0414\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0435 \u0445\u0440\u0430\u043d\u0438\u043b\u0438\u0449\u0435 3"

    aput-object v3, v0, v2

    const/4 v2, 0x6

    const-string v3, "\u0414\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0435 \u0445\u0440\u0430\u043d\u0438\u043b\u0438\u0449\u0435 4"

    aput-object v3, v0, v2

    const/4 v2, 0x7

    const-string v3, "\u0414\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0435 \u0445\u0440\u0430\u043d\u0438\u043b\u0438\u0449\u0435 5"

    aput-object v3, v0, v2

    const/16 v2, 0x8

    const-string v3, "\u0414\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0435 \u043c\u0435\u0441\u0442\u043e 6"

    aput-object v3, v0, v2

    const/16 v2, 0x9

    const-string v3, "\u0414\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0435 \u043c\u0435\u0441\u0442\u043e 7"

    aput-object v3, v0, v2

    .line 377
    iput-object v0, p0, Ling/galgaev/quran/menu/MenuF_Audio;->pathsEntries:[Ljava/lang/String;

    const/4 v0, 0x0

    .line 378
    iput-object v0, p0, Ling/galgaev/quran/menu/MenuF_Audio;->paths:[Ljava/lang/String;

    .line 379
    iput-boolean v1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->isDontSave:Z

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/menu/MenuF_Audio;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ling/galgaev/quran/menu/MenuF_Audio;->bezInterval()V

    return-void
.end method

.method static synthetic access$100(Ling/galgaev/quran/menu/MenuF_Audio;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ling/galgaev/quran/menu/MenuF_Audio;->interval()V

    return-void
.end method

.method static synthetic access$200(Ling/galgaev/quran/menu/MenuF_Audio;)Landroid/content/SharedPreferences;
    .locals 0

    .line 30
    iget-object p0, p0, Ling/galgaev/quran/menu/MenuF_Audio;->sCommonPref:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method private bezInterval()V
    .locals 4

    .line 463
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_Audio;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    .line 464
    iput-boolean v1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->bez_interval:Z

    .line 465
    iget-object v1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "SelectedChtecBezintrvl"

    const-string v3, "nasser_bin_ali_alqatami"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 466
    iget-object v2, p0, Ling/galgaev/quran/menu/MenuF_Audio;->ListChteciKorana:Landroid/preference/ListPreference;

    const v3, 0x7f0334b2

    invoke-virtual {v2, v3}, Landroid/preference/ListPreference;->setEntryValues(I)V

    .line 467
    iget-object v2, p0, Ling/galgaev/quran/menu/MenuF_Audio;->ListChteciKorana:Landroid/preference/ListPreference;

    const v3, 0x7f0334ae

    invoke-virtual {v2, v3}, Landroid/preference/ListPreference;->setEntries(I)V

    .line 469
    iget-object v2, p0, Ling/galgaev/quran/menu/MenuF_Audio;->ListChteciKorana:Landroid/preference/ListPreference;

    invoke-virtual {v2, v1}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 471
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private interval()V
    .locals 4

    .line 443
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_Audio;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x0

    .line 446
    iput-boolean v1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->bez_interval:Z

    .line 447
    iget-object v1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "SelectedChtecInterval"

    const-string v3, "Alafasy_128kbps"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 453
    iget-object v2, p0, Ling/galgaev/quran/menu/MenuF_Audio;->ListChteciKorana:Landroid/preference/ListPreference;

    const v3, 0x7f0334b1

    invoke-virtual {v2, v3}, Landroid/preference/ListPreference;->setEntryValues(I)V

    .line 454
    iget-object v2, p0, Ling/galgaev/quran/menu/MenuF_Audio;->ListChteciKorana:Landroid/preference/ListPreference;

    const v3, 0x7f0334af

    invoke-virtual {v2, v3}, Landroid/preference/ListPreference;->setEntries(I)V

    .line 456
    iget-object v2, p0, Ling/galgaev/quran/menu/MenuF_Audio;->ListChteciKorana:Landroid/preference/ListPreference;

    invoke-virtual {v2, v1}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 459
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private setValuesStorageList()V
    .locals 9

    .line 388
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ling/galgaev/quran/menu/MenuF_Audio;->VAI_FOLDER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    .line 390
    :try_start_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v3, 0x13

    const-string v4, "/"

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-lt v2, v3, :cond_0

    .line 393
    :try_start_1
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Audio;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/app/Activity;->getExternalFilesDirs(Ljava/lang/String;)[Ljava/io/File;

    move-result-object v2

    .line 396
    array-length v3, v2

    add-int/2addr v3, v1

    new-array v3, v3, [Ljava/lang/String;

    iput-object v3, p0, Ling/galgaev/quran/menu/MenuF_Audio;->paths:[Ljava/lang/String;

    .line 397
    iget-object v3, p0, Ling/galgaev/quran/menu/MenuF_Audio;->paths:[Ljava/lang/String;

    aput-object v0, v3, v6

    .line 399
    array-length v0, v2

    add-int/2addr v0, v1

    new-array v0, v0, [Ljava/lang/String;

    .line 400
    iget-object v3, p0, Ling/galgaev/quran/menu/MenuF_Audio;->pathsEntries:[Ljava/lang/String;

    aget-object v3, v3, v6

    aput-object v3, v0, v6

    .line 403
    :goto_0
    array-length v3, v2

    if-ge v6, v3, :cond_1

    .line 406
    iget-object v3, p0, Ling/galgaev/quran/menu/MenuF_Audio;->paths:[Ljava/lang/String;

    add-int/lit8 v5, v6, 0x1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v6, v2, v6

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v5

    .line 407
    iget-object v3, p0, Ling/galgaev/quran/menu/MenuF_Audio;->pathsEntries:[Ljava/lang/String;

    aget-object v3, v3, v5

    aput-object v3, v0, v5

    move v6, v5

    goto :goto_0

    :cond_0
    const-string v2, ""

    const/4 v3, 0x2

    new-array v7, v3, [Ljava/lang/String;

    .line 414
    iput-object v7, p0, Ling/galgaev/quran/menu/MenuF_Audio;->paths:[Ljava/lang/String;

    .line 415
    iget-object v7, p0, Ling/galgaev/quran/menu/MenuF_Audio;->paths:[Ljava/lang/String;

    aput-object v0, v7, v6

    .line 416
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_Audio;->paths:[Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Audio;->getActivity()Landroid/app/Activity;

    move-result-object v8

    invoke-virtual {v8, v5}, Landroid/app/Activity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v1

    new-array v0, v3, [Ljava/lang/String;

    .line 420
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Ling/galgaev/quran/menu/MenuF_Audio;->pathsEntries:[Ljava/lang/String;

    aget-object v4, v4, v6

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v6

    .line 421
    iget-object v2, p0, Ling/galgaev/quran/menu/MenuF_Audio;->pathsEntries:[Ljava/lang/String;

    aget-object v2, v2, v1

    aput-object v2, v0, v1

    .line 425
    :cond_1
    iget-object v2, p0, Ling/galgaev/quran/menu/MenuF_Audio;->ListStoragePlace:Landroid/preference/ListPreference;

    iget-object v3, p0, Ling/galgaev/quran/menu/MenuF_Audio;->paths:[Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/preference/ListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    .line 429
    iget-object v2, p0, Ling/galgaev/quran/menu/MenuF_Audio;->ListStoragePlace:Landroid/preference/ListPreference;

    invoke-virtual {v2, v0}, Landroid/preference/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 431
    iget-object v0, p0, Ling/galgaev/quran/menu/MenuF_Audio;->sCommonPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Audio;->DATA_PATH:Ljava/lang/String;

    const-string v3, "\u041f\u0430\u043f\u043a\u0430 .../vaiQuran/"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 432
    iget-object v2, p0, Ling/galgaev/quran/menu/MenuF_Audio;->ListStoragePlace:Landroid/preference/ListPreference;

    invoke-virtual {v2, v0}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 433
    iget-object v2, p0, Ling/galgaev/quran/menu/MenuF_Audio;->ListStoragePlace:Landroid/preference/ListPreference;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u041f\u0443\u0442\u044c: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 436
    :catch_0
    iput-boolean v1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->isDontSave:Z

    :goto_1
    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 0

    .line 64
    invoke-super {p0, p1}, Landroid/preference/PreferenceFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 66
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Audio;->startDialogAfterTime()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 89
    invoke-super {p0, p1}, Landroid/preference/PreferenceFragment;->onCreate(Landroid/os/Bundle;)V

    .line 92
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Audio;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    sget-object v0, Ling/galgaev/quran/menu/MenuF_Audio;->PREF_AUDIO:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/preference/PreferenceManager;->setSharedPreferencesName(Ljava/lang/String;)V

    const p1, 0x7f130003

    .line 95
    invoke-virtual {p0, p1}, Ling/galgaev/quran/menu/MenuF_Audio;->addPreferencesFromResource(I)V

    .line 98
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Audio;->getActivity()Landroid/app/Activity;

    move-result-object p1

    sget-object v0, Ling/galgaev/quran/menu/MenuF_Audio;->PREF_AUDIO:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->sPref:Landroid/content/SharedPreferences;

    .line 101
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Audio;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->sCommonPref:Landroid/content/SharedPreferences;

    .line 109
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Audio;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    const-string v0, "Bez_intervalnoe_chtenie"

    invoke-virtual {p1, v0}, Landroid/preference/PreferenceManager;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/SwitchPreference;

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->Bez_intervalnoe_chtenie:Landroid/preference/SwitchPreference;

    .line 110
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Audio;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    const-string v1, "Audio_Quran"

    invoke-virtual {p1, v1}, Landroid/preference/PreferenceManager;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/CheckBoxPreference;

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->Audio_Quran:Landroid/preference/CheckBoxPreference;

    .line 111
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Audio;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    const-string v1, "Audio_Translate"

    invoke-virtual {p1, v1}, Landroid/preference/PreferenceManager;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/CheckBoxPreference;

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->Audio_Translate:Landroid/preference/CheckBoxPreference;

    .line 112
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Audio;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    const-string v1, "StarDynamChtec"

    invoke-virtual {p1, v1}, Landroid/preference/PreferenceManager;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/CheckBoxPreference;

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->Star_DynamChtech:Landroid/preference/CheckBoxPreference;

    .line 113
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Audio;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    const-string v1, "Dynamic_chtec"

    invoke-virtual {p1, v1}, Landroid/preference/PreferenceManager;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/CheckBoxPreference;

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->Dynamic_chtec:Landroid/preference/CheckBoxPreference;

    .line 114
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Audio;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    const-string v1, "volume_OnOff_SAWin"

    invoke-virtual {p1, v1}, Landroid/preference/PreferenceManager;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/CheckBoxPreference;

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->volume_SAWin:Landroid/preference/CheckBoxPreference;

    .line 115
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Audio;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    const-string v1, "volume_OnOff_SoftIn"

    invoke-virtual {p1, v1}, Landroid/preference/PreferenceManager;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/CheckBoxPreference;

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->volume_SoftIn:Landroid/preference/CheckBoxPreference;

    .line 116
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Audio;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    const-string v1, "reverb_OnOff_Quran"

    invoke-virtual {p1, v1}, Landroid/preference/PreferenceManager;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/CheckBoxPreference;

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->reverb_Quran:Landroid/preference/CheckBoxPreference;

    .line 117
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Audio;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    const-string v1, "reverb_inEND_OnOff_Quran"

    invoke-virtual {p1, v1}, Landroid/preference/PreferenceManager;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/CheckBoxPreference;

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->reverb_inEND_Quran:Landroid/preference/CheckBoxPreference;

    .line 123
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Audio;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    const-string v1, "DataStorage_List"

    invoke-virtual {p1, v1}, Landroid/preference/PreferenceManager;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/ListPreference;

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->ListStoragePlace:Landroid/preference/ListPreference;

    .line 124
    invoke-direct {p0}, Ling/galgaev/quran/menu/MenuF_Audio;->setValuesStorageList()V

    .line 126
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Audio;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    const-string v1, "UniversalList_Chteci"

    invoke-virtual {p1, v1}, Landroid/preference/PreferenceManager;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/ListPreference;

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->ListChteciKorana:Landroid/preference/ListPreference;

    .line 128
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Audio;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    const-string v1, "synchron_Audio"

    invoke-virtual {p1, v1}, Landroid/preference/PreferenceManager;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/ListPreference;

    iput-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->ListSyncTime:Landroid/preference/ListPreference;

    .line 133
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->bez_interval:Z

    .line 135
    invoke-virtual {p0}, Ling/galgaev/quran/menu/MenuF_Audio;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object p1

    const-string v0, "PWR_Player_ON"

    invoke-virtual {p1, v0}, Landroid/preference/PreferenceManager;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/CheckBoxPreference;

    .line 137
    new-instance v0, Ling/galgaev/quran/menu/MenuF_Audio$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/MenuF_Audio$2;-><init>(Ling/galgaev/quran/menu/MenuF_Audio;)V

    invoke-virtual {p1, v0}, Landroid/preference/CheckBoxPreference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 148
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->volume_SAWin:Landroid/preference/CheckBoxPreference;

    new-instance v0, Ling/galgaev/quran/menu/MenuF_Audio$3;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/MenuF_Audio$3;-><init>(Ling/galgaev/quran/menu/MenuF_Audio;)V

    invoke-virtual {p1, v0}, Landroid/preference/CheckBoxPreference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 160
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->volume_SoftIn:Landroid/preference/CheckBoxPreference;

    new-instance v0, Ling/galgaev/quran/menu/MenuF_Audio$4;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/MenuF_Audio$4;-><init>(Ling/galgaev/quran/menu/MenuF_Audio;)V

    invoke-virtual {p1, v0}, Landroid/preference/CheckBoxPreference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 172
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->reverb_Quran:Landroid/preference/CheckBoxPreference;

    new-instance v0, Ling/galgaev/quran/menu/MenuF_Audio$5;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/MenuF_Audio$5;-><init>(Ling/galgaev/quran/menu/MenuF_Audio;)V

    invoke-virtual {p1, v0}, Landroid/preference/CheckBoxPreference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 180
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->reverb_inEND_Quran:Landroid/preference/CheckBoxPreference;

    new-instance v0, Ling/galgaev/quran/menu/MenuF_Audio$6;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/MenuF_Audio$6;-><init>(Ling/galgaev/quran/menu/MenuF_Audio;)V

    invoke-virtual {p1, v0}, Landroid/preference/CheckBoxPreference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 188
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->Star_DynamChtech:Landroid/preference/CheckBoxPreference;

    new-instance v0, Ling/galgaev/quran/menu/MenuF_Audio$7;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/MenuF_Audio$7;-><init>(Ling/galgaev/quran/menu/MenuF_Audio;)V

    invoke-virtual {p1, v0}, Landroid/preference/CheckBoxPreference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 207
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->Dynamic_chtec:Landroid/preference/CheckBoxPreference;

    new-instance v0, Ling/galgaev/quran/menu/MenuF_Audio$8;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/MenuF_Audio$8;-><init>(Ling/galgaev/quran/menu/MenuF_Audio;)V

    .line 208
    invoke-virtual {p1, v0}, Landroid/preference/CheckBoxPreference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 224
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->Audio_Quran:Landroid/preference/CheckBoxPreference;

    new-instance v0, Ling/galgaev/quran/menu/MenuF_Audio$9;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/MenuF_Audio$9;-><init>(Ling/galgaev/quran/menu/MenuF_Audio;)V

    .line 225
    invoke-virtual {p1, v0}, Landroid/preference/CheckBoxPreference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 250
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->Audio_Translate:Landroid/preference/CheckBoxPreference;

    new-instance v0, Ling/galgaev/quran/menu/MenuF_Audio$10;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/MenuF_Audio$10;-><init>(Ling/galgaev/quran/menu/MenuF_Audio;)V

    .line 251
    invoke-virtual {p1, v0}, Landroid/preference/CheckBoxPreference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 273
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->Bez_intervalnoe_chtenie:Landroid/preference/SwitchPreference;

    new-instance v0, Ling/galgaev/quran/menu/MenuF_Audio$11;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/MenuF_Audio$11;-><init>(Ling/galgaev/quran/menu/MenuF_Audio;)V

    invoke-virtual {p1, v0}, Landroid/preference/SwitchPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 293
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->ListChteciKorana:Landroid/preference/ListPreference;

    new-instance v0, Ling/galgaev/quran/menu/MenuF_Audio$12;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/MenuF_Audio$12;-><init>(Ling/galgaev/quran/menu/MenuF_Audio;)V

    invoke-virtual {p1, v0}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 308
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->ListSyncTime:Landroid/preference/ListPreference;

    new-instance v0, Ling/galgaev/quran/menu/MenuF_Audio$13;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/MenuF_Audio$13;-><init>(Ling/galgaev/quran/menu/MenuF_Audio;)V

    invoke-virtual {p1, v0}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 324
    iget-object p1, p0, Ling/galgaev/quran/menu/MenuF_Audio;->ListStoragePlace:Landroid/preference/ListPreference;

    new-instance v0, Ling/galgaev/quran/menu/MenuF_Audio$14;

    invoke-direct {v0, p0}, Ling/galgaev/quran/menu/MenuF_Audio$14;-><init>(Ling/galgaev/quran/menu/MenuF_Audio;)V

    invoke-virtual {p1, v0}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    .line 59
    invoke-super {p0, p1, p2, p3}, Landroid/preference/PreferenceFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onResume()V
    .locals 0

    .line 47
    invoke-super {p0}, Landroid/preference/PreferenceFragment;->onResume()V

    return-void
.end method

.method public startDialogAfterTime()V
    .locals 4

    .line 71
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 72
    new-instance v1, Ling/galgaev/quran/menu/MenuF_Audio$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/menu/MenuF_Audio$1;-><init>(Ling/galgaev/quran/menu/MenuF_Audio;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
