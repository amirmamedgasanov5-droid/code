.class public Lcom/mta/tehreer/internal/util/StringUtils;
.super Ljava/lang/Object;
.source "StringUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static copyString(Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 4

    .line 25
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 26
    new-array v1, v0, [C

    .line 28
    instance-of v2, p0, Landroid/text/GetChars;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 29
    check-cast p0, Landroid/text/GetChars;

    invoke-interface {p0, v3, v0, v1, v3}, Landroid/text/GetChars;->getChars(II[CI)V

    goto :goto_1

    :cond_0
    :goto_0
    if-ge v3, v0, :cond_1

    .line 32
    invoke-interface {p0, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    aput-char v2, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 36
    :cond_1
    :goto_1
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v1}, Ljava/lang/String;-><init>([C)V

    return-object p0
.end method

.method public static getLeadingWhitespaceEnd(Ljava/lang/CharSequence;II)I
    .locals 1

    :goto_0
    if-ge p1, p2, :cond_1

    .line 41
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v0

    if-nez v0, :cond_0

    return p1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return p2
.end method

.method public static getTrailingWhitespaceStart(Ljava/lang/CharSequence;II)I
    .locals 1

    add-int/lit8 p2, p2, -0x1

    :goto_0
    if-lt p2, p1, :cond_1

    .line 51
    invoke-interface {p0, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v0

    if-nez v0, :cond_0

    add-int/lit8 p2, p2, 0x1

    return p2

    :cond_0
    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_1
    return p1
.end method
