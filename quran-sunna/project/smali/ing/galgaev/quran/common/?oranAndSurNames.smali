.class public Ling/galgaev/quran/common/КoranAndSurNames;
.super Ling/galgaev/quran/common/KoranResBase;
.source "\u041aoranAndSurNames.java"


# instance fields
.field sur_names_arab:[Ljava/lang/String;

.field sur_names_rus:[Ljava/lang/String;

.field sur_names_transcript:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/KoranResBase;-><init>(Landroid/content/Context;)V

    .line 13
    invoke-direct {p0}, Ling/galgaev/quran/common/КoranAndSurNames;->getChaptNames()V

    return-void
.end method

.method private getChaptNames()V
    .locals 2

    .line 28
    iget-object v0, p0, Ling/galgaev/quran/common/КoranAndSurNames;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f033369

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/КoranAndSurNames;->sur_names_transcript:[Ljava/lang/String;

    .line 29
    iget-object v0, p0, Ling/galgaev/quran/common/КoranAndSurNames;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f033368

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/КoranAndSurNames;->sur_names_rus:[Ljava/lang/String;

    .line 30
    iget-object v0, p0, Ling/galgaev/quran/common/КoranAndSurNames;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f033367

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/КoranAndSurNames;->sur_names_arab:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getSursTitles_Arabic()[Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Ling/galgaev/quran/common/КoranAndSurNames;->sur_names_arab:[Ljava/lang/String;

    return-object v0
.end method

.method public getSursTitles_Perevod()[Ljava/lang/String;
    .locals 1

    .line 20
    iget-object v0, p0, Ling/galgaev/quran/common/КoranAndSurNames;->sur_names_rus:[Ljava/lang/String;

    return-object v0
.end method

.method public getSursTitles_Transliteration()[Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Ling/galgaev/quran/common/КoranAndSurNames;->sur_names_transcript:[Ljava/lang/String;

    return-object v0
.end method
