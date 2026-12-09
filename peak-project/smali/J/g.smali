.class public final LJ/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz/m;


# instance fields
.field public I:J

.field public final J:Ljava/lang/Object;

.field public final K:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Lb1/c;

    invoke-direct {v0}, Lb1/c;-><init>()V

    iput-object v0, p0, LJ/g;->J:Ljava/lang/Object;

    .line 3
    new-instance v0, Lb1/c;

    invoke-direct {v0}, Lb1/c;-><init>()V

    iput-object v0, p0, LJ/g;->K:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lz/m;Lz/d0;J)V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    iput-object p1, p0, LJ/g;->J:Ljava/lang/Object;

    .line 6
    iput-object p2, p0, LJ/g;->K:Ljava/lang/Object;

    .line 7
    iput-wide p3, p0, LJ/g;->I:J

    return-void
.end method


# virtual methods
.method public b()Lz/d0;
    .locals 1

    iget-object v0, p0, LJ/g;->K:Ljava/lang/Object;

    check-cast v0, Lz/d0;

    return-object v0
.end method

.method public c()J
    .locals 4

    iget-object v0, p0, LJ/g;->J:Ljava/lang/Object;

    check-cast v0, Lz/m;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lz/m;->c()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, -0x1

    iget-wide v2, p0, LJ/g;->I:J

    cmp-long v0, v2, v0

    if-eqz v0, :cond_1

    return-wide v2

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No timestamp is available."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public d()Lz/l;
    .locals 1

    iget-object v0, p0, LJ/g;->J:Ljava/lang/Object;

    check-cast v0, Lz/m;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lz/m;->d()Lz/l;

    move-result-object v0

    goto :goto_0

    :cond_0
    sget-object v0, Lz/l;->I:Lz/l;

    :goto_0
    return-object v0
.end method

.method public e(JJ)V
    .locals 2

    const/16 v0, 0x20

    shr-long v0, p3, v0

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    iget-object v1, p0, LJ/g;->J:Ljava/lang/Object;

    check-cast v1, Lb1/c;

    invoke-virtual {v1, p1, p2, v0}, Lb1/c;->a(JF)V

    const-wide v0, 0xffffffffL

    and-long/2addr p3, v0

    long-to-int p3, p3

    invoke-static {p3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p3

    iget-object p4, p0, LJ/g;->K:Ljava/lang/Object;

    check-cast p4, Lb1/c;

    invoke-virtual {p4, p1, p2, p3}, Lb1/c;->a(JF)V

    return-void
.end method

.method public f(J)J
    .locals 2

    invoke-static {p1, p2}, LD1/q;->b(J)F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    invoke-static {p1, p2}, LD1/q;->c(J)F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "maximumVelocity should be a positive value. You specified="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p2}, LD1/q;->g(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :goto_0
    iget-object v0, p0, LJ/g;->J:Ljava/lang/Object;

    check-cast v0, Lb1/c;

    invoke-static {p1, p2}, LD1/q;->b(J)F

    move-result v1

    invoke-virtual {v0, v1}, Lb1/c;->b(F)F

    move-result v0

    iget-object v1, p0, LJ/g;->K:Ljava/lang/Object;

    check-cast v1, Lb1/c;

    invoke-static {p1, p2}, LD1/q;->c(J)F

    move-result p1

    invoke-virtual {v1, p1}, Lb1/c;->b(F)F

    move-result p1

    invoke-static {v0, p1}, LO3/E;->a(FF)J

    move-result-wide p1

    return-wide p1
.end method

.method public g()I
    .locals 1

    iget-object v0, p0, LJ/g;->J:Ljava/lang/Object;

    check-cast v0, Lz/m;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lz/m;->g()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0
.end method

.method public k()Lz/k;
    .locals 1

    iget-object v0, p0, LJ/g;->J:Ljava/lang/Object;

    check-cast v0, Lz/m;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lz/m;->k()Lz/k;

    move-result-object v0

    goto :goto_0

    :cond_0
    sget-object v0, Lz/k;->I:Lz/k;

    :goto_0
    return-object v0
.end method

.method public l()Lz/j;
    .locals 1

    iget-object v0, p0, LJ/g;->J:Ljava/lang/Object;

    check-cast v0, Lz/m;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lz/m;->l()Lz/j;

    move-result-object v0

    goto :goto_0

    :cond_0
    sget-object v0, Lz/j;->I:Lz/j;

    :goto_0
    return-object v0
.end method
