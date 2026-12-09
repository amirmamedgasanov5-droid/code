.class public Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;
.super Ljava/util/GregorianCalendar;
.source "UmmalquraCalendar.java"


# static fields
.field public static final JUMADA_AWWAL:I = 0x4

.field public static final JUMADA_THANI:I = 0x5

.field public static final MUHARRAM:I = 0x0

.field public static final RABI_AWWAL:I = 0x2

.field public static final RABI_THANI:I = 0x3

.field public static final RAJAB:I = 0x6

.field public static final RAMADHAN:I = 0x8

.field public static final SAFAR:I = 0x1

.field public static final SHAABAN:I = 0x7

.field public static final SHAWWAL:I = 0x9

.field public static final THUL_HIJJAH:I = 0xb

.field public static final THUL_QIDAH:I = 0xa


# instance fields
.field protected hFields:[I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 125
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;-><init>(Ljava/util/TimeZone;Ljava/util/Locale;)V

    return-void
.end method

.method public constructor <init>(III)V
    .locals 7

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    .line 160
    invoke-direct/range {v0 .. v6}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;-><init>(IIIIII)V

    return-void
.end method

.method public constructor <init>(IIIII)V
    .locals 7

    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    .line 178
    invoke-direct/range {v0 .. v6}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;-><init>(IIIIII)V

    return-void
.end method

.method public constructor <init>(IIIIII)V
    .locals 1

    .line 196
    invoke-direct {p0}, Ljava/util/GregorianCalendar;-><init>()V

    const/4 v0, 0x1

    .line 198
    invoke-virtual {p0, v0, p1}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->set(II)V

    const/4 p1, 0x2

    .line 199
    invoke-virtual {p0, p1, p2}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->set(II)V

    const/4 p1, 0x5

    .line 200
    invoke-virtual {p0, p1, p3}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->set(II)V

    const/16 p1, 0xb

    .line 201
    invoke-virtual {p0, p1, p4}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->set(II)V

    const/16 p1, 0xc

    .line 202
    invoke-virtual {p0, p1, p5}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->set(II)V

    const/16 p1, 0xd

    .line 203
    invoke-virtual {p0, p1, p6}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->set(II)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Locale;)V
    .locals 1

    .line 135
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;-><init>(Ljava/util/TimeZone;Ljava/util/Locale;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/TimeZone;Ljava/util/Locale;)V
    .locals 0

    .line 146
    invoke-direct {p0, p1, p2}, Ljava/util/GregorianCalendar;-><init>(Ljava/util/TimeZone;Ljava/util/Locale;)V

    return-void
.end method

.method private getDisplayNamesImpl(IILjava/util/Locale;)Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/Locale;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 383
    new-instance v0, Lcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;

    invoke-direct {v0, p3}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;-><init>(Ljava/util/Locale;)V

    .line 384
    invoke-direct {p0, p1, p2, v0}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->getFieldStrings(IILcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;)[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 386
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    const/4 p3, 0x0

    .line 387
    :goto_0
    array-length v0, p1

    if-ge p3, v0, :cond_1

    .line 388
    aget-object v0, p1, p3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 391
    :cond_0
    aget-object v0, p1, p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_1
    return-object p2

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method private getFieldStrings(IILcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;)[Ljava/lang/String;
    .locals 1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    const/4 p1, 0x1

    if-ne p1, p2, :cond_0

    .line 402
    invoke-virtual {p3}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;->getShortMonths()[Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    if-ne v0, p2, :cond_1

    .line 406
    invoke-virtual {p3}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;->getMonths()[Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public static lengthOfMonth(II)I
    .locals 0

    .line 215
    invoke-static {p0, p1}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraGregorianConverter;->getDaysInMonth(II)I

    move-result p0

    return p0
.end method

.method public static lengthOfYear(I)I
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0xb

    if-gt v0, v2, :cond_0

    .line 228
    invoke-static {p0, v0}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->lengthOfMonth(II)I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v1
.end method


# virtual methods
.method protected computeFields()V
    .locals 4

    .line 423
    invoke-super {p0}, Ljava/util/GregorianCalendar;->computeFields()V

    .line 425
    iget-object v0, p0, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->hFields:[I

    if-nez v0, :cond_0

    .line 426
    iget-object v0, p0, Ljava/util/GregorianCalendar;->fields:[I

    array-length v0, v0

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->hFields:[I

    .line 429
    :cond_0
    iget-wide v0, p0, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->time:J

    invoke-static {v0, v1}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraGregorianConverter;->toHijri(J)[I

    move-result-object v0

    .line 430
    iget-object v1, p0, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->hFields:[I

    const/4 v2, 0x0

    aget v2, v0, v2

    const/4 v3, 0x1

    aput v2, v1, v3

    .line 431
    aget v2, v0, v3

    const/4 v3, 0x2

    aput v2, v1, v3

    const/4 v2, 0x5

    .line 432
    aget v0, v0, v3

    aput v0, v1, v2

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 414
    instance-of v0, p1, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;

    if-eqz v0, :cond_0

    invoke-super {p0, p1}, Ljava/util/GregorianCalendar;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public get(I)I
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 240
    :cond_0
    invoke-super {p0, p1}, Ljava/util/GregorianCalendar;->get(I)I

    move-result p1

    return p1

    .line 237
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->hFields:[I

    aget p1, v0, p1

    return p1
.end method

.method public getDisplayName(IILjava/util/Locale;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 317
    new-instance v0, Lcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;

    invoke-direct {v0, p3}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;-><init>(Ljava/util/Locale;)V

    .line 318
    invoke-direct {p0, p1, p2, v0}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->getFieldStrings(IILcom/github/msarhan/ummalqura/calendar/UmmalquraDateFormatSymbols;)[Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 320
    invoke-virtual {p0, p1}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->get(I)I

    move-result p1

    .line 321
    array-length p3, p2

    if-ge p1, p3, :cond_0

    .line 322
    aget-object p1, p2, p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1

    .line 329
    :cond_1
    invoke-super {p0, p1, p2, p3}, Ljava/util/GregorianCalendar;->getDisplayName(IILjava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getDisplayNames(IILjava/util/Locale;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/Locale;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x2

    if-ne p1, v0, :cond_3

    if-nez p2, :cond_2

    const/4 p2, 0x1

    .line 364
    invoke-direct {p0, p1, p2, p3}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->getDisplayNamesImpl(IILjava/util/Locale;)Ljava/util/Map;

    move-result-object p2

    .line 365
    invoke-direct {p0, p1, v0, p3}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->getDisplayNamesImpl(IILjava/util/Locale;)Ljava/util/Map;

    move-result-object p1

    if-nez p2, :cond_0

    return-object p1

    :cond_0
    if-eqz p1, :cond_1

    .line 370
    invoke-interface {p2, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_1
    return-object p2

    .line 376
    :cond_2
    invoke-direct {p0, p1, p2, p3}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->getDisplayNamesImpl(IILjava/util/Locale;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    .line 379
    :cond_3
    invoke-super {p0, p1, p2, p3}, Ljava/util/GregorianCalendar;->getDisplayNames(IILjava/util/Locale;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method public hashCode()I
    .locals 1

    .line 418
    invoke-super {p0}, Ljava/util/GregorianCalendar;->hashCode()I

    move-result v0

    xor-int/lit16 v0, v0, 0x26e

    return v0
.end method

.method public lengthOfMonth()I
    .locals 2

    const/4 v0, 0x1

    .line 276
    invoke-virtual {p0, v0}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->get(I)I

    move-result v0

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->get(I)I

    move-result v1

    invoke-static {v0, v1}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->lengthOfMonth(II)I

    move-result v0

    return v0
.end method

.method public lengthOfYear()I
    .locals 1

    const/4 v0, 0x1

    .line 286
    invoke-virtual {p0, v0}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->get(I)I

    move-result v0

    invoke-static {v0}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->lengthOfYear(I)I

    move-result v0

    return v0
.end method

.method public set(II)V
    .locals 5

    const/4 v0, 0x5

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq p1, v2, :cond_1

    if-eq p1, v1, :cond_1

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 264
    :cond_0
    invoke-super {p0, p1, p2}, Ljava/util/GregorianCalendar;->set(II)V

    goto :goto_2

    .line 246
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->getTime()Ljava/util/Date;

    move-result-object v3

    invoke-static {v3}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraGregorianConverter;->toHijri(Ljava/util/Date;)[I

    move-result-object v3

    const/4 v4, 0x0

    if-ne p1, v2, :cond_2

    .line 248
    aput p2, v3, v4

    goto :goto_1

    :cond_2
    if-ne p1, v1, :cond_3

    .line 250
    aput p2, v3, v2

    goto :goto_1

    .line 252
    :cond_3
    aput p2, v3, v1

    .line 255
    :goto_1
    aget p1, v3, v4

    aget p2, v3, v2

    aget v3, v3, v1

    invoke-static {p1, p2, v3}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraGregorianConverter;->toGregorian(III)[I

    move-result-object p1

    .line 258
    aget p2, p1, v4

    invoke-super {p0, v2, p2}, Ljava/util/GregorianCalendar;->set(II)V

    .line 259
    aget p2, p1, v2

    invoke-super {p0, v1, p2}, Ljava/util/GregorianCalendar;->set(II)V

    .line 260
    aget p1, p1, v1

    invoke-super {p0, v0, p1}, Ljava/util/GregorianCalendar;->set(II)V

    .line 261
    invoke-virtual {p0}, Lcom/github/msarhan/ummalqura/calendar/UmmalquraCalendar;->complete()V

    :goto_2
    return-void
.end method
