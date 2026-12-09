.class public Ling/galgaev/quran/common/StartQuranMode;
.super Ljava/lang/Object;
.source "StartQuranMode.java"


# static fields
.field public static final LAST_QURAN_MODE_KEY:Ljava/lang/String; = "last_QuranMode"

.field public static final MAIN_QURAN_MODE_PREF_NAME:Ljava/lang/String; = "main_Quran_Mode"

.field public static final QURAN_MODE_STRING_MEMOR:Ljava/lang/String; = "pref_Quran_Zubri"

.field public static final QURAN_MODE_STRING_PAGE:Ljava/lang/String; = "pref_QuranPapper"

.field public static final QURAN_MODE_STRING_PLAYER:Ljava/lang/String; = "pref_Quran_Visual"

.field public static final QURAN_MODE_STRING_READ:Ljava/lang/String; = "ing.galgaev.quran_preferences"

.field public static final QURAN_SILKA_IZ_KNIG:Ljava/lang/String; = "silka"

.field public static final SHARED_COMM_PREF:Ljava/lang/String; = "ing.galgaev.quran_preferences"

.field public static final WHAT_QURAN_KEY:Ljava/lang/String; = "otKogoPrishel"


# instance fields
.field private sPref:Landroid/content/SharedPreferences;

.field private sPrefInLocalMode:Landroid/content/SharedPreferences;

.field private selected_Mode:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/StartQuranMode;->getPrefs(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 40
    invoke-virtual {p0, p1, p2, p3, v0}, Ling/galgaev/quran/common/StartQuranMode;->startQuranModeActivity(Landroid/content/Context;IIZ)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IIZ)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/StartQuranMode;->getPrefs(Landroid/content/Context;)V

    .line 34
    invoke-virtual {p0, p1, p2, p3, p4}, Ling/galgaev/quran/common/StartQuranMode;->startQuranModeActivity(Landroid/content/Context;IIZ)V

    return-void
.end method

.method private getMyApp(Landroid/content/Context;)Ling/galgaev/quran/MyApp;
    .locals 0

    .line 94
    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/MyApp;

    return-object p1
.end method

.method private getPrefs(Landroid/content/Context;)V
    .locals 4

    const/4 v0, 0x0

    const-string v1, "ing.galgaev.quran_preferences"

    .line 45
    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/common/StartQuranMode;->sPref:Landroid/content/SharedPreferences;

    .line 48
    iget-object v2, p0, Ling/galgaev/quran/common/StartQuranMode;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "main_Quran_Mode"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/common/StartQuranMode;->selected_Mode:Ljava/lang/String;

    .line 50
    iget-object v2, p0, Ling/galgaev/quran/common/StartQuranMode;->selected_Mode:Ljava/lang/String;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 51
    :cond_0
    iput-object v1, p0, Ling/galgaev/quran/common/StartQuranMode;->selected_Mode:Ljava/lang/String;

    .line 54
    :cond_1
    iget-object v1, p0, Ling/galgaev/quran/common/StartQuranMode;->selected_Mode:Ljava/lang/String;

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/StartQuranMode;->sPrefInLocalMode:Landroid/content/SharedPreferences;

    return-void
.end method

.method private returnToLastAya(Landroid/content/Intent;IZ)V
    .locals 3

    .line 99
    iget-object v0, p0, Ling/galgaev/quran/common/StartQuranMode;->sPrefInLocalMode:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "lastSura"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, p2, :cond_0

    if-nez p3, :cond_0

    .line 102
    iget-object p2, p0, Ling/galgaev/quran/common/StartQuranMode;->sPrefInLocalMode:Landroid/content/SharedPreferences;

    const-string p3, "lastAya"

    invoke-interface {p2, p3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    const-string p3, "nomerAya"

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :cond_0
    return-void
.end method


# virtual methods
.method public startQuranModeActivity(Landroid/content/Context;IIZ)V
    .locals 2

    .line 61
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 62
    const-class v1, Ling/galgaev/quran/Q_ListMiX;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "nomerAya"

    .line 64
    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p3, "nomerSuri"

    .line 65
    invoke-virtual {v0, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 68
    iget-object p3, p0, Ling/galgaev/quran/common/StartQuranMode;->selected_Mode:Ljava/lang/String;

    const-string v1, "ing.galgaev.quran_preferences"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 71
    move-object p3, p1

    check-cast p3, Landroid/app/Activity;

    invoke-virtual {p3}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object p3

    instance-of p3, p3, Ling/galgaev/quran/MyApp;

    if-eqz p3, :cond_0

    invoke-direct {p0, p1}, Ling/galgaev/quran/common/StartQuranMode;->getMyApp(Landroid/content/Context;)Ling/galgaev/quran/MyApp;

    move-result-object p3

    iget-object p3, p3, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    if-eqz p3, :cond_0

    .line 72
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p3

    check-cast p3, Ling/galgaev/quran/MyApp;

    iget-object p3, p3, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    const/4 p4, 0x0

    invoke-virtual {p3, p2, p4}, Ling/galgaev/quran/Q_ListMiX;->someEvent(II)V

    goto :goto_0

    .line 74
    :cond_0
    const-class p3, Ling/galgaev/quran/Q_ListMiX;

    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string p3, "silka"

    .line 75
    invoke-virtual {v0, p3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 76
    invoke-direct {p0, v0, p2, p4}, Ling/galgaev/quran/common/StartQuranMode;->returnToLastAya(Landroid/content/Intent;IZ)V

    goto :goto_0

    .line 79
    :cond_1
    iget-object p3, p0, Ling/galgaev/quran/common/StartQuranMode;->selected_Mode:Ljava/lang/String;

    const-string v1, "pref_Quran_Zubri"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 80
    const-class p3, Ling/galgaev/quran/Q_Naizust;

    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 81
    invoke-direct {p0, v0, p2, p4}, Ling/galgaev/quran/common/StartQuranMode;->returnToLastAya(Landroid/content/Intent;IZ)V

    goto :goto_0

    .line 82
    :cond_2
    iget-object p3, p0, Ling/galgaev/quran/common/StartQuranMode;->selected_Mode:Ljava/lang/String;

    const-string v1, "pref_Quran_Visual"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 83
    const-class p3, Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 84
    invoke-direct {p0, v0, p2, p4}, Ling/galgaev/quran/common/StartQuranMode;->returnToLastAya(Landroid/content/Intent;IZ)V

    goto :goto_0

    .line 85
    :cond_3
    iget-object p3, p0, Ling/galgaev/quran/common/StartQuranMode;->selected_Mode:Ljava/lang/String;

    const-string v1, "pref_QuranPapper"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    .line 86
    const-class p3, Ling/galgaev/quran/Q_PaperPage;

    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 87
    invoke-direct {p0, v0, p2, p4}, Ling/galgaev/quran/common/StartQuranMode;->returnToLastAya(Landroid/content/Intent;IZ)V

    .line 90
    :cond_4
    :goto_0
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
