.class public final Lg1/Y;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lg1/I;

.field public final b:LB/d;

.field public c:Z

.field public d:Z

.field public final e:Lo0/p;

.field public final f:Lx0/b;

.field public final g:J

.field public final h:Lx0/b;

.field public i:LD1/a;


# direct methods
.method public constructor <init>(Lg1/I;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg1/Y;->a:Lg1/I;

    new-instance p1, LB/d;

    const/16 v0, 0x10

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, LB/d;-><init>(IB)V

    iput-object p1, p0, Lg1/Y;->b:LB/d;

    new-instance p1, Lo0/p;

    const/16 v0, 0x19

    invoke-direct {p1, v0}, Lo0/p;-><init>(I)V

    iput-object p1, p0, Lg1/Y;->e:Lo0/p;

    new-instance p1, Lx0/b;

    const/16 v0, 0x10

    new-array v1, v0, [Lg1/I;

    invoke-direct {p1, v1}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iput-object p1, p0, Lg1/Y;->f:Lx0/b;

    const-wide/16 v1, 0x1

    iput-wide v1, p0, Lg1/Y;->g:J

    new-instance p1, Lx0/b;

    new-array v0, v0, [Lg1/X;

    invoke-direct {p1, v0}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iput-object p1, p0, Lg1/Y;->h:Lx0/b;

    return-void
.end method

.method public static b(Lg1/I;LD1/a;)Z
    .locals 5

    iget-object v0, p0, Lg1/I;->O:Lg1/I;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v2, p0, Lg1/I;->n0:Lg1/M;

    if-eqz p1, :cond_2

    if-eqz v0, :cond_1

    iget-object v0, v2, Lg1/M;->q:Lg1/W;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-wide v2, p1, LD1/a;->a:J

    invoke-virtual {v0, v2, v3}, Lg1/W;->Z0(J)Z

    move-result p1

    goto :goto_1

    :cond_1
    move p1, v1

    goto :goto_1

    :cond_2
    iget-object p1, v2, Lg1/M;->q:Lg1/W;

    if-eqz p1, :cond_3

    iget-object v2, p1, Lg1/W;->V:LD1/a;

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_1

    if-eqz v0, :cond_1

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-wide v2, v2, LD1/a;->a:J

    invoke-virtual {p1, v2, v3}, Lg1/W;->Z0(J)Z

    move-result p1

    :goto_1
    invoke-virtual {p0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    if-eqz p1, :cond_6

    if-eqz v0, :cond_6

    iget-object v2, v0, Lg1/I;->O:Lg1/I;

    const/4 v3, 0x3

    if-nez v2, :cond_4

    invoke-static {v0, v1, v3}, Lg1/I;->X(Lg1/I;ZI)V

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Lg1/I;->s()Lg1/G;

    move-result-object v2

    sget-object v4, Lg1/G;->I:Lg1/G;

    if-ne v2, v4, :cond_5

    invoke-static {v0, v1, v3}, Lg1/I;->V(Lg1/I;ZI)V

    goto :goto_2

    :cond_5
    invoke-virtual {p0}, Lg1/I;->s()Lg1/G;

    move-result-object p0

    sget-object v2, Lg1/G;->J:Lg1/G;

    if-ne p0, v2, :cond_6

    invoke-virtual {v0, v1}, Lg1/I;->U(Z)V

    :cond_6
    :goto_2
    return p1
.end method

.method public static c(Lg1/I;LD1/a;)Z
    .locals 4

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Lg1/I;->P(LD1/a;)Z

    move-result p1

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lg1/I;->Q(Lg1/I;)Z

    move-result p1

    :goto_0
    invoke-virtual {p0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    if-eqz p1, :cond_2

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lg1/I;->r()Lg1/G;

    move-result-object v1

    sget-object v2, Lg1/G;->I:Lg1/G;

    const/4 v3, 0x0

    if-ne v1, v2, :cond_1

    const/4 p0, 0x3

    invoke-static {v0, v3, p0}, Lg1/I;->X(Lg1/I;ZI)V

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lg1/I;->r()Lg1/G;

    move-result-object p0

    sget-object v1, Lg1/G;->J:Lg1/G;

    if-ne p0, v1, :cond_2

    invoke-virtual {v0, v3}, Lg1/I;->W(Z)V

    :cond_2
    :goto_1
    return p1
.end method

.method public static h(Lg1/I;)Z
    .locals 3

    iget-object v0, p0, Lg1/I;->n0:Lg1/M;

    iget-boolean v0, v0, Lg1/M;->e:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lg1/I;->s()Lg1/G;

    move-result-object v0

    sget-object v1, Lg1/G;->K:Lg1/G;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    iget-object p0, p0, Lg1/I;->n0:Lg1/M;

    iget-object p0, p0, Lg1/M;->q:Lg1/W;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lg1/W;->a0:Lg1/J;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lg1/J;->e()Z

    move-result p0

    if-ne p0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :cond_1
    :goto_0
    return v2
.end method

.method public static i(Lg1/I;)Z
    .locals 2

    invoke-virtual {p0}, Lg1/I;->q()Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_0
    invoke-virtual {p0}, Lg1/I;->r()Lg1/G;

    move-result-object v0

    sget-object v1, Lg1/G;->K:Lg1/G;

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->p:Lg1/a0;

    iget-object v0, v0, Lg1/a0;->g0:Lg1/J;

    invoke-virtual {v0}, Lg1/J;->e()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, v0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->d:Lg1/E;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lg1/E;->I:Lg1/E;

    if-ne v0, v1, :cond_4

    :cond_2
    invoke-virtual {p0}, Lg1/I;->u()Lg1/I;

    move-result-object p0

    if-nez p0, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Lg1/I;->I()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    goto :goto_2

    :cond_4
    :goto_1
    const/4 p0, 0x0

    :goto_2
    return p0
.end method


# virtual methods
.method public final a(Z)V
    .locals 7

    const/4 v0, 0x1

    iget-object v1, p0, Lg1/Y;->e:Lo0/p;

    if-eqz p1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p0, Lg1/Y;->a:Lg1/I;

    iget v2, p1, Lg1/I;->w0:I

    if-lez v2, :cond_0

    iget-object v2, v1, Lo0/p;->J:Ljava/lang/Object;

    check-cast v2, Lx0/b;

    invoke-virtual {v2}, Lx0/b;->h()V

    invoke-virtual {v2, p1}, Lx0/b;->b(Ljava/lang/Object;)V

    iput-boolean v0, p1, Lg1/I;->v0:Z

    :cond_0
    iget-object p1, v1, Lo0/p;->J:Ljava/lang/Object;

    check-cast p1, Lx0/b;

    iget v2, p1, Lx0/b;->K:I

    if-eqz v2, :cond_6

    sget-object v3, Lg1/p0;->J:Lg1/p0;

    iget-object v4, p1, Lx0/b;->I:[Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-static {v4, v3, v5, v2}, Ly4/k;->r([Ljava/lang/Object;Ljava/util/Comparator;II)V

    iget v2, p1, Lx0/b;->K:I

    iget-object v3, v1, Lo0/p;->K:Ljava/lang/Object;

    check-cast v3, [Lg1/I;

    if-eqz v3, :cond_1

    array-length v4, v3

    if-ge v4, v2, :cond_2

    :cond_1
    const/16 v3, 0x10

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v3

    new-array v3, v3, [Lg1/I;

    :cond_2
    const/4 v4, 0x0

    iput-object v4, v1, Lo0/p;->K:Ljava/lang/Object;

    :goto_0
    if-ge v5, v2, :cond_3

    iget-object v6, p1, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v6, v6, v5

    aput-object v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {p1}, Lx0/b;->h()V

    sub-int/2addr v2, v0

    :goto_1
    const/4 p1, -0x1

    if-ge p1, v2, :cond_5

    aget-object p1, v3, v2

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-boolean v0, p1, Lg1/I;->v0:Z

    if-eqz v0, :cond_4

    invoke-static {p1}, Lo0/p;->l(Lg1/I;)V

    :cond_4
    aput-object v4, v3, v2

    add-int/lit8 v2, v2, -0x1

    goto :goto_1

    :cond_5
    iput-object v3, v1, Lo0/p;->K:Ljava/lang/Object;

    :cond_6
    return-void
.end method

.method public final d()V
    .locals 8

    iget-object v0, p0, Lg1/Y;->h:Lx0/b;

    iget v1, v0, Lx0/b;->K:I

    if-eqz v1, :cond_3

    iget-object v2, v0, Lx0/b;->I:[Ljava/lang/Object;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v2, v3

    check-cast v4, Lg1/X;

    iget-object v5, v4, Lg1/X;->a:Lg1/I;

    invoke-virtual {v5}, Lg1/I;->H()Z

    move-result v5

    if-eqz v5, :cond_1

    iget-boolean v5, v4, Lg1/X;->b:Z

    const/4 v6, 0x2

    iget-boolean v7, v4, Lg1/X;->c:Z

    iget-object v4, v4, Lg1/X;->a:Lg1/I;

    if-nez v5, :cond_0

    invoke-static {v4, v7, v6}, Lg1/I;->X(Lg1/I;ZI)V

    goto :goto_1

    :cond_0
    invoke-static {v4, v7, v6}, Lg1/I;->V(Lg1/I;ZI)V

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Lx0/b;->h()V

    :cond_3
    return-void
.end method

.method public final e(Lg1/I;)V
    .locals 5

    invoke-virtual {p1}, Lg1/I;->y()Lx0/b;

    move-result-object p1

    iget-object v0, p1, Lx0/b;->I:[Ljava/lang/Object;

    iget p1, p1, Lx0/b;->K:I

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_2

    aget-object v2, v0, v1

    check-cast v2, Lg1/I;

    invoke-virtual {v2}, Lg1/I;->J()Ljava/lang/Boolean;

    move-result-object v3

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-boolean v3, v2, Lg1/I;->x0:Z

    if-nez v3, :cond_1

    iget-object v3, p0, Lg1/Y;->b:LB/d;

    invoke-virtual {v3, v2}, LB/d;->d(Lg1/I;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Lg1/I;->K()V

    :cond_0
    invoke-virtual {p0, v2}, Lg1/Y;->e(Lg1/I;)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final f(Lg1/I;Z)V
    .locals 1

    iget-boolean v0, p0, Lg1/Y;->c:Z

    if-nez v0, :cond_0

    const-string v0, "forceMeasureTheSubtree should be executed during the measureAndLayout pass"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    if-eqz p2, :cond_1

    iget-object v0, p1, Lg1/I;->n0:Lg1/M;

    iget-boolean v0, v0, Lg1/M;->e:Z

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lg1/I;->q()Z

    move-result v0

    :goto_0
    if-eqz v0, :cond_2

    const-string v0, "node not yet measured"

    invoke-static {v0}, Ld1/a;->a(Ljava/lang/String;)V

    :cond_2
    invoke-virtual {p0, p1, p2}, Lg1/Y;->g(Lg1/I;Z)V

    return-void
.end method

.method public final g(Lg1/I;Z)V
    .locals 8

    invoke-virtual {p1}, Lg1/I;->y()Lx0/b;

    move-result-object v0

    iget-object v1, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v0, v0, Lx0/b;->K:I

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_8

    aget-object v4, v1, v3

    check-cast v4, Lg1/I;

    sget-object v5, Lg1/G;->I:Lg1/G;

    const/4 v6, 0x1

    if-nez p2, :cond_0

    invoke-virtual {v4}, Lg1/I;->r()Lg1/G;

    move-result-object v7

    if-eq v7, v5, :cond_1

    iget-object v7, v4, Lg1/I;->n0:Lg1/M;

    iget-object v7, v7, Lg1/M;->p:Lg1/a0;

    iget-object v7, v7, Lg1/a0;->g0:Lg1/J;

    invoke-virtual {v7}, Lg1/J;->e()Z

    move-result v7

    if-eqz v7, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p2, :cond_7

    invoke-virtual {v4}, Lg1/I;->s()Lg1/G;

    move-result-object v7

    if-eq v7, v5, :cond_1

    iget-object v5, v4, Lg1/I;->n0:Lg1/M;

    iget-object v5, v5, Lg1/M;->q:Lg1/W;

    if-eqz v5, :cond_7

    iget-object v5, v5, Lg1/W;->a0:Lg1/J;

    if-eqz v5, :cond_7

    invoke-virtual {v5}, Lg1/J;->e()Z

    move-result v5

    if-ne v5, v6, :cond_7

    :cond_1
    :goto_1
    invoke-static {v4}, Lg1/f;->s(Lg1/I;)Z

    move-result v5

    iget-object v7, v4, Lg1/I;->n0:Lg1/M;

    if-eqz v5, :cond_3

    if-nez p2, :cond_3

    iget-boolean v5, v7, Lg1/M;->e:Z

    if-eqz v5, :cond_2

    iget-object v5, p0, Lg1/Y;->b:LB/d;

    invoke-virtual {v5, v4}, LB/d;->d(Lg1/I;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {p0, v4, v6, v2}, Lg1/Y;->m(Lg1/I;ZZ)Z

    goto :goto_2

    :cond_2
    invoke-virtual {p0, v4, v6}, Lg1/Y;->f(Lg1/I;Z)V

    :cond_3
    :goto_2
    if-eqz p2, :cond_4

    iget-boolean v5, v7, Lg1/M;->e:Z

    goto :goto_3

    :cond_4
    invoke-virtual {v4}, Lg1/I;->q()Z

    move-result v5

    :goto_3
    if-eqz v5, :cond_5

    invoke-virtual {p0, v4, p2, v2}, Lg1/Y;->m(Lg1/I;ZZ)Z

    :cond_5
    if-eqz p2, :cond_6

    iget-boolean v5, v7, Lg1/M;->e:Z

    goto :goto_4

    :cond_6
    invoke-virtual {v4}, Lg1/I;->q()Z

    move-result v5

    :goto_4
    if-nez v5, :cond_7

    invoke-virtual {p0, v4, p2}, Lg1/Y;->g(Lg1/I;Z)V

    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_8
    if-eqz p2, :cond_9

    iget-object v0, p1, Lg1/I;->n0:Lg1/M;

    iget-boolean v0, v0, Lg1/M;->e:Z

    goto :goto_5

    :cond_9
    invoke-virtual {p1}, Lg1/I;->q()Z

    move-result v0

    :goto_5
    if-eqz v0, :cond_a

    invoke-virtual {p0, p1, p2, v2}, Lg1/Y;->m(Lg1/I;ZZ)Z

    :cond_a
    return-void
.end method

.method public final j(Lh1/t;)Z
    .locals 16

    move-object/from16 v1, p0

    const/4 v0, 0x1

    iget-object v2, v1, Lg1/Y;->b:LB/d;

    iget-object v3, v1, Lg1/Y;->a:Lg1/I;

    invoke-virtual {v3}, Lg1/I;->H()Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "performMeasureAndLayout called with unattached root"

    invoke-static {v4}, Ld1/a;->a(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v3}, Lg1/I;->I()Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "performMeasureAndLayout called with unplaced root"

    invoke-static {v4}, Ld1/a;->a(Ljava/lang/String;)V

    :cond_1
    iget-boolean v4, v1, Lg1/Y;->c:Z

    if-eqz v4, :cond_2

    const-string v4, "performMeasureAndLayout called during measure layout"

    invoke-static {v4}, Ld1/a;->a(Ljava/lang/String;)V

    :cond_2
    iget-object v4, v1, Lg1/Y;->i:LD1/a;

    const/4 v5, 0x0

    if-eqz v4, :cond_d

    iput-boolean v0, v1, Lg1/Y;->c:Z

    iput-boolean v0, v1, Lg1/Y;->d:Z

    :try_start_0
    invoke-virtual {v2}, LB/d;->v()Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v6, v2, LB/d;->J:Ljava/lang/Object;

    check-cast v6, LC/f;

    if-eqz v4, :cond_b

    move v4, v5

    :cond_3
    :goto_0
    iget-object v7, v2, LB/d;->L:Ljava/lang/Object;

    check-cast v7, LC/f;

    iget-object v8, v2, LB/d;->K:Ljava/lang/Object;

    check-cast v8, LC/f;

    :try_start_1
    iget-object v9, v6, LC/f;->J:Ljava/lang/Object;

    check-cast v9, Lg1/C0;

    invoke-virtual {v9}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_5

    iget-object v7, v6, LC/f;->J:Ljava/lang/Object;

    check-cast v7, Lg1/C0;

    invoke-virtual {v7}, Ljava/util/TreeSet;->first()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lg1/I;

    invoke-virtual {v6, v7}, LC/f;->s(Lg1/I;)Z

    iget-object v8, v7, Lg1/I;->O:Lg1/I;

    if-eqz v8, :cond_4

    move v8, v0

    goto :goto_1

    :cond_4
    move v8, v5

    :goto_1
    move v9, v5

    goto :goto_3

    :cond_5
    iget-object v9, v8, LC/f;->J:Ljava/lang/Object;

    check-cast v9, Lg1/C0;

    invoke-virtual {v9}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_7

    iget-object v7, v8, LC/f;->J:Ljava/lang/Object;

    check-cast v7, Lg1/C0;

    invoke-virtual {v7}, Ljava/util/TreeSet;->first()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lg1/I;

    invoke-virtual {v8, v7}, LC/f;->s(Lg1/I;)Z

    iget-object v8, v7, Lg1/I;->O:Lg1/I;

    if-eqz v8, :cond_6

    move v8, v0

    goto :goto_2

    :cond_6
    move v8, v5

    :goto_2
    move v9, v0

    goto :goto_3

    :cond_7
    iget-object v8, v7, LC/f;->J:Ljava/lang/Object;

    check-cast v8, Lg1/C0;

    invoke-virtual {v8}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_a

    iget-object v8, v7, LC/f;->J:Ljava/lang/Object;

    check-cast v8, Lg1/C0;

    invoke-virtual {v8}, Ljava/util/TreeSet;->first()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lg1/I;

    invoke-virtual {v7, v8}, LC/f;->s(Lg1/I;)Z

    move v9, v0

    move-object v7, v8

    move v8, v5

    :goto_3
    invoke-virtual {v1, v7, v8, v9}, Lg1/Y;->m(Lg1/I;ZZ)Z

    move-result v8

    if-nez v9, :cond_9

    iget-object v9, v7, Lg1/I;->n0:Lg1/M;

    iget-boolean v9, v9, Lg1/M;->f:Z

    if-eqz v9, :cond_8

    sget-object v9, Lg1/w;->J:Lg1/w;

    invoke-virtual {v2, v7, v9}, LB/d;->c(Lg1/I;Lg1/w;)V

    goto :goto_4

    :catchall_0
    move-exception v0

    goto :goto_6

    :cond_8
    :goto_4
    invoke-virtual {v7}, Lg1/I;->p()Z

    move-result v9

    if-eqz v9, :cond_9

    sget-object v9, Lg1/w;->L:Lg1/w;

    invoke-virtual {v2, v7, v9}, LB/d;->c(Lg1/I;Lg1/w;)V

    :cond_9
    if-ne v7, v3, :cond_3

    if-eqz v8, :cond_3

    move v4, v0

    goto/16 :goto_0

    :cond_a
    if-eqz p1, :cond_c

    invoke-virtual/range {p1 .. p1}, Lh1/t;->invoke()Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_5

    :cond_b
    move v4, v5

    :cond_c
    :goto_5
    iput-boolean v5, v1, Lg1/Y;->c:Z

    iput-boolean v5, v1, Lg1/Y;->d:Z

    goto :goto_7

    :goto_6
    :try_start_2
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    move-object v2, v0

    iput-boolean v5, v1, Lg1/Y;->c:Z

    iput-boolean v5, v1, Lg1/Y;->d:Z

    throw v2

    :cond_d
    move v4, v5

    :goto_7
    iget-object v2, v1, Lg1/Y;->f:Lx0/b;

    iget-object v3, v2, Lx0/b;->I:[Ljava/lang/Object;

    iget v6, v2, Lx0/b;->K:I

    move v7, v5

    :goto_8
    if-ge v7, v6, :cond_19

    aget-object v8, v3, v7

    check-cast v8, Lg1/I;

    iget-object v8, v8, Lg1/I;->m0:Lg1/f0;

    iget-object v9, v8, Lg1/f0;->c:Lg1/u;

    const/16 v10, 0x80

    invoke-static {v10}, Lg1/k0;->g(I)Z

    move-result v11

    if-eqz v11, :cond_e

    iget-object v12, v9, Lg1/u;->x0:Lg1/D0;

    goto :goto_9

    :cond_e
    iget-object v12, v9, Lg1/u;->x0:Lg1/D0;

    iget-object v12, v12, LH0/p;->M:LH0/p;

    if-nez v12, :cond_f

    goto/16 :goto_10

    :cond_f
    :goto_9
    sget-object v13, Lg1/j0;->s0:LO0/M;

    invoke-virtual {v9, v11}, Lg1/j0;->v1(Z)LH0/p;

    move-result-object v9

    :goto_a
    if-eqz v9, :cond_18

    iget v11, v9, LH0/p;->L:I

    and-int/2addr v11, v10

    if-eqz v11, :cond_18

    iget v11, v9, LH0/p;->K:I

    and-int/2addr v11, v10

    if-eqz v11, :cond_17

    move-object v13, v9

    const/4 v14, 0x0

    :goto_b
    if-eqz v13, :cond_17

    instance-of v15, v13, Lg1/y;

    if-eqz v15, :cond_10

    check-cast v13, Lg1/y;

    iget-object v15, v8, Lg1/f0;->c:Lg1/u;

    invoke-interface {v13, v15}, Lg1/y;->M0(Le1/v;)V

    goto :goto_f

    :cond_10
    iget v15, v13, LH0/p;->K:I

    and-int/2addr v15, v10

    if-eqz v15, :cond_16

    instance-of v15, v13, Lg1/n;

    if-eqz v15, :cond_16

    move-object v15, v13

    check-cast v15, Lg1/n;

    iget-object v15, v15, Lg1/n;->X:LH0/p;

    :goto_c
    if-eqz v15, :cond_15

    iget v11, v15, LH0/p;->K:I

    and-int/2addr v11, v10

    if-eqz v11, :cond_14

    add-int/2addr v5, v0

    if-ne v5, v0, :cond_11

    move-object v13, v15

    goto :goto_d

    :cond_11
    if-nez v14, :cond_12

    new-instance v14, Lx0/b;

    const/16 v11, 0x10

    new-array v11, v11, [LH0/p;

    invoke-direct {v14, v11}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_12
    if-eqz v13, :cond_13

    invoke-virtual {v14, v13}, Lx0/b;->b(Ljava/lang/Object;)V

    const/4 v13, 0x0

    :cond_13
    invoke-virtual {v14, v15}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_14
    :goto_d
    iget-object v15, v15, LH0/p;->N:LH0/p;

    goto :goto_c

    :cond_15
    if-ne v5, v0, :cond_16

    :goto_e
    const/4 v5, 0x0

    goto :goto_b

    :cond_16
    :goto_f
    invoke-static {v14}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v13

    goto :goto_e

    :cond_17
    if-eq v9, v12, :cond_18

    iget-object v9, v9, LH0/p;->N:LH0/p;

    const/4 v5, 0x0

    goto :goto_a

    :cond_18
    :goto_10
    add-int/2addr v7, v0

    const/4 v5, 0x0

    goto/16 :goto_8

    :cond_19
    invoke-virtual {v2}, Lx0/b;->h()V

    return v4
.end method

.method public final k(Lg1/I;J)V
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-wide/from16 v2, p2

    const/4 v4, 0x1

    iget-boolean v5, v0, Lg1/I;->x0:Z

    if-eqz v5, :cond_0

    return-void

    :cond_0
    iget-object v5, v1, Lg1/Y;->a:Lg1/I;

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const-string v6, "measureAndLayout called on root"

    invoke-static {v6}, Ld1/a;->a(Ljava/lang/String;)V

    :cond_1
    invoke-virtual {v5}, Lg1/I;->H()Z

    move-result v6

    if-nez v6, :cond_2

    const-string v6, "performMeasureAndLayout called with unattached root"

    invoke-static {v6}, Ld1/a;->a(Ljava/lang/String;)V

    :cond_2
    invoke-virtual {v5}, Lg1/I;->I()Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "performMeasureAndLayout called with unplaced root"

    invoke-static {v5}, Ld1/a;->a(Ljava/lang/String;)V

    :cond_3
    iget-boolean v5, v1, Lg1/Y;->c:Z

    if-eqz v5, :cond_4

    const-string v5, "performMeasureAndLayout called during measure layout"

    invoke-static {v5}, Ld1/a;->a(Ljava/lang/String;)V

    :cond_4
    iget-object v5, v1, Lg1/Y;->i:LD1/a;

    const/4 v6, 0x0

    if-eqz v5, :cond_8

    iput-boolean v4, v1, Lg1/Y;->c:Z

    iput-boolean v6, v1, Lg1/Y;->d:Z

    :try_start_0
    iget-object v5, v1, Lg1/Y;->b:LB/d;

    iget-object v7, v5, LB/d;->J:Ljava/lang/Object;

    check-cast v7, LC/f;

    invoke-virtual {v7, v0}, LC/f;->s(Lg1/I;)Z

    iget-object v7, v5, LB/d;->K:Ljava/lang/Object;

    check-cast v7, LC/f;

    invoke-virtual {v7, v0}, LC/f;->s(Lg1/I;)Z

    iget-object v5, v5, LB/d;->L:Ljava/lang/Object;

    check-cast v5, LC/f;

    invoke-virtual {v5, v0}, LC/f;->s(Lg1/I;)Z

    new-instance v5, LD1/a;

    invoke-direct {v5, v2, v3}, LD1/a;-><init>(J)V

    invoke-static {v0, v5}, Lg1/Y;->b(Lg1/I;LD1/a;)Z

    move-result v5

    if-nez v5, :cond_5

    iget-object v5, v0, Lg1/I;->n0:Lg1/M;

    iget-boolean v5, v5, Lg1/M;->f:Z

    if-eqz v5, :cond_6

    :cond_5
    invoke-virtual/range {p1 .. p1}, Lg1/I;->J()Ljava/lang/Boolean;

    move-result-object v5

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v5, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-virtual/range {p1 .. p1}, Lg1/I;->K()V

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_6
    :goto_0
    invoke-virtual/range {p0 .. p1}, Lg1/Y;->e(Lg1/I;)V

    new-instance v5, LD1/a;

    invoke-direct {v5, v2, v3}, LD1/a;-><init>(J)V

    invoke-static {v0, v5}, Lg1/Y;->c(Lg1/I;LD1/a;)Z

    invoke-virtual/range {p1 .. p1}, Lg1/I;->p()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual/range {p1 .. p1}, Lg1/I;->I()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual/range {p1 .. p1}, Lg1/I;->T()V

    iget-object v2, v1, Lg1/Y;->e:Lo0/p;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v3, v0, Lg1/I;->w0:I

    if-lez v3, :cond_7

    iget-object v2, v2, Lo0/p;->J:Ljava/lang/Object;

    check-cast v2, Lx0/b;

    invoke-virtual {v2, v0}, Lx0/b;->b(Ljava/lang/Object;)V

    iput-boolean v4, v0, Lg1/I;->v0:Z

    :cond_7
    invoke-virtual/range {p0 .. p0}, Lg1/Y;->d()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iput-boolean v6, v1, Lg1/Y;->c:Z

    iput-boolean v6, v1, Lg1/Y;->d:Z

    goto :goto_2

    :goto_1
    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v0

    move-object v2, v0

    iput-boolean v6, v1, Lg1/Y;->c:Z

    iput-boolean v6, v1, Lg1/Y;->d:Z

    throw v2

    :cond_8
    :goto_2
    iget-object v0, v1, Lg1/Y;->f:Lx0/b;

    iget-object v2, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v3, v0, Lx0/b;->K:I

    move v5, v6

    :goto_3
    if-ge v5, v3, :cond_14

    aget-object v7, v2, v5

    check-cast v7, Lg1/I;

    iget-object v7, v7, Lg1/I;->m0:Lg1/f0;

    iget-object v8, v7, Lg1/f0;->c:Lg1/u;

    const/16 v9, 0x80

    invoke-static {v9}, Lg1/k0;->g(I)Z

    move-result v10

    if-eqz v10, :cond_9

    iget-object v11, v8, Lg1/u;->x0:Lg1/D0;

    goto :goto_4

    :cond_9
    iget-object v11, v8, Lg1/u;->x0:Lg1/D0;

    iget-object v11, v11, LH0/p;->M:LH0/p;

    if-nez v11, :cond_a

    goto/16 :goto_b

    :cond_a
    :goto_4
    sget-object v12, Lg1/j0;->s0:LO0/M;

    invoke-virtual {v8, v10}, Lg1/j0;->v1(Z)LH0/p;

    move-result-object v8

    :goto_5
    if-eqz v8, :cond_13

    iget v10, v8, LH0/p;->L:I

    and-int/2addr v10, v9

    if-eqz v10, :cond_13

    iget v10, v8, LH0/p;->K:I

    and-int/2addr v10, v9

    if-eqz v10, :cond_12

    const/4 v10, 0x0

    move-object v12, v8

    move-object v13, v10

    :goto_6
    if-eqz v12, :cond_12

    instance-of v14, v12, Lg1/y;

    if-eqz v14, :cond_b

    check-cast v12, Lg1/y;

    iget-object v14, v7, Lg1/f0;->c:Lg1/u;

    invoke-interface {v12, v14}, Lg1/y;->M0(Le1/v;)V

    goto :goto_a

    :cond_b
    iget v14, v12, LH0/p;->K:I

    and-int/2addr v14, v9

    if-eqz v14, :cond_11

    instance-of v14, v12, Lg1/n;

    if-eqz v14, :cond_11

    move-object v14, v12

    check-cast v14, Lg1/n;

    iget-object v14, v14, Lg1/n;->X:LH0/p;

    move v15, v6

    :goto_7
    if-eqz v14, :cond_10

    iget v6, v14, LH0/p;->K:I

    and-int/2addr v6, v9

    if-eqz v6, :cond_f

    add-int/2addr v15, v4

    if-ne v15, v4, :cond_c

    move-object v12, v14

    goto :goto_8

    :cond_c
    if-nez v13, :cond_d

    new-instance v13, Lx0/b;

    const/16 v6, 0x10

    new-array v6, v6, [LH0/p;

    invoke-direct {v13, v6}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_d
    if-eqz v12, :cond_e

    invoke-virtual {v13, v12}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v12, v10

    :cond_e
    invoke-virtual {v13, v14}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_f
    :goto_8
    iget-object v14, v14, LH0/p;->N:LH0/p;

    const/4 v6, 0x0

    goto :goto_7

    :cond_10
    if-ne v15, v4, :cond_11

    :goto_9
    const/4 v6, 0x0

    goto :goto_6

    :cond_11
    :goto_a
    invoke-static {v13}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v12

    goto :goto_9

    :cond_12
    if-eq v8, v11, :cond_13

    iget-object v8, v8, LH0/p;->N:LH0/p;

    const/4 v6, 0x0

    goto :goto_5

    :cond_13
    :goto_b
    add-int/2addr v5, v4

    const/4 v6, 0x0

    goto/16 :goto_3

    :cond_14
    invoke-virtual {v0}, Lx0/b;->h()V

    return-void
.end method

.method public final l()V
    .locals 5

    iget-object v0, p0, Lg1/Y;->b:LB/d;

    invoke-virtual {v0}, LB/d;->v()Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lg1/Y;->a:Lg1/I;

    invoke-virtual {v1}, Lg1/I;->H()Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "performMeasureAndLayout called with unattached root"

    invoke-static {v2}, Ld1/a;->a(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v1}, Lg1/I;->I()Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "performMeasureAndLayout called with unplaced root"

    invoke-static {v2}, Ld1/a;->a(Ljava/lang/String;)V

    :cond_1
    iget-boolean v2, p0, Lg1/Y;->c:Z

    if-eqz v2, :cond_2

    const-string v2, "performMeasureAndLayout called during measure layout"

    invoke-static {v2}, Ld1/a;->a(Ljava/lang/String;)V

    :cond_2
    iget-object v2, p0, Lg1/Y;->i:LD1/a;

    if-eqz v2, :cond_5

    const/4 v2, 0x1

    iput-boolean v2, p0, Lg1/Y;->c:Z

    const/4 v3, 0x0

    iput-boolean v3, p0, Lg1/Y;->d:Z

    :try_start_0
    iget-object v4, v0, LB/d;->L:Ljava/lang/Object;

    check-cast v4, LC/f;

    iget-object v4, v4, LC/f;->J:Ljava/lang/Object;

    check-cast v4, Lg1/C0;

    invoke-virtual {v4}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    iget-object v0, v0, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LC/f;

    iget-object v0, v0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, Lg1/C0;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, v1, Lg1/I;->O:Lg1/I;

    if-eqz v0, :cond_3

    invoke-virtual {p0, v1, v2}, Lg1/Y;->o(Lg1/I;Z)V

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_3
    invoke-virtual {p0, v1}, Lg1/Y;->n(Lg1/I;)V

    :cond_4
    :goto_0
    invoke-virtual {p0, v1, v3}, Lg1/Y;->o(Lg1/I;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iput-boolean v3, p0, Lg1/Y;->c:Z

    iput-boolean v3, p0, Lg1/Y;->d:Z

    goto :goto_2

    :goto_1
    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v0

    iput-boolean v3, p0, Lg1/Y;->c:Z

    iput-boolean v3, p0, Lg1/Y;->d:Z

    throw v0

    :cond_5
    :goto_2
    return-void
.end method

.method public final m(Lg1/I;ZZ)Z
    .locals 5

    iget-boolean v0, p1, Lg1/I;->x0:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p1}, Lg1/I;->I()Z

    move-result v0

    const/4 v2, 0x1

    iget-object v3, p1, Lg1/I;->n0:Lg1/M;

    if-nez v0, :cond_1

    iget-object v0, v3, Lg1/M;->p:Lg1/a0;

    iget-boolean v0, v0, Lg1/a0;->c0:Z

    if-nez v0, :cond_1

    invoke-static {p1}, Lg1/Y;->i(Lg1/I;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lg1/I;->J()Ljava/lang/Boolean;

    move-result-object v0

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p1}, Lg1/Y;->h(Lg1/I;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, v3, Lg1/M;->p:Lg1/a0;

    iget-object v0, v0, Lg1/a0;->g0:Lg1/J;

    invoke-virtual {v0}, Lg1/J;->e()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, v3, Lg1/M;->q:Lg1/W;

    if-eqz v0, :cond_f

    iget-object v0, v0, Lg1/W;->a0:Lg1/J;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lg1/J;->e()Z

    move-result v0

    if-ne v0, v2, :cond_f

    :cond_1
    iget-object v0, p0, Lg1/Y;->a:Lg1/I;

    if-ne p1, v0, :cond_2

    iget-object v4, p0, Lg1/Y;->i:LD1/a;

    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    :goto_0
    if-eqz p2, :cond_5

    iget-boolean p2, v3, Lg1/M;->e:Z

    if-eqz p2, :cond_3

    invoke-static {p1, v4}, Lg1/Y;->b(Lg1/I;LD1/a;)Z

    move-result v1

    :cond_3
    if-eqz p3, :cond_e

    if-nez v1, :cond_4

    iget-boolean p2, v3, Lg1/M;->f:Z

    if-eqz p2, :cond_e

    :cond_4
    invoke-virtual {p1}, Lg1/I;->J()Ljava/lang/Boolean;

    move-result-object p2

    sget-object p3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p2, p3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_e

    invoke-virtual {p1}, Lg1/I;->K()V

    goto/16 :goto_3

    :cond_5
    invoke-virtual {p1}, Lg1/I;->q()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-static {p1, v4}, Lg1/Y;->c(Lg1/I;LD1/a;)Z

    move-result p2

    goto :goto_1

    :cond_6
    move p2, v1

    :goto_1
    if-eqz p3, :cond_d

    invoke-virtual {p1}, Lg1/I;->p()Z

    move-result p3

    if-eqz p3, :cond_d

    if-eq p1, v0, :cond_7

    invoke-virtual {p1}, Lg1/I;->u()Lg1/I;

    move-result-object p3

    if-eqz p3, :cond_d

    invoke-virtual {p3}, Lg1/I;->I()Z

    move-result p3

    if-ne p3, v2, :cond_d

    iget-object p3, v3, Lg1/M;->p:Lg1/a0;

    iget-boolean p3, p3, Lg1/a0;->c0:Z

    if-eqz p3, :cond_d

    :cond_7
    if-ne p1, v0, :cond_b

    iget-object p3, p1, Lg1/I;->j0:Lg1/G;

    sget-object v0, Lg1/G;->K:Lg1/G;

    if-ne p3, v0, :cond_8

    invoke-virtual {p1}, Lg1/I;->e()V

    :cond_8
    invoke-virtual {p1}, Lg1/I;->u()Lg1/I;

    move-result-object p3

    if-eqz p3, :cond_9

    iget-object p3, p3, Lg1/I;->m0:Lg1/f0;

    iget-object p3, p3, Lg1/f0;->c:Lg1/u;

    if-eqz p3, :cond_9

    iget-object p3, p3, Lg1/Q;->T:Le1/I;

    if-nez p3, :cond_a

    :cond_9
    invoke-static {p1}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object p3

    check-cast p3, Lh1/v;

    invoke-virtual {p3}, Lh1/v;->getPlacementScope()Le1/W;

    move-result-object p3

    :cond_a
    iget-object v0, v3, Lg1/M;->p:Lg1/a0;

    invoke-static {p3, v0, v1, v1}, Le1/W;->G(Le1/W;Le1/X;II)V

    goto :goto_2

    :cond_b
    invoke-virtual {p1}, Lg1/I;->T()V

    :goto_2
    iget-object p3, p0, Lg1/Y;->e:Lo0/p;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, p1, Lg1/I;->w0:I

    if-lez v0, :cond_c

    iget-object p3, p3, Lo0/p;->J:Ljava/lang/Object;

    check-cast p3, Lx0/b;

    invoke-virtual {p3, p1}, Lx0/b;->b(Ljava/lang/Object;)V

    iput-boolean v2, p1, Lg1/I;->v0:Z

    :cond_c
    invoke-static {p1}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object p3

    check-cast p3, Lh1/v;

    invoke-virtual {p3}, Lh1/v;->getRectManager()Lp1/a;

    move-result-object p3

    invoke-virtual {p3, p1}, Lp1/a;->e(Lg1/I;)V

    :cond_d
    move v1, p2

    :cond_e
    :goto_3
    invoke-virtual {p0}, Lg1/Y;->d()V

    :cond_f
    return v1
.end method

.method public final n(Lg1/I;)V
    .locals 5

    invoke-virtual {p1}, Lg1/I;->y()Lx0/b;

    move-result-object p1

    iget-object v0, p1, Lx0/b;->I:[Ljava/lang/Object;

    iget p1, p1, Lx0/b;->K:I

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_3

    aget-object v2, v0, v1

    check-cast v2, Lg1/I;

    invoke-virtual {v2}, Lg1/I;->r()Lg1/G;

    move-result-object v3

    sget-object v4, Lg1/G;->I:Lg1/G;

    if-eq v3, v4, :cond_0

    iget-object v3, v2, Lg1/I;->n0:Lg1/M;

    iget-object v3, v3, Lg1/M;->p:Lg1/a0;

    iget-object v3, v3, Lg1/a0;->g0:Lg1/J;

    invoke-virtual {v3}, Lg1/J;->e()Z

    move-result v3

    if-eqz v3, :cond_2

    :cond_0
    invoke-static {v2}, Lg1/f;->s(Lg1/I;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    invoke-virtual {p0, v2, v3}, Lg1/Y;->o(Lg1/I;Z)V

    goto :goto_1

    :cond_1
    invoke-virtual {p0, v2}, Lg1/Y;->n(Lg1/I;)V

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public final o(Lg1/I;Z)V
    .locals 1

    iget-boolean v0, p1, Lg1/I;->x0:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lg1/Y;->a:Lg1/I;

    if-ne p1, v0, :cond_1

    iget-object v0, p0, Lg1/Y;->i:LD1/a;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz p2, :cond_2

    invoke-static {p1, v0}, Lg1/Y;->b(Lg1/I;LD1/a;)Z

    goto :goto_1

    :cond_2
    invoke-static {p1, v0}, Lg1/Y;->c(Lg1/I;LD1/a;)Z

    :goto_1
    return-void
.end method

.method public final p(Lg1/I;Z)Z
    .locals 4

    iget-object v0, p1, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->d:Lg1/E;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    const/4 v2, 0x1

    if-eq v0, v2, :cond_6

    const/4 v3, 0x2

    if-eq v0, v3, :cond_5

    const/4 v3, 0x3

    if-eq v0, v3, :cond_5

    const/4 v3, 0x4

    if-ne v0, v3, :cond_4

    invoke-virtual {p1}, Lg1/I;->q()Z

    move-result v0

    if-eqz v0, :cond_0

    if-nez p2, :cond_0

    goto :goto_1

    :cond_0
    iget-object p2, p1, Lg1/I;->n0:Lg1/M;

    iget-object p2, p2, Lg1/M;->p:Lg1/a0;

    iput-boolean v2, p2, Lg1/a0;->d0:Z

    iget-boolean p2, p1, Lg1/I;->x0:Z

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lg1/I;->I()Z

    move-result p2

    if-nez p2, :cond_2

    invoke-static {p1}, Lg1/Y;->i(Lg1/I;)Z

    move-result p2

    if-eqz p2, :cond_6

    :cond_2
    invoke-virtual {p1}, Lg1/I;->u()Lg1/I;

    move-result-object p2

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Lg1/I;->q()Z

    move-result p2

    if-ne p2, v2, :cond_3

    goto :goto_0

    :cond_3
    sget-object p2, Lg1/w;->K:Lg1/w;

    iget-object v0, p0, Lg1/Y;->b:LB/d;

    invoke-virtual {v0, p1, p2}, LB/d;->c(Lg1/I;Lg1/w;)V

    :goto_0
    iget-boolean p1, p0, Lg1/Y;->d:Z

    if-nez p1, :cond_6

    move v1, v2

    goto :goto_1

    :cond_4
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_5
    new-instance v0, Lg1/X;

    invoke-direct {v0, p1, v1, p2}, Lg1/X;-><init>(Lg1/I;ZZ)V

    iget-object p1, p0, Lg1/Y;->h:Lx0/b;

    invoke-virtual {p1, v0}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_6
    :goto_1
    return v1
.end method

.method public final q(J)V
    .locals 2

    iget-object v0, p0, Lg1/Y;->i:LD1/a;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-wide v0, v0, LD1/a;->a:J

    invoke-static {v0, v1, p1, p2}, LD1/a;->b(JJ)Z

    move-result v0

    :goto_0
    if-nez v0, :cond_4

    iget-boolean v0, p0, Lg1/Y;->c:Z

    if-eqz v0, :cond_1

    const-string v0, "updateRootConstraints called while measuring"

    invoke-static {v0}, Ld1/a;->a(Ljava/lang/String;)V

    :cond_1
    new-instance v0, LD1/a;

    invoke-direct {v0, p1, p2}, LD1/a;-><init>(J)V

    iput-object v0, p0, Lg1/Y;->i:LD1/a;

    iget-object p1, p0, Lg1/Y;->a:Lg1/I;

    iget-object p2, p1, Lg1/I;->O:Lg1/I;

    const/4 v0, 0x1

    iget-object v1, p1, Lg1/I;->n0:Lg1/M;

    if-eqz p2, :cond_2

    iput-boolean v0, v1, Lg1/M;->e:Z

    :cond_2
    iget-object v1, v1, Lg1/M;->p:Lg1/a0;

    iput-boolean v0, v1, Lg1/a0;->d0:Z

    if-eqz p2, :cond_3

    sget-object p2, Lg1/w;->I:Lg1/w;

    goto :goto_1

    :cond_3
    sget-object p2, Lg1/w;->K:Lg1/w;

    :goto_1
    iget-object v0, p0, Lg1/Y;->b:LB/d;

    invoke-virtual {v0, p1, p2}, LB/d;->c(Lg1/I;Lg1/w;)V

    :cond_4
    return-void
.end method
