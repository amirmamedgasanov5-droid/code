.class public Lcom/mta/tehreer/sfnt/tables/NameTable$Record;
.super Ljava/lang/Object;
.source "NameTable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/sfnt/tables/NameTable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Record"
.end annotation


# instance fields
.field public bytes:[B

.field public encodingId:I

.field public languageId:I

.field public nameId:I

.field public platformId:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(IIII[B)V
    .locals 0

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 132
    iput p1, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->nameId:I

    .line 133
    iput p2, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->platformId:I

    .line 134
    iput p3, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->languageId:I

    .line 135
    iput p4, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->encodingId:I

    .line 136
    iput-object p5, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->bytes:[B

    return-void
.end method


# virtual methods
.method public charset()Ljava/nio/charset/Charset;
    .locals 3

    const/4 v0, 0x0

    .line 197
    :try_start_0
    iget v1, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->platformId:I

    iget v2, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->encodingId:I

    invoke-static {v1, v2}, Lcom/mta/tehreer/sfnt/tables/SfntTables;->getNameCharset(II)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 199
    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0
    :try_end_0
    .catch Ljava/nio/charset/IllegalCharsetNameException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/nio/charset/UnsupportedCharsetException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 227
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 231
    :cond_1
    check-cast p1, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;

    .line 232
    iget v2, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->nameId:I

    iget v3, p1, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->nameId:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->platformId:I

    iget v3, p1, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->platformId:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->languageId:I

    iget v3, p1, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->languageId:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->encodingId:I

    iget v3, p1, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->encodingId:I

    if-ne v2, v3, :cond_2

    iget-object v2, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->bytes:[B

    iget-object p1, p1, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->bytes:[B

    .line 236
    invoke-static {v2, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method public hashCode()I
    .locals 2

    .line 241
    iget v0, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->nameId:I

    mul-int/lit8 v0, v0, 0x1f

    .line 242
    iget v1, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->platformId:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 243
    iget v1, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->languageId:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 244
    iget v1, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->encodingId:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 245
    iget-object v1, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->bytes:[B

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public locale()Ljava/util/Locale;
    .locals 6

    .line 152
    iget v0, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->platformId:I

    iget v1, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->languageId:I

    invoke-static {v0, v1}, Lcom/mta/tehreer/sfnt/tables/SfntTables;->getNameLocale(II)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 153
    aget-object v1, v0, v1

    const/4 v2, 0x1

    .line 154
    aget-object v2, v0, v2

    const/4 v3, 0x2

    .line 155
    aget-object v3, v0, v3

    const/4 v4, 0x3

    .line 156
    aget-object v0, v0, v4

    .line 158
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x15

    if-lt v4, v5, :cond_0

    .line 159
    new-instance v4, Ljava/util/Locale$Builder;

    invoke-direct {v4}, Ljava/util/Locale$Builder;-><init>()V

    .line 160
    invoke-virtual {v4, v1}, Ljava/util/Locale$Builder;->setLanguage(Ljava/lang/String;)Ljava/util/Locale$Builder;

    .line 161
    invoke-virtual {v4, v2}, Ljava/util/Locale$Builder;->setRegion(Ljava/lang/String;)Ljava/util/Locale$Builder;

    .line 162
    invoke-virtual {v4, v3}, Ljava/util/Locale$Builder;->setScript(Ljava/lang/String;)Ljava/util/Locale$Builder;

    .line 163
    invoke-virtual {v4, v0}, Ljava/util/Locale$Builder;->setVariant(Ljava/lang/String;)Ljava/util/Locale$Builder;

    .line 165
    invoke-virtual {v4}, Ljava/util/Locale$Builder;->build()Ljava/util/Locale;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v4, ""

    if-nez v2, :cond_1

    move-object v2, v4

    :cond_1
    if-eqz v3, :cond_2

    .line 174
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_2
    if-eqz v0, :cond_4

    .line 177
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_3

    .line 178
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0x2d

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 180
    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 183
    :cond_4
    new-instance v0, Ljava/util/Locale;

    invoke-direct {v0, v1, v2, v4}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public string()Ljava/lang/String;
    .locals 3

    .line 214
    invoke-virtual {p0}, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->charset()Ljava/nio/charset/Charset;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 215
    iget-object v1, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->bytes:[B

    if-eqz v1, :cond_0

    .line 216
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v1, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v2

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 252
    invoke-virtual {p0}, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->charset()Ljava/nio/charset/Charset;

    move-result-object v0

    .line 254
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "NameTable.Record{nameId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->nameId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", platformId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->platformId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", languageId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->languageId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", encodingId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->encodingId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", bytes="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->bytes:[B

    .line 258
    invoke-static {v2}, Lcom/mta/tehreer/internal/Description;->forByteArray([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", locale="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 259
    invoke-virtual {p0}, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->locale()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", charset="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_0

    .line 260
    invoke-virtual {v0}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", string="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 261
    invoke-virtual {p0}, Lcom/mta/tehreer/sfnt/tables/NameTable$Record;->string()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x7d

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
