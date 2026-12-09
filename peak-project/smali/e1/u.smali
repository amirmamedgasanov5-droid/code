.class public final Le1/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/N;
.implements Le1/q;


# instance fields
.field public final synthetic I:Le1/q;

.field public final J:LD1/m;


# direct methods
.method public constructor <init>(Le1/q;LD1/m;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le1/u;->I:Le1/q;

    iput-object p2, p0, Le1/u;->J:LD1/m;

    return-void
.end method


# virtual methods
.method public final A(F)I
    .locals 1

    iget-object v0, p0, Le1/u;->I:Le1/q;

    invoke-interface {v0, p1}, LD1/c;->A(F)I

    move-result p1

    return p1
.end method

.method public final D0(F)J
    .locals 2

    iget-object v0, p0, Le1/u;->I:Le1/q;

    invoke-interface {v0, p1}, LD1/c;->D0(F)J

    move-result-wide v0

    return-wide v0
.end method

.method public final L()F
    .locals 1

    iget-object v0, p0, Le1/u;->I:Le1/q;

    invoke-interface {v0}, LD1/c;->L()F

    move-result v0

    return v0
.end method

.method public final L0(I)F
    .locals 1

    iget-object v0, p0, Le1/u;->I:Le1/q;

    invoke-interface {v0, p1}, LD1/c;->L0(I)F

    move-result p1

    return p1
.end method

.method public final S0(J)F
    .locals 1

    iget-object v0, p0, Le1/u;->I:Le1/q;

    invoke-interface {v0, p1, p2}, LD1/c;->S0(J)F

    move-result p1

    return p1
.end method

.method public final U0(F)F
    .locals 1

    iget-object v0, p0, Le1/u;->I:Le1/q;

    invoke-interface {v0, p1}, LD1/c;->U0(F)F

    move-result p1

    return p1
.end method

.method public final c0()Z
    .locals 1

    iget-object v0, p0, Le1/u;->I:Le1/q;

    invoke-interface {v0}, Le1/q;->c0()Z

    move-result v0

    return v0
.end method

.method public final f0(J)J
    .locals 1

    iget-object v0, p0, Le1/u;->I:Le1/q;

    invoke-interface {v0, p1, p2}, LD1/c;->f0(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public final getLayoutDirection()LD1/m;
    .locals 1

    iget-object v0, p0, Le1/u;->J:LD1/m;

    return-object v0
.end method

.method public final i0(F)J
    .locals 2

    iget-object v0, p0, Le1/u;->I:Le1/q;

    invoke-interface {v0, p1}, LD1/c;->i0(F)J

    move-result-wide v0

    return-wide v0
.end method

.method public final j()F
    .locals 1

    iget-object v0, p0, Le1/u;->I:Le1/q;

    invoke-interface {v0}, LD1/c;->j()F

    move-result v0

    return v0
.end method

.method public final l0(J)J
    .locals 1

    iget-object v0, p0, Le1/u;->I:Le1/q;

    invoke-interface {v0, p1, p2}, LD1/c;->l0(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public final o0(F)F
    .locals 1

    iget-object v0, p0, Le1/u;->I:Le1/q;

    invoke-interface {v0, p1}, LD1/c;->o0(F)F

    move-result p1

    return p1
.end method

.method public final q0(J)F
    .locals 1

    iget-object v0, p0, Le1/u;->I:Le1/q;

    invoke-interface {v0, p1, p2}, LD1/c;->q0(J)F

    move-result p1

    return p1
.end method

.method public final s0(IILjava/util/Map;LK4/c;LK4/c;)Le1/M;
    .locals 1

    const/4 p5, 0x0

    if-gez p1, :cond_0

    move p1, p5

    :cond_0
    if-gez p2, :cond_1

    move p2, p5

    :cond_1
    const/high16 p5, -0x1000000

    and-int v0, p1, p5

    if-nez v0, :cond_2

    and-int/2addr p5, p2

    if-nez p5, :cond_2

    goto :goto_0

    :cond_2
    new-instance p5, Ljava/lang/StringBuilder;

    const-string v0, "Size("

    invoke-direct {p5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " x "

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ") is out of range. Each dimension must be between 0 and 16777215."

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-static {p5}, Ld1/a;->b(Ljava/lang/String;)V

    :goto_0
    new-instance p5, Le1/t;

    invoke-direct {p5, p1, p2, p3, p4}, Le1/t;-><init>(IILjava/util/Map;LK4/c;)V

    return-object p5
.end method
