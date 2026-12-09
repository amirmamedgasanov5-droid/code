.class public abstract Lr0/x;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/l;
.implements Lg1/p;
.implements Lg1/y;


# instance fields
.field public final W:LW/i;

.field public final X:Z

.field public final Y:F

.field public final Z:Lq/p;

.field public final a0:Ls0/n;

.field public b0:LR0/a;

.field public c0:F

.field public d0:J

.field public e0:Z

.field public final f0:LO/H;


# direct methods
.method public constructor <init>(LW/i;ZFLq/p;Ls0/n;)V
    .locals 0

    invoke-direct {p0}, LH0/p;-><init>()V

    iput-object p1, p0, Lr0/x;->W:LW/i;

    iput-boolean p2, p0, Lr0/x;->X:Z

    iput p3, p0, Lr0/x;->Y:F

    iput-object p4, p0, Lr0/x;->Z:Lq/p;

    iput-object p5, p0, Lr0/x;->a0:Ls0/n;

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lr0/x;->d0:J

    new-instance p1, LO/H;

    invoke-direct {p1}, LO/H;-><init>()V

    iput-object p1, p0, Lr0/x;->f0:LO/H;

    return-void
.end method


# virtual methods
.method public final Z0()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final a0(J)V
    .locals 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lr0/x;->e0:Z

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v0

    iget-object v0, v0, Lg1/I;->f0:LD1/c;

    invoke-static {p1, p2}, LO3/C;->a(J)J

    move-result-wide p1

    iput-wide p1, p0, Lr0/x;->d0:J

    iget p1, p0, Lr0/x;->Y:F

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-boolean p1, p0, Lr0/x;->X:Z

    iget-wide v1, p0, Lr0/x;->d0:J

    invoke-static {v0, p1, v1, v2}, Lr0/q;->a(LD1/c;ZJ)F

    move-result p1

    goto :goto_0

    :cond_0
    invoke-interface {v0, p1}, LD1/c;->o0(F)F

    move-result p1

    :goto_0
    iput p1, p0, Lr0/x;->c0:F

    iget-object p1, p0, Lr0/x;->f0:LO/H;

    iget-object p2, p1, LO/H;->a:[Ljava/lang/Object;

    iget v0, p1, LO/H;->b:I

    const/4 v1, 0x0

    :goto_1
    if-ge v1, v0, :cond_1

    aget-object v2, p2, v1

    check-cast v2, LW/m;

    invoke-virtual {p0, v2}, Lr0/x;->m1(LW/m;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, LO/H;->c()V

    return-void
.end method

.method public final c1()V
    .locals 4

    invoke-virtual {p0}, LH0/p;->Y0()LU4/w;

    move-result-object v0

    new-instance v1, Lr0/w;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lr0/w;-><init>(Lr0/x;LB4/d;)V

    const/4 v3, 0x3

    invoke-static {v0, v2, v2, v1, v3}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    return-void
.end method

.method public abstract k1(LW/k;JF)V
.end method

.method public abstract l1(Lg1/K;)V
.end method

.method public final m0(Lg1/K;)V
    .locals 4

    invoke-virtual {p1}, Lg1/K;->c()V

    iget-object v0, p0, Lr0/x;->b0:LR0/a;

    if-eqz v0, :cond_0

    iget v1, p0, Lr0/x;->c0:F

    iget-object v2, p0, Lr0/x;->Z:Lq/p;

    invoke-virtual {v2}, Lq/p;->p()J

    move-result-wide v2

    invoke-virtual {v0, p1, v1, v2, v3}, LR0/a;->d(Lg1/K;FJ)V

    :cond_0
    invoke-virtual {p0, p1}, Lr0/x;->l1(Lg1/K;)V

    return-void
.end method

.method public final m1(LW/m;)V
    .locals 3

    instance-of v0, p1, LW/k;

    if-eqz v0, :cond_0

    check-cast p1, LW/k;

    iget-wide v0, p0, Lr0/x;->d0:J

    iget v2, p0, Lr0/x;->c0:F

    invoke-virtual {p0, p1, v0, v1, v2}, Lr0/x;->k1(LW/k;JF)V

    goto :goto_0

    :cond_0
    instance-of v0, p1, LW/l;

    if-eqz v0, :cond_1

    check-cast p1, LW/l;

    iget-object p1, p1, LW/l;->a:LW/k;

    invoke-virtual {p0, p1}, Lr0/x;->n1(LW/k;)V

    goto :goto_0

    :cond_1
    instance-of v0, p1, LW/j;

    if-eqz v0, :cond_2

    check-cast p1, LW/j;

    iget-object p1, p1, LW/j;->a:LW/k;

    invoke-virtual {p0, p1}, Lr0/x;->n1(LW/k;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public abstract n1(LW/k;)V
.end method
