.class public final LL0/d;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/n0;
.implements LL0/b;
.implements Lg1/p;


# instance fields
.field public final W:LL0/e;

.field public X:Z

.field public Y:LK4/c;


# direct methods
.method public constructor <init>(LL0/e;LK4/c;)V
    .locals 0

    invoke-direct {p0}, LH0/p;-><init>()V

    iput-object p1, p0, LL0/d;->W:LL0/e;

    iput-object p2, p0, LL0/d;->Y:LK4/c;

    iput-object p0, p1, LL0/e;->I:LL0/b;

    return-void
.end method


# virtual methods
.method public final H0()V
    .locals 0

    invoke-virtual {p0}, LL0/d;->k1()V

    return-void
.end method

.method public final Q0()V
    .locals 0

    invoke-virtual {p0}, LL0/d;->k1()V

    return-void
.end method

.method public final V0()V
    .locals 0

    invoke-virtual {p0}, LL0/d;->k1()V

    return-void
.end method

.method public final a()J
    .locals 2

    const/16 v0, 0x80

    invoke-static {p0, v0}, Lg1/f;->v(Lg1/m;I)Lg1/j0;

    move-result-object v0

    iget-wide v0, v0, Le1/X;->K:J

    invoke-static {v0, v1}, LO3/C;->a(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public final c()V
    .locals 0

    invoke-virtual {p0}, LL0/d;->k1()V

    return-void
.end method

.method public final d1()V
    .locals 0

    return-void
.end method

.method public final e1()V
    .locals 0

    invoke-virtual {p0}, LL0/d;->k1()V

    return-void
.end method

.method public final getLayoutDirection()LD1/m;
    .locals 1

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v0

    iget-object v0, v0, Lg1/I;->g0:LD1/m;

    return-object v0
.end method

.method public final j()LD1/c;
    .locals 1

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v0

    iget-object v0, v0, Lg1/I;->f0:LD1/c;

    return-object v0
.end method

.method public final k1()V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, LL0/d;->X:Z

    iget-object v0, p0, LL0/d;->W:LL0/e;

    const/4 v1, 0x0

    iput-object v1, v0, LL0/e;->J:LC/f;

    invoke-static {p0}, Lg1/f;->m(Lg1/p;)V

    return-void
.end method

.method public final m0(Lg1/K;)V
    .locals 3

    iget-boolean v0, p0, LL0/d;->X:Z

    iget-object v1, p0, LL0/d;->W:LL0/e;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    iput-object v0, v1, LL0/e;->J:LC/f;

    new-instance v0, LL0/c;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2, v1}, LL0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {p0, v0}, Lg1/f;->t(LH0/p;LK4/a;)V

    iget-object v0, v1, LL0/e;->J:LC/f;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, LL0/d;->X:Z

    goto :goto_0

    :cond_0
    const-string p1, "DrawResult not defined, did you forget to call onDraw?"

    invoke-static {p1}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object p1

    throw p1

    :cond_1
    :goto_0
    iget-object v0, v1, LL0/e;->J:LC/f;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v0, v0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, LK4/c;

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
