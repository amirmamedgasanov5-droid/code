.class public Ling/galgaev/quran/Notif/NotifContentHelper;
.super Ljava/lang/Object;
.source "NotifContentHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static anSpanAYA([Ljava/lang/String;I)Ljava/lang/String;
    .locals 0

    .line 19
    aget-object p0, p0, p1

    invoke-static {p0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p0

    .line 21
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getAyaFromLink(Landroid/content/Context;Ljava/lang/String;)[Ljava/lang/String;
    .locals 4

    const-string v0, ","

    .line 86
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    .line 89
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v0, v3

    .line 91
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    .line 94
    invoke-static {p0, v2, p1}, Ling/galgaev/quran/Notif/NotifContentHelper;->getOneAyaPerevod(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object p0

    aput-object p0, v0, v1

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    aput-object p0, v0, v3

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x2

    aput-object p0, v0, p1

    return-object v0
.end method

.method public static getOneAyaPerevod(Landroid/content/Context;II)Ljava/lang/String;
    .locals 3

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_preferences"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 61
    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v2, "Choose_Perevod"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 63
    invoke-static {p0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p0

    .line 74
    invoke-virtual {p0, v0, p1}, Ling/galgaev/quran/common/KoranResInst;->getTextByNameKey(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 75
    invoke-static {p0, p2}, Ling/galgaev/quran/Notif/NotifContentHelper;->anSpanAYA([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getQuranRes(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 33
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0335e6

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p0

    const/16 v0, 0x71

    .line 35
    invoke-static {v0}, Ling/galgaev/quran/Notif/NotifContentHelper;->getRandomInt(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v1, v0, -0x1

    .line 36
    aget p0, p0, v1

    add-int/lit8 p0, p0, -0x1

    invoke-static {p0}, Ling/galgaev/quran/Notif/NotifContentHelper;->getRandomInt(I)I

    move-result p0

    .line 38
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getRandomInt(I)I
    .locals 1

    .line 25
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 26
    invoke-virtual {v0, p0}, Ljava/util/Random;->nextInt(I)I

    move-result p0

    return p0
.end method

.method public static getRandomQuranNums(Landroid/content/Context;)[I
    .locals 4

    .line 42
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0335e6

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p0

    const/16 v0, 0x71

    .line 43
    invoke-static {v0}, Ling/galgaev/quran/Notif/NotifContentHelper;->getRandomInt(I)I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    add-int/lit8 v2, v0, -0x1

    .line 44
    aget p0, p0, v2

    sub-int/2addr p0, v1

    invoke-static {p0}, Ling/galgaev/quran/Notif/NotifContentHelper;->getRandomInt(I)I

    move-result p0

    const/4 v2, 0x2

    new-array v2, v2, [I

    const/4 v3, 0x0

    aput v0, v2, v3

    aput p0, v2, v1

    return-object v2
.end method

.method public static make_link_Quran_Random(Landroid/content/Context;)[Ljava/lang/String;
    .locals 1

    .line 51
    invoke-static {p0}, Ling/galgaev/quran/Notif/NotifContentHelper;->getQuranRes(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ling/galgaev/quran/Notif/NotifContentHelper;->getAyaFromLink(Landroid/content/Context;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
