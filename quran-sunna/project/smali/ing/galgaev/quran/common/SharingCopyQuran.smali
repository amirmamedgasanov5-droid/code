.class public Ling/galgaev/quran/common/SharingCopyQuran;
.super Ljava/lang/Object;
.source "SharingCopyQuran.java"


# static fields
.field private static final TEXT_NOT_PUBLIC:Ljava/lang/String; = "\u042d\u0422\u041e\u0422 \u0421\u041c\u042b\u0421\u041b\u041e\u0412\u041e\u0419 \u041f\u0415\u0420\u0415\u0412\u041e\u0414 \u041d\u0415 \u0413\u041e\u0422\u041e\u0412 \u041e\u041a\u041e\u041d\u0427\u0410\u0422\u0415\u041b\u042c\u041d\u041e"


# instance fields
.field QURAN:Ljava/lang/String;

.field SMISLI:Ljava/lang/String;

.field TAFSIR:Ljava/lang/String;

.field ayaNum:I

.field ctx:Landroid/content/Context;

.field isArabVis:Z

.field isPNGvis:Z

.field isPerevodVis:Z

.field isTafsirVis:Z

.field isToUpperCase:Z

.field private res:Ling/galgaev/quran/common/KoranResInst;

.field shareModel:Ling/galgaev/quran/objects/ModelShareQuran;

.field suraNum:I

.field teloTexta:Ljava/lang/StringBuilder;

.field zagolovokTexta:Ljava/lang/StringBuilder;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ling/galgaev/quran/objects/ModelShareQuran;)V
    .locals 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "Quran - "

    .line 22
    iput-object v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->QURAN:Ljava/lang/String;

    const-string v0, "\u041a\u043e\u0440\u0430\u043d - \u0421\u043c\u044b\u0441\u043b\u043e\u0432\u043e\u0439 \u043f\u0435\u0440\u0435\u0432\u043e\u0434 - "

    .line 23
    iput-object v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->SMISLI:Ljava/lang/String;

    const-string v0, "\u0422\u043e\u043b\u043a\u043e\u0432\u0430\u043d\u0438\u0435 - "

    .line 24
    iput-object v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->TAFSIR:Ljava/lang/String;

    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isTafsirVis:Z

    iput-boolean v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isArabVis:Z

    iput-boolean v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isPerevodVis:Z

    iput-boolean v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isPNGvis:Z

    .line 30
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->zagolovokTexta:Ljava/lang/StringBuilder;

    .line 31
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->teloTexta:Ljava/lang/StringBuilder;

    .line 35
    iput-object p1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->ctx:Landroid/content/Context;

    .line 36
    iget-object p1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->ctx:Landroid/content/Context;

    invoke-static {p1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->res:Ling/galgaev/quran/common/KoranResInst;

    .line 37
    invoke-virtual {p0}, Ling/galgaev/quran/common/SharingCopyQuran;->sPrefCheck()V

    .line 39
    iput-object p2, p0, Ling/galgaev/quran/common/SharingCopyQuran;->shareModel:Ling/galgaev/quran/objects/ModelShareQuran;

    .line 41
    invoke-virtual {p2}, Ling/galgaev/quran/objects/ModelShareQuran;->get_nSura()I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->suraNum:I

    .line 42
    invoke-virtual {p2}, Ling/galgaev/quran/objects/ModelShareQuran;->get_nAya()I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->ayaNum:I

    .line 44
    iget-object p1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->shareModel:Ling/galgaev/quran/objects/ModelShareQuran;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelShareQuran;->getOneTxtTafsir()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    .line 45
    iput-boolean v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isTafsirVis:Z

    .line 47
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Ling/galgaev/quran/common/SharingCopyQuran;->suraNum:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Ling/galgaev/quran/common/SharingCopyQuran;->ayaNum:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/common/SharingCopyQuran;->createSubject_Title(Ljava/lang/String;)V

    .line 48
    invoke-virtual {p0}, Ling/galgaev/quran/common/SharingCopyQuran;->createBody_Content()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/ModelShareQuran;",
            ">;)V"
        }
    .end annotation

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "Quran - "

    .line 22
    iput-object v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->QURAN:Ljava/lang/String;

    const-string v0, "\u041a\u043e\u0440\u0430\u043d - \u0421\u043c\u044b\u0441\u043b\u043e\u0432\u043e\u0439 \u043f\u0435\u0440\u0435\u0432\u043e\u0434 - "

    .line 23
    iput-object v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->SMISLI:Ljava/lang/String;

    const-string v0, "\u0422\u043e\u043b\u043a\u043e\u0432\u0430\u043d\u0438\u0435 - "

    .line 24
    iput-object v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->TAFSIR:Ljava/lang/String;

    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isTafsirVis:Z

    iput-boolean v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isArabVis:Z

    iput-boolean v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isPerevodVis:Z

    iput-boolean v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isPNGvis:Z

    .line 30
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->zagolovokTexta:Ljava/lang/StringBuilder;

    .line 31
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->teloTexta:Ljava/lang/StringBuilder;

    .line 53
    iput-object p1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->ctx:Landroid/content/Context;

    .line 54
    invoke-static {p1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->res:Ling/galgaev/quran/common/KoranResInst;

    .line 55
    invoke-virtual {p0}, Ling/galgaev/quran/common/SharingCopyQuran;->sPrefCheck()V

    .line 56
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_3

    .line 60
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/ModelShareQuran;

    iput-object v2, p0, Ling/galgaev/quran/common/SharingCopyQuran;->shareModel:Ling/galgaev/quran/objects/ModelShareQuran;

    .line 62
    iget-object v2, p0, Ling/galgaev/quran/common/SharingCopyQuran;->shareModel:Ling/galgaev/quran/objects/ModelShareQuran;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/ModelShareQuran;->get_nSura()I

    move-result v2

    iput v2, p0, Ling/galgaev/quran/common/SharingCopyQuran;->suraNum:I

    .line 63
    iget-object v2, p0, Ling/galgaev/quran/common/SharingCopyQuran;->shareModel:Ling/galgaev/quran/objects/ModelShareQuran;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/ModelShareQuran;->get_nAya()I

    move-result v2

    iput v2, p0, Ling/galgaev/quran/common/SharingCopyQuran;->ayaNum:I

    .line 65
    iget-object v2, p0, Ling/galgaev/quran/common/SharingCopyQuran;->shareModel:Ling/galgaev/quran/objects/ModelShareQuran;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/ModelShareQuran;->getOneTxtTafsir()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    .line 66
    iput-boolean v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isTafsirVis:Z

    :cond_0
    if-nez v1, :cond_2

    .line 69
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/common/SharingCopyQuran;->suraNum:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/common/SharingCopyQuran;->ayaNum:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    if-le p1, v3, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Ling/galgaev/quran/common/SharingCopyQuran;->ayaNum:I

    add-int/2addr v5, p1

    sub-int/2addr v5, v3

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    const-string v3, ""

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ling/galgaev/quran/common/SharingCopyQuran;->createSubject_Title(Ljava/lang/String;)V

    .line 71
    :cond_2
    invoke-virtual {p0}, Ling/galgaev/quran/common/SharingCopyQuran;->createBody_Content()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private getTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 92
    iget-object v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->ctx:Landroid/content/Context;

    invoke-static {p1}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->getByKey(Ljava/lang/String;)Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    move-result-object p1

    iget p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public copyNow()V
    .locals 4

    .line 158
    iget-object v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->ctx:Landroid/content/Context;

    const-string v1, "\u0421\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u043e \u0432 \u0431\u0443\u0444\u0435\u0440 \u043e\u0431\u043c\u0435\u043d\u0430"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 160
    iget-object v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->ctx:Landroid/content/Context;

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 161
    iget-object v1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->zagolovokTexta:Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\r"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ling/galgaev/quran/common/SharingCopyQuran;->teloTexta:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u041a\u043e\u0440\u0430\u043d - \u0422\u0430\u0444\u0441\u0438\u0440"

    invoke-static {v2, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    .line 162
    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    return-void
.end method

.method createBody_Content()V
    .locals 6

    .line 101
    iget-boolean v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isArabVis:Z

    iget-boolean v1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isPNGvis:Z

    or-int/2addr v0, v1

    const-string v1, ""

    const-string v2, "<br/>"

    if-eqz v0, :cond_1

    .line 102
    iget-object v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->shareModel:Ling/galgaev/quran/objects/ModelShareQuran;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/ModelShareQuran;->getOneTxtAya()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ling/galgaev/quran/common/SharingCopyQuran;->shareModel:Ling/galgaev/quran/objects/ModelShareQuran;

    invoke-virtual {v3}, Ling/galgaev/quran/objects/ModelShareQuran;->getOneTxtAya()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 105
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ling/galgaev/quran/common/SharingCopyQuran;->res:Ling/galgaev/quran/common/KoranResInst;

    sget-object v4, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_SIMPLE_EXCH:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v4, v4, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    iget-object v5, p0, Ling/galgaev/quran/common/SharingCopyQuran;->shareModel:Ling/galgaev/quran/objects/ModelShareQuran;

    invoke-virtual {v5}, Ling/galgaev/quran/objects/ModelShareQuran;->get_nSura()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Ling/galgaev/quran/common/KoranResInst;->getTextByNameKey(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Ling/galgaev/quran/common/SharingCopyQuran;->shareModel:Ling/galgaev/quran/objects/ModelShareQuran;

    invoke-virtual {v4}, Ling/galgaev/quran/objects/ModelShareQuran;->get_nAya()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    aget-object v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 107
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    move-object v0, v1

    .line 110
    :goto_1
    iget-boolean v3, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isPerevodVis:Z

    if-eqz v3, :cond_6

    .line 113
    iget-object v3, p0, Ling/galgaev/quran/common/SharingCopyQuran;->shareModel:Ling/galgaev/quran/objects/ModelShareQuran;

    invoke-virtual {v3}, Ling/galgaev/quran/objects/ModelShareQuran;->getKeyPerevod()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_NEW:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v4, v4, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 114
    iget-object v3, p0, Ling/galgaev/quran/common/SharingCopyQuran;->shareModel:Ling/galgaev/quran/objects/ModelShareQuran;

    const-string v4, "\u042d\u0422\u041e\u0422 \u0421\u041c\u042b\u0421\u041b\u041e\u0412\u041e\u0419 \u041f\u0415\u0420\u0415\u0412\u041e\u0414 \u041d\u0415 \u0413\u041e\u0422\u041e\u0412 \u041e\u041a\u041e\u041d\u0427\u0410\u0422\u0415\u041b\u042c\u041d\u041e"

    invoke-virtual {v3, v4}, Ling/galgaev/quran/objects/ModelShareQuran;->setTxtPerevod(Ljava/lang/String;)V

    .line 117
    :cond_2
    iget-object v3, p0, Ling/galgaev/quran/common/SharingCopyQuran;->shareModel:Ling/galgaev/quran/objects/ModelShareQuran;

    invoke-virtual {v3}, Ling/galgaev/quran/objects/ModelShareQuran;->getKeyPerevod()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ADEL:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v4, v4, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 118
    iget-object v3, p0, Ling/galgaev/quran/common/SharingCopyQuran;->shareModel:Ling/galgaev/quran/objects/ModelShareQuran;

    invoke-virtual {v3}, Ling/galgaev/quran/objects/ModelShareQuran;->getOneTxtPerevod()Ljava/lang/String;

    move-result-object v4

    const-string v5, "#"

    invoke-virtual {v4, v5, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ling/galgaev/quran/objects/ModelShareQuran;->setTxtPerevod(Ljava/lang/String;)V

    .line 121
    :cond_3
    iget-boolean v1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isTafsirVis:Z

    if-eqz v1, :cond_5

    .line 122
    iget-boolean v1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isToUpperCase:Z

    if-eqz v1, :cond_4

    .line 123
    iget-object v1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->shareModel:Ling/galgaev/quran/objects/ModelShareQuran;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelShareQuran;->getOneTxtPerevod()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ling/galgaev/quran/objects/ModelShareQuran;->setTxtPerevod(Ljava/lang/String;)V

    goto :goto_2

    .line 125
    :cond_4
    iget-object v1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->shareModel:Ling/galgaev/quran/objects/ModelShareQuran;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelShareQuran;->getOneTxtPerevod()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ling/galgaev/quran/objects/ModelShareQuran;->setTxtPerevod(Ljava/lang/String;)V

    .line 128
    :cond_5
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->shareModel:Ling/galgaev/quran/objects/ModelShareQuran;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/ModelShareQuran;->getOneTxtPerevod()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 131
    :cond_6
    iget-boolean v1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isTafsirVis:Z

    if-eqz v1, :cond_7

    .line 132
    iget-object v1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->shareModel:Ling/galgaev/quran/objects/ModelShareQuran;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/ModelShareQuran;->getOneTxtTafsir()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x5

    if-le v1, v3, :cond_7

    .line 133
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->shareModel:Ling/galgaev/quran/objects/ModelShareQuran;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/ModelShareQuran;->getOneTxtTafsir()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 136
    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "<br/>&nbsp;&nbsp;&nbsp;&nbsp;("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->res:Ling/galgaev/quran/common/KoranResInst;

    iget v2, p0, Ling/galgaev/quran/common/SharingCopyQuran;->suraNum:I

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v2}, Ling/galgaev/quran/common/KoranResInst;->getSurTitleOne_Transliteration(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", \u0430\u044f\u0442 "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->ayaNum:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")<br/><br/><br/>"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 139
    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    .line 141
    iget-object v1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->teloTexta:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method createSubject_Title(Ljava/lang/String;)V
    .locals 4

    .line 79
    iget-boolean v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isTafsirVis:Z

    if-eqz v0, :cond_0

    .line 80
    iget-object v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->zagolovokTexta:Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/common/SharingCopyQuran;->TAFSIR:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/common/SharingCopyQuran;->shareModel:Ling/galgaev/quran/objects/ModelShareQuran;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/ModelShareQuran;->getKeyTfs()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Ling/galgaev/quran/common/SharingCopyQuran;->getTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\r "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/common/SharingCopyQuran;->res:Ling/galgaev/quran/common/KoranResInst;

    iget v3, p0, Ling/galgaev/quran/common/SharingCopyQuran;->suraNum:I

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v2, v3}, Ling/galgaev/quran/common/KoranResInst;->getSurTitleOne_Perevod(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 81
    :cond_0
    iget-boolean v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isPerevodVis:Z

    if-eqz v0, :cond_1

    .line 82
    iget-object v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->zagolovokTexta:Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/common/SharingCopyQuran;->SMISLI:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/common/SharingCopyQuran;->res:Ling/galgaev/quran/common/KoranResInst;

    iget v3, p0, Ling/galgaev/quran/common/SharingCopyQuran;->suraNum:I

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v2, v3}, Ling/galgaev/quran/common/KoranResInst;->getSurTitleOne_Perevod(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 83
    :cond_1
    iget-boolean v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isArabVis:Z

    iget-boolean v1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isPNGvis:Z

    or-int/2addr v0, v1

    if-eqz v0, :cond_2

    .line 84
    iget-object v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->zagolovokTexta:Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/common/SharingCopyQuran;->QURAN:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->res:Ling/galgaev/quran/common/KoranResInst;

    iget v2, p0, Ling/galgaev/quran/common/SharingCopyQuran;->suraNum:I

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {p1, v2}, Ling/galgaev/quran/common/KoranResInst;->getSurTitleOne_Arabic(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    :cond_2
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->zagolovokTexta:Ljava/lang/StringBuilder;

    const-string v0, "\n \n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method sPrefCheck()V
    .locals 4

    .line 167
    iget-object v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->ctx:Landroid/content/Context;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x1

    const-string v2, "TransVisibilityChb"

    .line 168
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isTafsirVis:Z

    const-string v2, "ArabVisibilityChb"

    .line 169
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isArabVis:Z

    const-string v2, "PerevodVisibilityChb"

    .line 170
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isPerevodVis:Z

    const-string v2, "PNGVisibilityChb"

    const/4 v3, 0x0

    .line 171
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isPNGvis:Z

    const-string v2, "isToUpperCaseChb"

    .line 173
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/SharingCopyQuran;->isToUpperCase:Z

    return-void
.end method

.method public shareNow()V
    .locals 4

    .line 147
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "text/plain"

    .line 148
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 150
    iget-object v1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->zagolovokTexta:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.SUBJECT"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 151
    iget-object v1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->zagolovokTexta:Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\r"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ling/galgaev/quran/common/SharingCopyQuran;->teloTexta:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.TEXT"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 153
    iget-object v1, p0, Ling/galgaev/quran/common/SharingCopyQuran;->ctx:Landroid/content/Context;

    const-string v2, "\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f"

    invoke-static {v0, v2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
