.class public final Lg1/N;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LD1/c;


# instance fields
.field public I:Z

.field public J:J

.field public K:J

.field public final synthetic L:Lg1/Q;


# direct methods
.method public constructor <init>(Lg1/Q;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg1/N;->L:Lg1/Q;

    const-wide v0, 0x7fffffff7fffffffL

    iput-wide v0, p0, Lg1/N;->J:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lg1/N;->K:J

    return-void
.end method


# virtual methods
.method public final L()F
    .locals 1

    iget-object v0, p0, Lg1/N;->L:Lg1/Q;

    invoke-interface {v0}, LD1/c;->L()F

    move-result v0

    return v0
.end method

.method public final c(Le1/n;F)V
    .locals 6

    iget-object v0, p0, Lg1/N;->L:Lg1/Q;

    iget-object v1, v0, Lg1/Q;->U:Lg1/A0;

    if-nez v1, :cond_0

    new-instance v1, Lg1/A0;

    invoke-direct {v1}, Lg1/A0;-><init>()V

    iput-object v1, v0, Lg1/Q;->U:Lg1/A0;

    :cond_0
    iget-object v0, v1, Lg1/A0;->b:Ljava/lang/Object;

    check-cast v0, [Le1/n;

    invoke-static {v0, p1}, Ly4/k;->p([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    const/4 v2, 0x1

    if-gez v0, :cond_2

    iget v0, v1, Lg1/A0;->a:I

    iget-object v3, v1, Lg1/A0;->b:Ljava/lang/Object;

    check-cast v3, [Le1/n;

    array-length v4, v3

    if-ne v0, v4, :cond_1

    mul-int/lit8 v4, v0, 0x2

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    const-string v5, "copyOf(...)"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, [Le1/n;

    iput-object v3, v1, Lg1/A0;->b:Ljava/lang/Object;

    iget-object v3, v1, Lg1/A0;->c:Ljava/lang/Object;

    check-cast v3, [F

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v3

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v3, v1, Lg1/A0;->c:Ljava/lang/Object;

    iget-object v3, v1, Lg1/A0;->d:Ljava/lang/Object;

    check-cast v3, [B

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v3

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v3, v1, Lg1/A0;->d:Ljava/lang/Object;

    :cond_1
    iget-object v3, v1, Lg1/A0;->b:Ljava/lang/Object;

    check-cast v3, [Le1/n;

    aput-object p1, v3, v0

    iget-object p1, v1, Lg1/A0;->d:Ljava/lang/Object;

    check-cast p1, [B

    const/4 v3, 0x3

    aput-byte v3, p1, v0

    iget-object p1, v1, Lg1/A0;->c:Ljava/lang/Object;

    check-cast p1, [F

    aput p2, p1, v0

    iget p1, v1, Lg1/A0;->a:I

    add-int/2addr p1, v2

    iput p1, v1, Lg1/A0;->a:I

    goto :goto_0

    :cond_2
    iget-object p1, v1, Lg1/A0;->c:Ljava/lang/Object;

    check-cast p1, [F

    aget v3, p1, v0

    cmpg-float v3, v3, p2

    if-nez v3, :cond_3

    iget-object p1, v1, Lg1/A0;->d:Ljava/lang/Object;

    check-cast p1, [B

    aget-byte p2, p1, v0

    const/4 v1, 0x2

    if-ne p2, v1, :cond_4

    const/4 p2, 0x0

    aput-byte p2, p1, v0

    goto :goto_0

    :cond_3
    aput p2, p1, v0

    iget-object p1, v1, Lg1/A0;->d:Ljava/lang/Object;

    check-cast p1, [B

    aput-byte v2, p1, v0

    :cond_4
    :goto_0
    return-void
.end method

.method public final j()F
    .locals 1

    iget-object v0, p0, Lg1/N;->L:Lg1/Q;

    invoke-interface {v0}, LD1/c;->j()F

    move-result v0

    return v0
.end method
