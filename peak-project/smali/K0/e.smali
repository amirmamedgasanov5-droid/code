.class public final LK0/e;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/G0;
.implements Lg1/y;


# instance fields
.field public final W:LK4/c;

.field public X:LK0/e;

.field public Y:LK0/e;

.field public Z:J


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, LH0/p;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, LK0/e;->W:LK4/c;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, LK0/e;->Z:J

    return-void
.end method


# virtual methods
.method public final Q()Ljava/lang/Object;
    .locals 1

    sget-object v0, LK0/d;->a:LK0/d;

    return-object v0
.end method

.method public final a0(J)V
    .locals 0

    iput-wide p1, p0, LK0/e;->Z:J

    return-void
.end method

.method public final d1()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, LK0/e;->Y:LK0/e;

    iput-object v0, p0, LK0/e;->X:LK0/e;

    return-void
.end method

.method public final k1(Lh4/c;)Z
    .locals 1

    iget-object v0, p0, LK0/e;->X:LK0/e;

    if-nez v0, :cond_1

    iget-object v0, p0, LK0/e;->Y:LK0/e;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, LK0/e;->k1(Lh4/c;)Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v0, p1}, LK0/e;->k1(Lh4/c;)Z

    move-result p1

    :goto_0
    return p1
.end method

.method public final l1(Lh4/c;)V
    .locals 1

    iget-object v0, p0, LK0/e;->Y:LK0/e;

    if-nez v0, :cond_0

    iget-object v0, p0, LK0/e;->X:LK0/e;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, LK0/e;->l1(Lh4/c;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, LK0/e;->l1(Lh4/c;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final m1(Lh4/c;)V
    .locals 1

    iget-object v0, p0, LK0/e;->Y:LK0/e;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, LK0/e;->m1(Lh4/c;)V

    :cond_0
    iget-object v0, p0, LK0/e;->X:LK0/e;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, LK0/e;->m1(Lh4/c;)V

    :cond_1
    const/4 p1, 0x0

    iput-object p1, p0, LK0/e;->X:LK0/e;

    return-void
.end method

.method public final n1(Lh4/c;)V
    .locals 4

    iget-object v0, p0, LK0/e;->X:LK0/e;

    if-eqz v0, :cond_0

    invoke-static {p1}, LO3/K2;->a(Lh4/c;)J

    move-result-wide v1

    invoke-static {v0, v1, v2}, LO3/J2;->a(LK0/e;J)Z

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    move-object v1, v0

    goto :goto_1

    :cond_0
    iget-object v1, p0, LH0/p;->I:LH0/p;

    iget-boolean v1, v1, LH0/p;->V:Z

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    new-instance v1, Lkotlin/jvm/internal/u;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, LG1/i;

    const/4 v3, 0x2

    invoke-direct {v2, v1, p0, p1, v3}, LG1/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {p0, v2}, Lg1/f;->D(Lg1/G0;LK4/c;)V

    iget-object v1, v1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v1, Lg1/G0;

    :goto_0
    check-cast v1, LK0/e;

    :goto_1
    if-eqz v1, :cond_2

    if-nez v0, :cond_2

    invoke-virtual {v1, p1}, LK0/e;->l1(Lh4/c;)V

    invoke-virtual {v1, p1}, LK0/e;->n1(Lh4/c;)V

    iget-object v0, p0, LK0/e;->Y:LK0/e;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1}, LK0/e;->m1(Lh4/c;)V

    goto :goto_2

    :cond_2
    if-nez v1, :cond_4

    if-eqz v0, :cond_4

    iget-object v2, p0, LK0/e;->Y:LK0/e;

    if-eqz v2, :cond_3

    invoke-virtual {v2, p1}, LK0/e;->l1(Lh4/c;)V

    invoke-virtual {v2, p1}, LK0/e;->n1(Lh4/c;)V

    :cond_3
    invoke-virtual {v0, p1}, LK0/e;->m1(Lh4/c;)V

    goto :goto_2

    :cond_4
    invoke-static {v1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    if-eqz v1, :cond_5

    invoke-virtual {v1, p1}, LK0/e;->l1(Lh4/c;)V

    invoke-virtual {v1, p1}, LK0/e;->n1(Lh4/c;)V

    :cond_5
    if-eqz v0, :cond_8

    invoke-virtual {v0, p1}, LK0/e;->m1(Lh4/c;)V

    goto :goto_2

    :cond_6
    if-eqz v1, :cond_7

    invoke-virtual {v1, p1}, LK0/e;->n1(Lh4/c;)V

    goto :goto_2

    :cond_7
    iget-object v0, p0, LK0/e;->Y:LK0/e;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1}, LK0/e;->n1(Lh4/c;)V

    :cond_8
    :goto_2
    iput-object v1, p0, LK0/e;->X:LK0/e;

    return-void
.end method

.method public final o1(Lh4/c;)V
    .locals 1

    iget-object v0, p0, LK0/e;->Y:LK0/e;

    if-nez v0, :cond_0

    iget-object v0, p0, LK0/e;->X:LK0/e;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, LK0/e;->o1(Lh4/c;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, LK0/e;->o1(Lh4/c;)V

    :cond_1
    :goto_0
    return-void
.end method
