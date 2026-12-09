.class Ling/galgaev/quran/common/ArabicReshaper$DecomposedWord;
.super Ljava/lang/Object;
.source "ArabicReshaper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/common/ArabicReshaper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DecomposedWord"
.end annotation


# instance fields
.field harakatesPositions:[I

.field lettersPositions:[I

.field stripedHarakates:[C

.field stripedRegularLetters:[C

.field final synthetic this$0:Ling/galgaev/quran/common/ArabicReshaper;


# direct methods
.method constructor <init>(Ling/galgaev/quran/common/ArabicReshaper;Ljava/lang/String;)V
    .locals 5

    .line 297
    iput-object p1, p0, Ling/galgaev/quran/common/ArabicReshaper$DecomposedWord;->this$0:Ling/galgaev/quran/common/ArabicReshaper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 298
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 301
    invoke-virtual {p2, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {p1, v4}, Ling/galgaev/quran/common/ArabicReshaper;->access$000(Ling/galgaev/quran/common/ArabicReshaper;C)Z

    move-result v4

    if-eqz v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 305
    :cond_1
    new-array v2, v3, [I

    iput-object v2, p0, Ling/galgaev/quran/common/ArabicReshaper$DecomposedWord;->harakatesPositions:[I

    .line 306
    new-array v2, v3, [C

    iput-object v2, p0, Ling/galgaev/quran/common/ArabicReshaper$DecomposedWord;->stripedHarakates:[C

    sub-int/2addr v0, v3

    .line 307
    new-array v2, v0, [I

    iput-object v2, p0, Ling/galgaev/quran/common/ArabicReshaper$DecomposedWord;->lettersPositions:[I

    .line 308
    new-array v0, v0, [C

    iput-object v0, p0, Ling/galgaev/quran/common/ArabicReshaper$DecomposedWord;->stripedRegularLetters:[C

    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 312
    :goto_1
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_3

    .line 313
    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {p1, v3}, Ling/galgaev/quran/common/ArabicReshaper;->access$000(Ling/galgaev/quran/common/ArabicReshaper;C)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 314
    iget-object v3, p0, Ling/galgaev/quran/common/ArabicReshaper$DecomposedWord;->harakatesPositions:[I

    aput v1, v3, v2

    .line 315
    iget-object v3, p0, Ling/galgaev/quran/common/ArabicReshaper$DecomposedWord;->stripedHarakates:[C

    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    aput-char v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 318
    :cond_2
    iget-object v3, p0, Ling/galgaev/quran/common/ArabicReshaper$DecomposedWord;->lettersPositions:[I

    aput v1, v3, v0

    .line 319
    iget-object v3, p0, Ling/galgaev/quran/common/ArabicReshaper$DecomposedWord;->stripedRegularLetters:[C

    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    aput-char v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method


# virtual methods
.method reconstructWord(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 332
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v1, p0, Ling/galgaev/quran/common/ArabicReshaper$DecomposedWord;->stripedHarakates:[C

    array-length v1, v1

    add-int/2addr v0, v1

    new-array v0, v0, [C

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 333
    :goto_0
    iget-object v3, p0, Ling/galgaev/quran/common/ArabicReshaper$DecomposedWord;->lettersPositions:[I

    array-length v4, v3

    if-ge v2, v4, :cond_0

    .line 334
    aget v3, v3, v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    aput-char v4, v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 337
    :cond_0
    :goto_1
    iget-object p1, p0, Ling/galgaev/quran/common/ArabicReshaper$DecomposedWord;->harakatesPositions:[I

    array-length v2, p1

    if-ge v1, v2, :cond_1

    .line 338
    aget p1, p1, v1

    iget-object v2, p0, Ling/galgaev/quran/common/ArabicReshaper$DecomposedWord;->stripedHarakates:[C

    aget-char v2, v2, v1

    aput-char v2, v0, p1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 342
    :cond_1
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/String;-><init>([C)V

    return-object p1
.end method
