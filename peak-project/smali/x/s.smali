.class public final Lx/s;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final c:Lx/s;

.field public static final d:Lx/s;

.field public static final e:Lx/s;

.field public static final f:Lx/s;

.field public static final g:Lx/s;

.field public static final h:Lx/s;

.field public static final i:Lx/s;


# instance fields
.field public final a:I

.field public final b:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lx/s;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lx/s;-><init>(II)V

    sput-object v0, Lx/s;->c:Lx/s;

    new-instance v0, Lx/s;

    const/4 v1, 0x1

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lx/s;-><init>(II)V

    sput-object v0, Lx/s;->d:Lx/s;

    new-instance v0, Lx/s;

    const/4 v1, 0x3

    const/16 v3, 0xa

    invoke-direct {v0, v1, v3}, Lx/s;-><init>(II)V

    sput-object v0, Lx/s;->e:Lx/s;

    new-instance v0, Lx/s;

    const/4 v1, 0x4

    invoke-direct {v0, v1, v3}, Lx/s;-><init>(II)V

    sput-object v0, Lx/s;->f:Lx/s;

    new-instance v0, Lx/s;

    const/4 v1, 0x5

    invoke-direct {v0, v1, v3}, Lx/s;-><init>(II)V

    sput-object v0, Lx/s;->g:Lx/s;

    new-instance v0, Lx/s;

    const/4 v1, 0x6

    invoke-direct {v0, v1, v3}, Lx/s;-><init>(II)V

    sput-object v0, Lx/s;->h:Lx/s;

    new-instance v0, Lx/s;

    invoke-direct {v0, v1, v2}, Lx/s;-><init>(II)V

    sput-object v0, Lx/s;->i:Lx/s;

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lx/s;->a:I

    iput p2, p0, Lx/s;->b:I

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 3

    invoke-virtual {p0}, Lx/s;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lx/s;->a:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/16 v0, 0xa

    iget v2, p0, Lx/s;->b:I

    if-ne v2, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public final b()Z
    .locals 2

    iget v0, p0, Lx/s;->a:I

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    iget v0, p0, Lx/s;->b:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lx/s;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    check-cast p1, Lx/s;

    iget v1, p1, Lx/s;->a:I

    iget v3, p0, Lx/s;->a:I

    if-ne v3, v1, :cond_1

    iget v1, p0, Lx/s;->b:I

    iget p1, p1, Lx/s;->b:I

    if-ne v1, p1, :cond_1

    goto :goto_0

    :cond_1
    move v0, v2

    :goto_0
    return v0

    :cond_2
    return v2
.end method

.method public final hashCode()I
    .locals 2

    const v0, 0xf4243

    iget v1, p0, Lx/s;->a:I

    xor-int/2addr v1, v0

    mul-int/2addr v1, v0

    iget v0, p0, Lx/s;->b:I

    xor-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DynamicRange@"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "{encoding="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lx/s;->a:I

    packed-switch v1, :pswitch_data_0

    const-string v1, "<Unknown>"

    goto :goto_0

    :pswitch_0
    const-string v1, "DOLBY_VISION"

    goto :goto_0

    :pswitch_1
    const-string v1, "HDR10_PLUS"

    goto :goto_0

    :pswitch_2
    const-string v1, "HDR10"

    goto :goto_0

    :pswitch_3
    const-string v1, "HLG"

    goto :goto_0

    :pswitch_4
    const-string v1, "HDR_UNSPECIFIED"

    goto :goto_0

    :pswitch_5
    const-string v1, "SDR"

    goto :goto_0

    :pswitch_6
    const-string v1, "UNSPECIFIED"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", bitDepth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lx/s;->b:I

    const-string v2, "}"

    invoke-static {v0, v1, v2}, Lq/q;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
