.class public final Lg1/I;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/j;
.implements Lg1/t0;
.implements Lg1/k;


# static fields
.field public static final A0:LR1/b;

.field public static final y0:Lg1/D;

.field public static final z0:Lg1/C;


# instance fields
.field public final I:Z

.field public J:I

.field public K:J

.field public L:J

.field public M:J

.field public N:Z

.field public O:Lg1/I;

.field public P:I

.field public final Q:Lo0/p;

.field public R:Lx0/b;

.field public S:Z

.field public T:Lg1/I;

.field public U:Lh1/v;

.field public V:LG1/w;

.field public W:I

.field public X:Z

.field public Y:Z

.field public Z:Lo1/j;

.field public a0:Z

.field public final b0:Lx0/b;

.field public c0:Z

.field public d0:Le1/L;

.field public e0:Lo0/p;

.field public f0:LD1/c;

.field public g0:LD1/m;

.field public h0:Lh1/O0;

.field public i0:Lv0/z;

.field public j0:Lg1/G;

.field public k0:Lg1/G;

.field public l0:Z

.field public final m0:Lg1/f0;

.field public final n0:Lg1/M;

.field public o0:Le1/H;

.field public p0:Lg1/j0;

.field public q0:Z

.field public r0:LH0/q;

.field public s0:LH0/q;

.field public t0:LG1/f;

.field public u0:LG1/g;

.field public v0:Z

.field public w0:I

.field public x0:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lg1/D;

    const-string v1, "Undefined intrinsics block and it is required"

    invoke-direct {v0, v1}, Lg1/F;-><init>(Ljava/lang/String;)V

    sput-object v0, Lg1/I;->y0:Lg1/D;

    new-instance v0, Lg1/C;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lg1/I;->z0:Lg1/C;

    new-instance v0, LR1/b;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, LR1/b;-><init>(I)V

    sput-object v0, Lg1/I;->A0:LR1/b;

    return-void
.end method

.method public constructor <init>(IIZ)V
    .locals 0

    const/4 p2, 0x1

    and-int/2addr p1, p2

    if-eqz p1, :cond_0

    const/4 p3, 0x0

    .line 1
    :cond_0
    sget-object p1, Lo1/l;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I

    move-result p1

    .line 2
    invoke-direct {p0, p1, p3}, Lg1/I;-><init>(IZ)V

    return-void
.end method

.method public constructor <init>(IZ)V
    .locals 4

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    iput-boolean p2, p0, Lg1/I;->I:Z

    .line 5
    iput p1, p0, Lg1/I;->J:I

    const-wide p1, 0x7fffffff7fffffffL

    .line 6
    iput-wide p1, p0, Lg1/I;->K:J

    const-wide/16 v0, 0x0

    .line 7
    iput-wide v0, p0, Lg1/I;->L:J

    .line 8
    iput-wide p1, p0, Lg1/I;->M:J

    const/4 p1, 0x1

    .line 9
    iput-boolean p1, p0, Lg1/I;->N:Z

    .line 10
    new-instance p2, Lo0/p;

    .line 11
    new-instance v0, Lx0/b;

    const/16 v1, 0x10

    new-array v2, v1, [Lg1/I;

    invoke-direct {v0, v2}, Lx0/b;-><init>([Ljava/lang/Object;)V

    .line 12
    new-instance v2, LH1/G;

    const/16 v3, 0xa

    invoke-direct {v2, v3, p0}, LH1/G;-><init>(ILjava/lang/Object;)V

    const/16 v3, 0x18

    invoke-direct {p2, v0, v3, v2}, Lo0/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iput-object p2, p0, Lg1/I;->Q:Lo0/p;

    .line 13
    new-instance p2, Lx0/b;

    new-array v0, v1, [Lg1/I;

    invoke-direct {p2, v0}, Lx0/b;-><init>([Ljava/lang/Object;)V

    .line 14
    iput-object p2, p0, Lg1/I;->b0:Lx0/b;

    .line 15
    iput-boolean p1, p0, Lg1/I;->c0:Z

    .line 16
    sget-object p2, Lg1/I;->y0:Lg1/D;

    iput-object p2, p0, Lg1/I;->d0:Le1/L;

    .line 17
    sget-object p2, Lg1/L;->a:LD1/d;

    .line 18
    iput-object p2, p0, Lg1/I;->f0:LD1/c;

    .line 19
    sget-object p2, LD1/m;->I:LD1/m;

    iput-object p2, p0, Lg1/I;->g0:LD1/m;

    .line 20
    sget-object p2, Lg1/I;->z0:Lg1/C;

    iput-object p2, p0, Lg1/I;->h0:Lh1/O0;

    .line 21
    sget-object p2, Lv0/z;->h:Lv0/y;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    sget-object p2, Lv0/y;->b:LD0/k;

    .line 23
    iput-object p2, p0, Lg1/I;->i0:Lv0/z;

    .line 24
    sget-object p2, Lg1/G;->K:Lg1/G;

    iput-object p2, p0, Lg1/I;->j0:Lg1/G;

    .line 25
    iput-object p2, p0, Lg1/I;->k0:Lg1/G;

    .line 26
    new-instance p2, Lg1/f0;

    invoke-direct {p2, p0}, Lg1/f0;-><init>(Lg1/I;)V

    iput-object p2, p0, Lg1/I;->m0:Lg1/f0;

    .line 27
    new-instance p2, Lg1/M;

    invoke-direct {p2, p0}, Lg1/M;-><init>(Lg1/I;)V

    iput-object p2, p0, Lg1/I;->n0:Lg1/M;

    .line 28
    iput-boolean p1, p0, Lg1/I;->q0:Z

    .line 29
    sget-object p1, LH0/n;->a:LH0/n;

    iput-object p1, p0, Lg1/I;->r0:LH0/q;

    return-void
.end method

.method public static Q(Lg1/I;)Z
    .locals 3

    iget-object v0, p0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->p:Lg1/a0;

    iget-boolean v1, v0, Lg1/a0;->R:Z

    if-eqz v1, :cond_0

    iget-wide v0, v0, Le1/X;->L:J

    new-instance v2, LD1/a;

    invoke-direct {v2, v0, v1}, LD1/a;-><init>(J)V

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p0, v2}, Lg1/I;->P(LD1/a;)Z

    move-result p0

    return p0
.end method

.method public static V(Lg1/I;ZI)V
    .locals 4

    and-int/lit8 v0, p2, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move p1, v1

    :cond_0
    and-int/lit8 v0, p2, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    and-int/lit8 p2, p2, 0x4

    if-eqz p2, :cond_2

    move v1, v2

    :cond_2
    iget-object p2, p0, Lg1/I;->O:Lg1/I;

    if-eqz p2, :cond_3

    goto :goto_1

    :cond_3
    const-string p2, "Lookahead measure cannot be requested on a node that is not a part of the LookaheadScope"

    invoke-static {p2}, Ld1/a;->b(Ljava/lang/String;)V

    :goto_1
    iget-object p2, p0, Lg1/I;->U:Lh1/v;

    if-nez p2, :cond_4

    goto :goto_4

    :cond_4
    iget-boolean v3, p0, Lg1/I;->X:Z

    if-nez v3, :cond_b

    iget-boolean v3, p0, Lg1/I;->I:Z

    if-nez v3, :cond_b

    invoke-virtual {p2, p0, v2, p1, v0}, Lh1/v;->x(Lg1/I;ZZZ)V

    if-eqz v1, :cond_b

    iget-object p0, p0, Lg1/I;->n0:Lg1/M;

    iget-object p0, p0, Lg1/M;->q:Lg1/W;

    invoke-static {p0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object p0, p0, Lg1/W;->N:Lg1/M;

    iget-object p2, p0, Lg1/M;->a:Lg1/I;

    invoke-virtual {p2}, Lg1/I;->u()Lg1/I;

    move-result-object p2

    iget-object p0, p0, Lg1/M;->a:Lg1/I;

    iget-object p0, p0, Lg1/I;->j0:Lg1/G;

    if-eqz p2, :cond_b

    sget-object v0, Lg1/G;->K:Lg1/G;

    if-eq p0, v0, :cond_b

    :goto_2
    iget-object v0, p2, Lg1/I;->j0:Lg1/G;

    if-ne v0, p0, :cond_6

    invoke-virtual {p2}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    if-nez v0, :cond_5

    goto :goto_3

    :cond_5
    move-object p2, v0

    goto :goto_2

    :cond_6
    :goto_3
    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    if-eqz p0, :cond_9

    if-ne p0, v2, :cond_8

    iget-object p0, p2, Lg1/I;->O:Lg1/I;

    if-eqz p0, :cond_7

    invoke-virtual {p2, p1}, Lg1/I;->U(Z)V

    goto :goto_4

    :cond_7
    invoke-virtual {p2, p1}, Lg1/I;->W(Z)V

    goto :goto_4

    :cond_8
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Intrinsics isn\'t used by the parent"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_9
    iget-object p0, p2, Lg1/I;->O:Lg1/I;

    const/4 v0, 0x6

    if-eqz p0, :cond_a

    invoke-static {p2, p1, v0}, Lg1/I;->V(Lg1/I;ZI)V

    goto :goto_4

    :cond_a
    invoke-static {p2, p1, v0}, Lg1/I;->X(Lg1/I;ZI)V

    :cond_b
    :goto_4
    return-void
.end method

.method public static X(Lg1/I;ZI)V
    .locals 4

    and-int/lit8 v0, p2, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move p1, v1

    :cond_0
    and-int/lit8 v0, p2, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    and-int/lit8 p2, p2, 0x4

    if-eqz p2, :cond_2

    move p2, v2

    goto :goto_1

    :cond_2
    move p2, v1

    :goto_1
    iget-boolean v3, p0, Lg1/I;->X:Z

    if-nez v3, :cond_8

    iget-boolean v3, p0, Lg1/I;->I:Z

    if-nez v3, :cond_8

    iget-object v3, p0, Lg1/I;->U:Lh1/v;

    if-nez v3, :cond_3

    goto :goto_4

    :cond_3
    invoke-virtual {v3, p0, v1, p1, v0}, Lh1/v;->x(Lg1/I;ZZZ)V

    if-eqz p2, :cond_8

    iget-object p0, p0, Lg1/I;->n0:Lg1/M;

    iget-object p0, p0, Lg1/M;->p:Lg1/a0;

    iget-object p0, p0, Lg1/a0;->N:Lg1/M;

    iget-object p2, p0, Lg1/M;->a:Lg1/I;

    invoke-virtual {p2}, Lg1/I;->u()Lg1/I;

    move-result-object p2

    iget-object p0, p0, Lg1/M;->a:Lg1/I;

    iget-object p0, p0, Lg1/I;->j0:Lg1/G;

    if-eqz p2, :cond_8

    sget-object v0, Lg1/G;->K:Lg1/G;

    if-eq p0, v0, :cond_8

    :goto_2
    iget-object v0, p2, Lg1/I;->j0:Lg1/G;

    if-ne v0, p0, :cond_5

    invoke-virtual {p2}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    if-nez v0, :cond_4

    goto :goto_3

    :cond_4
    move-object p2, v0

    goto :goto_2

    :cond_5
    :goto_3
    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    if-eqz p0, :cond_7

    if-ne p0, v2, :cond_6

    invoke-virtual {p2, p1}, Lg1/I;->W(Z)V

    goto :goto_4

    :cond_6
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Intrinsics isn\'t used by the parent"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7
    const/4 p0, 0x6

    invoke-static {p2, p1, p0}, Lg1/I;->X(Lg1/I;ZI)V

    :cond_8
    :goto_4
    return-void
.end method

.method public static Y(Lg1/I;)V
    .locals 4

    iget-object v0, p0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->d:Lg1/E;

    sget-object v1, Lg1/H;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    iget-object v2, p0, Lg1/I;->n0:Lg1/M;

    if-ne v0, v1, :cond_4

    iget-boolean v0, v2, Lg1/M;->e:Z

    const/4 v3, 0x6

    if-eqz v0, :cond_0

    invoke-static {p0, v1, v3}, Lg1/I;->V(Lg1/I;ZI)V

    goto :goto_0

    :cond_0
    iget-boolean v0, v2, Lg1/M;->f:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0, v1}, Lg1/I;->U(Z)V

    :cond_1
    invoke-virtual {p0}, Lg1/I;->q()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p0, v1, v3}, Lg1/I;->X(Lg1/I;ZI)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lg1/I;->p()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0, v1}, Lg1/I;->W(Z)V

    :cond_3
    :goto_0
    return-void

    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected state "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v2, Lg1/M;->d:Lg1/E;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private final j(Lg1/I;)Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot insert "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " because it already has a parent or an owner. This tree: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lg1/I;->f(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " Other tree: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lg1/I;->T:Lg1/I;

    if-eqz p1, :cond_0

    invoke-virtual {p1, v1}, Lg1/I;->f(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public final A(ILg1/I;)V
    .locals 2

    iget-object v0, p2, Lg1/I;->T:Lg1/I;

    if-eqz v0, :cond_1

    iget-object v0, p2, Lg1/I;->U:Lh1/v;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0, p2}, Lg1/I;->j(Lg1/I;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_1
    :goto_0
    iput-object p0, p2, Lg1/I;->T:Lg1/I;

    iget-object v0, p0, Lg1/I;->Q:Lo0/p;

    iget-object v1, v0, Lo0/p;->J:Ljava/lang/Object;

    check-cast v1, Lx0/b;

    invoke-virtual {v1, p1, p2}, Lx0/b;->a(ILjava/lang/Object;)V

    iget-object p1, v0, Lo0/p;->K:Ljava/lang/Object;

    check-cast p1, LH1/G;

    invoke-virtual {p1}, LH1/G;->invoke()Ljava/lang/Object;

    invoke-virtual {p0}, Lg1/I;->O()V

    iget-boolean p1, p2, Lg1/I;->I:Z

    if-eqz p1, :cond_2

    iget p1, p0, Lg1/I;->P:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lg1/I;->P:I

    :cond_2
    invoke-virtual {p0}, Lg1/I;->G()V

    iget-object p1, p0, Lg1/I;->U:Lh1/v;

    if-eqz p1, :cond_3

    invoke-virtual {p2, p1}, Lg1/I;->b(Lh1/v;)V

    :cond_3
    iget-object p1, p2, Lg1/I;->n0:Lg1/M;

    iget p1, p1, Lg1/M;->l:I

    if-lez p1, :cond_4

    iget-object p1, p0, Lg1/I;->n0:Lg1/M;

    iget v0, p1, Lg1/M;->l:I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lg1/M;->d(I)V

    :cond_4
    iget p1, p2, Lg1/I;->w0:I

    if-lez p1, :cond_5

    iget p1, p0, Lg1/I;->w0:I

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lg1/I;->c0(I)V

    :cond_5
    return-void
.end method

.method public final B()V
    .locals 4

    iget-boolean v0, p0, Lg1/I;->q0:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lg1/I;->m0:Lg1/f0;

    iget-object v1, v0, Lg1/f0;->c:Lg1/u;

    iget-object v0, v0, Lg1/f0;->d:Lg1/j0;

    iget-object v0, v0, Lg1/j0;->Y:Lg1/j0;

    const/4 v2, 0x0

    iput-object v2, p0, Lg1/I;->p0:Lg1/j0;

    :goto_0
    invoke-static {v1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    if-eqz v1, :cond_0

    iget-object v3, v1, Lg1/j0;->q0:Lg1/r0;

    goto :goto_1

    :cond_0
    move-object v3, v2

    :goto_1
    if-eqz v3, :cond_1

    iput-object v1, p0, Lg1/I;->p0:Lg1/j0;

    goto :goto_2

    :cond_1
    if-eqz v1, :cond_2

    iget-object v1, v1, Lg1/j0;->Y:Lg1/j0;

    goto :goto_0

    :cond_2
    move-object v1, v2

    goto :goto_0

    :cond_3
    :goto_2
    iget-object v0, p0, Lg1/I;->p0:Lg1/j0;

    if-eqz v0, :cond_5

    iget-object v1, v0, Lg1/j0;->q0:Lg1/r0;

    if-eqz v1, :cond_4

    goto :goto_3

    :cond_4
    const-string v0, "layer was not set"

    invoke-static {v0}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object v0

    throw v0

    :cond_5
    :goto_3
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lg1/j0;->A1()V

    goto :goto_4

    :cond_6
    invoke-virtual {p0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lg1/I;->B()V

    :cond_7
    :goto_4
    return-void
.end method

.method public final C()V
    .locals 4

    iget-object v0, p0, Lg1/I;->m0:Lg1/f0;

    iget-object v1, v0, Lg1/f0;->d:Lg1/j0;

    iget-object v2, v0, Lg1/f0;->c:Lg1/u;

    :goto_0
    if-eq v1, v2, :cond_1

    const-string v3, "null cannot be cast to non-null type androidx.compose.ui.node.LayoutModifierNodeCoordinator"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lg1/B;

    iget-object v3, v1, Lg1/j0;->q0:Lg1/r0;

    if-eqz v3, :cond_0

    invoke-interface {v3}, Lg1/r0;->invalidate()V

    :cond_0
    iget-object v1, v1, Lg1/j0;->X:Lg1/j0;

    goto :goto_0

    :cond_1
    iget-object v0, v0, Lg1/f0;->c:Lg1/u;

    iget-object v0, v0, Lg1/j0;->q0:Lg1/r0;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lg1/r0;->invalidate()V

    :cond_2
    return-void
.end method

.method public final D()V
    .locals 3

    iget-boolean v0, p0, Lg1/I;->I:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lg1/I;->D()V

    :cond_0
    return-void

    :cond_1
    iget-object v0, p0, Lg1/I;->O:Lg1/I;

    const/4 v1, 0x0

    const/4 v2, 0x7

    if-eqz v0, :cond_2

    invoke-static {p0, v1, v2}, Lg1/I;->V(Lg1/I;ZI)V

    goto :goto_0

    :cond_2
    invoke-static {p0, v1, v2}, Lg1/I;->X(Lg1/I;ZI)V

    :goto_0
    return-void
.end method

.method public final E()V
    .locals 4

    iget-wide v0, p0, Lg1/I;->K:J

    const-wide v2, 0x7fffffff7fffffffL

    invoke-static {v0, v1, v2, v3}, LD1/j;->b(JJ)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iput-wide v2, p0, Lg1/I;->K:J

    invoke-virtual {p0}, Lg1/I;->y()Lx0/b;

    move-result-object v0

    iget-object v1, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v0, v0, Lx0/b;->K:I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, v1, v2

    check-cast v3, Lg1/I;

    invoke-virtual {v3}, Lg1/I;->E()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final F()V
    .locals 5

    iget-boolean v0, p0, Lg1/I;->a0:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lg1/I;->m0:Lg1/f0;

    iget-object v0, v0, Lg1/f0;->b:Lg1/e0;

    iget-object v0, v0, LH0/p;->N:LH0/p;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lg1/I;->s0:LH0/q;

    if-eqz v0, :cond_2

    :goto_0
    iput-boolean v1, p0, Lg1/I;->Y:Z

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lg1/I;->Z:Lo1/j;

    iput-boolean v1, p0, Lg1/I;->a0:Z

    new-instance v1, Lkotlin/jvm/internal/u;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, Lo1/j;

    invoke-direct {v2}, Lo1/j;-><init>()V

    iput-object v2, v1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    invoke-static {p0}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v2

    check-cast v2, Lh1/v;

    invoke-virtual {v2}, Lh1/v;->getSnapshotObserver()Lg1/u0;

    move-result-object v2

    new-instance v3, LL0/c;

    const/4 v4, 0x3

    invoke-direct {v3, p0, v4, v1}, LL0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v4, v2, Lg1/u0;->d:Lg1/e;

    invoke-virtual {v2, p0, v4, v3}, Lg1/u0;->a(Lg1/t0;LK4/c;LK4/a;)V

    const/4 v2, 0x0

    iput-boolean v2, p0, Lg1/I;->a0:Z

    iget-object v1, v1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v1, Lo1/j;

    iput-object v1, p0, Lg1/I;->Z:Lo1/j;

    iput-boolean v2, p0, Lg1/I;->Y:Z

    invoke-static {p0}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v1

    check-cast v1, Lh1/v;

    invoke-virtual {v1}, Lh1/v;->getSemanticsOwner()Lo1/q;

    move-result-object v2

    invoke-virtual {v2, p0, v0}, Lo1/q;->b(Lg1/I;Lo1/j;)V

    invoke-virtual {v1}, Lh1/v;->z()V

    :goto_1
    return-void
.end method

.method public final G()V
    .locals 1

    iget v0, p0, Lg1/I;->P:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lg1/I;->S:Z

    :cond_0
    iget-boolean v0, p0, Lg1/I;->I:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lg1/I;->T:Lg1/I;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lg1/I;->G()V

    :cond_1
    return-void
.end method

.method public final H()Z
    .locals 1

    iget-object v0, p0, Lg1/I;->U:Lh1/v;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final I()Z
    .locals 1

    iget-object v0, p0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->p:Lg1/a0;

    iget-boolean v0, v0, Lg1/a0;->b0:Z

    return v0
.end method

.method public final J()Ljava/lang/Boolean;
    .locals 1

    iget-object v0, p0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->q:Lg1/W;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lg1/W;->N()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public final K()V
    .locals 7

    iget-object v0, p0, Lg1/I;->j0:Lg1/G;

    sget-object v1, Lg1/G;->K:Lg1/G;

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lg1/I;->e()V

    :cond_0
    iget-object v0, p0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->q:Lg1/W;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_0
    iput-boolean v1, v0, Lg1/W;->O:Z

    iget-boolean v1, v0, Lg1/W;->T:Z

    if-nez v1, :cond_1

    const-string v1, "replace() called on item that was not placed"

    invoke-static {v1}, Ld1/a;->b(Ljava/lang/String;)V

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :cond_1
    :goto_0
    iput-boolean v2, v0, Lg1/W;->g0:Z

    invoke-virtual {v0}, Lg1/W;->N()Z

    move-result v1

    iget-wide v3, v0, Lg1/W;->W:J

    iget-object v5, v0, Lg1/W;->X:LK4/c;

    iget-object v6, v0, Lg1/W;->Y:LR0/c;

    invoke-virtual {v0, v3, v4, v5, v6}, Lg1/W;->Y0(JLK4/c;LR0/c;)V

    if-eqz v1, :cond_2

    iget-boolean v1, v0, Lg1/W;->g0:Z

    if-nez v1, :cond_2

    iget-object v1, v0, Lg1/W;->N:Lg1/M;

    iget-object v1, v1, Lg1/M;->a:Lg1/I;

    invoke-virtual {v1}, Lg1/I;->u()Lg1/I;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1, v2}, Lg1/I;->U(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    iput-boolean v2, v0, Lg1/W;->O:Z

    return-void

    :goto_1
    iput-boolean v2, v0, Lg1/W;->O:Z

    throw v1
.end method

.method public final L(III)V
    .locals 5

    if-ne p1, p2, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_3

    if-le p1, p2, :cond_1

    add-int v1, p1, v0

    goto :goto_1

    :cond_1
    move v1, p1

    :goto_1
    if-le p1, p2, :cond_2

    add-int v2, p2, v0

    goto :goto_2

    :cond_2
    add-int v2, p2, p3

    add-int/lit8 v2, v2, -0x2

    :goto_2
    iget-object v3, p0, Lg1/I;->Q:Lo0/p;

    iget-object v4, v3, Lo0/p;->J:Ljava/lang/Object;

    check-cast v4, Lx0/b;

    invoke-virtual {v4, v1}, Lx0/b;->l(I)Ljava/lang/Object;

    move-result-object v1

    iget-object v4, v3, Lo0/p;->K:Ljava/lang/Object;

    check-cast v4, LH1/G;

    invoke-virtual {v4}, LH1/G;->invoke()Ljava/lang/Object;

    check-cast v1, Lg1/I;

    iget-object v3, v3, Lo0/p;->J:Ljava/lang/Object;

    check-cast v3, Lx0/b;

    invoke-virtual {v3, v2, v1}, Lx0/b;->a(ILjava/lang/Object;)V

    invoke-virtual {v4}, LH1/G;->invoke()Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lg1/I;->O()V

    invoke-virtual {p0}, Lg1/I;->G()V

    invoke-virtual {p0}, Lg1/I;->D()V

    return-void
.end method

.method public final M(Lg1/I;)V
    .locals 4

    iget-object v0, p1, Lg1/I;->n0:Lg1/M;

    iget v0, v0, Lg1/M;->l:I

    if-lez v0, :cond_0

    iget-object v0, p0, Lg1/I;->n0:Lg1/M;

    iget v1, v0, Lg1/M;->l:I

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Lg1/M;->d(I)V

    :cond_0
    iget-object v0, p0, Lg1/I;->U:Lh1/v;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lg1/I;->g()V

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p1, Lg1/I;->T:Lg1/I;

    iget v1, p1, Lg1/I;->w0:I

    if-lez v1, :cond_2

    iget v1, p0, Lg1/I;->w0:I

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v1}, Lg1/I;->c0(I)V

    :cond_2
    iget-object v1, p1, Lg1/I;->m0:Lg1/f0;

    iget-object v1, v1, Lg1/f0;->d:Lg1/j0;

    iput-object v0, v1, Lg1/j0;->Y:Lg1/j0;

    iget-boolean v1, p1, Lg1/I;->I:Z

    if-eqz v1, :cond_3

    iget v1, p0, Lg1/I;->P:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lg1/I;->P:I

    iget-object p1, p1, Lg1/I;->Q:Lo0/p;

    iget-object p1, p1, Lo0/p;->J:Ljava/lang/Object;

    check-cast p1, Lx0/b;

    iget-object v1, p1, Lx0/b;->I:[Ljava/lang/Object;

    iget p1, p1, Lx0/b;->K:I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p1, :cond_3

    aget-object v3, v1, v2

    check-cast v3, Lg1/I;

    iget-object v3, v3, Lg1/I;->m0:Lg1/f0;

    iget-object v3, v3, Lg1/f0;->d:Lg1/j0;

    iput-object v0, v3, Lg1/j0;->Y:Lg1/j0;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lg1/I;->G()V

    invoke-virtual {p0}, Lg1/I;->O()V

    return-void
.end method

.method public final N()V
    .locals 4

    const/4 v0, 0x1

    iput-boolean v0, p0, Lg1/I;->N:Z

    invoke-virtual {p0}, Lg1/I;->y()Lx0/b;

    move-result-object v0

    iget-object v1, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v0, v0, Lx0/b;->K:I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    aget-object v3, v1, v2

    check-cast v3, Lg1/I;

    invoke-virtual {v3}, Lg1/I;->E()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final O()V
    .locals 1

    iget-boolean v0, p0, Lg1/I;->I:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lg1/I;->O()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lg1/I;->c0:Z

    :cond_1
    :goto_0
    return-void
.end method

.method public final P(LD1/a;)Z
    .locals 3

    if-eqz p1, :cond_1

    iget-object v0, p0, Lg1/I;->j0:Lg1/G;

    sget-object v1, Lg1/G;->K:Lg1/G;

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lg1/I;->d()V

    :cond_0
    iget-object v0, p0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->p:Lg1/a0;

    iget-wide v1, p1, LD1/a;->a:J

    invoke-virtual {v0, v1, v2}, Lg1/a0;->c1(J)Z

    move-result p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final R()V
    .locals 4

    iget-object v0, p0, Lg1/I;->Q:Lo0/p;

    iget-object v1, v0, Lo0/p;->J:Ljava/lang/Object;

    check-cast v1, Lx0/b;

    iget v1, v1, Lx0/b;->K:I

    add-int/lit8 v1, v1, -0x1

    :goto_0
    const/4 v2, -0x1

    iget-object v3, v0, Lo0/p;->J:Ljava/lang/Object;

    check-cast v3, Lx0/b;

    if-ge v2, v1, :cond_0

    iget-object v2, v3, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v2, v2, v1

    check-cast v2, Lg1/I;

    invoke-virtual {p0, v2}, Lg1/I;->M(Lg1/I;)V

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v3}, Lx0/b;->h()V

    iget-object v0, v0, Lo0/p;->K:Ljava/lang/Object;

    check-cast v0, LH1/G;

    invoke-virtual {v0}, LH1/G;->invoke()Ljava/lang/Object;

    return-void
.end method

.method public final S(II)V
    .locals 2

    if-ltz p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "count ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") must be greater than 0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ld1/a;->a(Ljava/lang/String;)V

    :goto_0
    add-int/2addr p2, p1

    add-int/lit8 p2, p2, -0x1

    if-gt p1, p2, :cond_1

    :goto_1
    iget-object v0, p0, Lg1/I;->Q:Lo0/p;

    iget-object v1, v0, Lo0/p;->J:Ljava/lang/Object;

    check-cast v1, Lx0/b;

    iget-object v1, v1, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v1, v1, p2

    check-cast v1, Lg1/I;

    invoke-virtual {p0, v1}, Lg1/I;->M(Lg1/I;)V

    iget-object v1, v0, Lo0/p;->J:Ljava/lang/Object;

    check-cast v1, Lx0/b;

    invoke-virtual {v1, p2}, Lx0/b;->l(I)Ljava/lang/Object;

    move-result-object v1

    iget-object v0, v0, Lo0/p;->K:Ljava/lang/Object;

    check-cast v0, LH1/G;

    invoke-virtual {v0}, LH1/G;->invoke()Ljava/lang/Object;

    check-cast v1, Lg1/I;

    if-eq p2, p1, :cond_1

    add-int/lit8 p2, p2, -0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public final T()V
    .locals 10

    iget-object v0, p0, Lg1/I;->j0:Lg1/G;

    sget-object v1, Lg1/G;->K:Lg1/G;

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lg1/I;->e()V

    :cond_0
    iget-object v0, p0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->p:Lg1/a0;

    iget-object v7, v0, Lg1/a0;->N:Lg1/M;

    const/4 v1, 0x1

    const/4 v8, 0x0

    :try_start_0
    iput-boolean v1, v0, Lg1/a0;->O:Z

    iget-boolean v1, v0, Lg1/a0;->S:Z

    if-nez v1, :cond_1

    const-string v1, "replace called on unplaced item"

    invoke-static {v1}, Ld1/a;->b(Ljava/lang/String;)V

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :cond_1
    :goto_0
    iget-boolean v9, v0, Lg1/a0;->b0:Z

    iget-wide v2, v0, Lg1/a0;->V:J

    iget v4, v0, Lg1/a0;->Y:F

    iget-object v5, v0, Lg1/a0;->W:LK4/c;

    iget-object v6, v0, Lg1/a0;->X:LR0/c;

    move-object v1, v0

    invoke-virtual/range {v1 .. v6}, Lg1/a0;->a1(JFLK4/c;LR0/c;)V

    if-eqz v9, :cond_2

    iget-boolean v1, v0, Lg1/a0;->o0:Z

    if-nez v1, :cond_2

    iget-object v1, v7, Lg1/M;->a:Lg1/I;

    invoke-virtual {v1}, Lg1/I;->u()Lg1/I;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1, v8}, Lg1/I;->W(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    iput-boolean v8, v0, Lg1/a0;->O:Z

    return-void

    :goto_1
    :try_start_1
    iget-object v2, v7, Lg1/M;->a:Lg1/I;

    invoke-virtual {v2, v1}, Lg1/I;->a0(Ljava/lang/Throwable;)V

    const/4 v1, 0x0

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v1

    iput-boolean v8, v0, Lg1/a0;->O:Z

    throw v1
.end method

.method public final U(Z)V
    .locals 2

    iget-boolean v0, p0, Lg1/I;->I:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lg1/I;->U:Lh1/v;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1, p1}, Lh1/v;->y(Lg1/I;ZZ)V

    :cond_0
    return-void
.end method

.method public final W(Z)V
    .locals 2

    iget-boolean v0, p0, Lg1/I;->I:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lg1/I;->U:Lh1/v;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1, p1}, Lh1/v;->y(Lg1/I;ZZ)V

    :cond_0
    return-void
.end method

.method public final Z()V
    .locals 6

    invoke-virtual {p0}, Lg1/I;->y()Lx0/b;

    move-result-object v0

    iget-object v1, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v0, v0, Lx0/b;->K:I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, v1, v2

    check-cast v3, Lg1/I;

    iget-object v4, v3, Lg1/I;->k0:Lg1/G;

    iput-object v4, v3, Lg1/I;->j0:Lg1/G;

    sget-object v5, Lg1/G;->K:Lg1/G;

    if-eq v4, v5, :cond_0

    invoke-virtual {v3}, Lg1/I;->Z()V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final a(LH0/q;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v7, v0, Lg1/I;->m0:Lg1/f0;

    const/16 v8, 0x10

    invoke-virtual {v7, v8}, Lg1/f0;->d(I)Z

    move-result v9

    const/16 v10, 0x400

    invoke-virtual {v7, v10}, Lg1/f0;->d(I)Z

    move-result v11

    iput-object v1, v0, Lg1/I;->r0:LH0/q;

    iget-object v2, v7, Lg1/f0;->f:LH0/p;

    iget-object v12, v7, Lg1/f0;->b:Lg1/e0;

    if-eq v2, v12, :cond_0

    goto :goto_0

    :cond_0
    const-string v2, "padChain called on already padded chain"

    invoke-static {v2}, Ld1/a;->b(Ljava/lang/String;)V

    :goto_0
    iget-object v2, v7, Lg1/f0;->f:LH0/p;

    iput-object v12, v2, LH0/p;->M:LH0/p;

    iput-object v2, v12, LH0/p;->N:LH0/p;

    iget-object v13, v7, Lg1/f0;->g:Lx0/b;

    if-eqz v13, :cond_1

    iget v2, v13, Lx0/b;->K:I

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    iget-object v3, v7, Lg1/f0;->h:Lx0/b;

    if-nez v3, :cond_2

    new-instance v3, Lx0/b;

    new-array v4, v8, [LH0/o;

    invoke-direct {v3, v4}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_2
    move-object v15, v3

    iget-object v3, v7, Lg1/f0;->i:Lx0/b;

    invoke-virtual {v3, v1}, Lx0/b;->b(Ljava/lang/Object;)V

    const/4 v1, 0x0

    :goto_2
    iget v4, v3, Lx0/b;->K:I

    if-eqz v4, :cond_6

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v3, v4}, Lx0/b;->l(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LH0/q;

    instance-of v5, v4, LH0/j;

    if-eqz v5, :cond_3

    check-cast v4, LH0/j;

    iget-object v5, v4, LH0/j;->b:LH0/q;

    invoke-virtual {v3, v5}, Lx0/b;->b(Ljava/lang/Object;)V

    iget-object v4, v4, LH0/j;->a:LH0/q;

    invoke-virtual {v3, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    instance-of v5, v4, LH0/o;

    if-eqz v5, :cond_4

    invoke-virtual {v15, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_4
    if-nez v1, :cond_5

    new-instance v1, LG1/e;

    const/16 v5, 0x11

    invoke-direct {v1, v5, v15}, LG1/e;-><init>(ILjava/lang/Object;)V

    :cond_5
    move-object v5, v1

    invoke-interface {v4, v1}, LH0/q;->a(LK4/c;)Z

    move-object v1, v5

    goto :goto_2

    :cond_6
    iget v1, v15, Lx0/b;->K:I

    const/16 v16, 0x2

    const/4 v5, 0x1

    iget-object v4, v7, Lg1/f0;->e:Lg1/D0;

    const-string v3, "expected prior modifier list to be non-empty"

    iget-object v6, v7, Lg1/f0;->a:Lg1/I;

    if-ne v1, v2, :cond_12

    iget-object v1, v12, LH0/p;->N:LH0/p;

    const/4 v14, 0x0

    :goto_3
    if-eqz v1, :cond_c

    if-ge v14, v2, :cond_c

    if-eqz v13, :cond_b

    iget-object v10, v13, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v10, v10, v14

    check-cast v10, LH0/o;

    iget-object v8, v15, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v8, v8, v14

    check-cast v8, LH0/o;

    invoke-static {v10, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_7

    move-object/from16 v17, v4

    move/from16 v4, v16

    goto :goto_4

    :cond_7
    invoke-static {v10, v8}, LH0/a;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_8

    move-object/from16 v17, v4

    move v4, v5

    goto :goto_4

    :cond_8
    move-object/from16 v17, v4

    const/4 v4, 0x0

    :goto_4
    if-eqz v4, :cond_a

    if-eq v4, v5, :cond_9

    goto :goto_5

    :cond_9
    invoke-static {v10, v8, v1}, Lg1/f0;->h(LH0/o;LH0/o;LH0/p;)V

    :goto_5
    iget-object v1, v1, LH0/p;->N:LH0/p;

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v4, v17

    const/16 v8, 0x10

    const/16 v10, 0x400

    goto :goto_3

    :cond_a
    iget-object v1, v1, LH0/p;->M:LH0/p;

    :goto_6
    move-object v8, v1

    goto :goto_7

    :cond_b
    invoke-static {v3}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object v1

    throw v1

    :cond_c
    move-object/from16 v17, v4

    goto :goto_6

    :goto_7
    if-ge v14, v2, :cond_11

    if-eqz v13, :cond_10

    if-eqz v8, :cond_f

    iget-object v1, v6, Lg1/I;->s0:LH0/q;

    if-eqz v1, :cond_d

    move v1, v5

    goto :goto_8

    :cond_d
    const/4 v1, 0x0

    :goto_8
    xor-int/lit8 v6, v1, 0x1

    move-object v1, v7

    move v2, v14

    move-object v3, v13

    move-object/from16 v10, v17

    move-object v4, v15

    move v14, v5

    move-object v5, v8

    const/4 v8, 0x0

    invoke-virtual/range {v1 .. v6}, Lg1/f0;->f(ILx0/b;Lx0/b;LH0/p;Z)V

    :cond_e
    :goto_9
    move v5, v14

    goto/16 :goto_10

    :cond_f
    const-string v1, "structuralUpdate requires a non-null tail"

    invoke-static {v1}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object v1

    throw v1

    :cond_10
    invoke-static {v3}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object v1

    throw v1

    :cond_11
    move-object/from16 v10, v17

    const/4 v8, 0x0

    goto :goto_e

    :cond_12
    move-object v10, v4

    move v14, v5

    const/4 v8, 0x0

    iget-object v4, v6, Lg1/I;->s0:LH0/q;

    if-eqz v4, :cond_14

    if-nez v2, :cond_14

    move-object v2, v12

    const/4 v1, 0x0

    :goto_a
    iget v3, v15, Lx0/b;->K:I

    if-ge v1, v3, :cond_13

    iget-object v3, v15, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v3, v3, v1

    check-cast v3, LH0/o;

    invoke-static {v3, v2}, Lg1/f0;->b(LH0/o;LH0/p;)LH0/p;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_13
    iget-object v1, v10, LH0/p;->M:LH0/p;

    const/4 v2, 0x0

    :goto_b
    if-eqz v1, :cond_e

    if-eq v1, v12, :cond_e

    iget v3, v1, LH0/p;->K:I

    or-int/2addr v2, v3

    iput v2, v1, LH0/p;->L:I

    iget-object v1, v1, LH0/p;->M:LH0/p;

    goto :goto_b

    :cond_14
    if-nez v1, :cond_18

    if-eqz v13, :cond_17

    iget-object v1, v12, LH0/p;->N:LH0/p;

    const/4 v2, 0x0

    :goto_c
    if-eqz v1, :cond_15

    iget v3, v13, Lx0/b;->K:I

    if-ge v2, v3, :cond_15

    invoke-static {v1}, Lg1/f0;->c(LH0/p;)LH0/p;

    move-result-object v1

    iget-object v1, v1, LH0/p;->N:LH0/p;

    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_15
    invoke-virtual {v6}, Lg1/I;->u()Lg1/I;

    move-result-object v1

    if-eqz v1, :cond_16

    iget-object v1, v1, Lg1/I;->m0:Lg1/f0;

    iget-object v6, v1, Lg1/f0;->c:Lg1/u;

    goto :goto_d

    :cond_16
    move-object v6, v8

    :goto_d
    iget-object v1, v7, Lg1/f0;->c:Lg1/u;

    iput-object v6, v1, Lg1/j0;->Y:Lg1/j0;

    iput-object v1, v7, Lg1/f0;->d:Lg1/j0;

    :goto_e
    const/4 v5, 0x0

    goto :goto_10

    :cond_17
    invoke-static {v3}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object v1

    throw v1

    :cond_18
    if-nez v13, :cond_19

    new-instance v13, Lx0/b;

    const/16 v1, 0x10

    new-array v2, v1, [LH0/o;

    invoke-direct {v13, v2}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_19
    if-eqz v4, :cond_1a

    move v5, v14

    goto :goto_f

    :cond_1a
    const/4 v5, 0x0

    :goto_f
    xor-int/lit8 v6, v5, 0x1

    const/4 v2, 0x0

    move-object v1, v7

    move-object v3, v13

    move-object v4, v15

    move-object v5, v12

    invoke-virtual/range {v1 .. v6}, Lg1/f0;->f(ILx0/b;Lx0/b;LH0/p;Z)V

    goto/16 :goto_9

    :goto_10
    iput-object v15, v7, Lg1/f0;->g:Lx0/b;

    if-eqz v13, :cond_1b

    invoke-virtual {v13}, Lx0/b;->h()V

    move-object v6, v13

    goto :goto_11

    :cond_1b
    move-object v6, v8

    :goto_11
    iput-object v6, v7, Lg1/f0;->h:Lx0/b;

    iget-object v4, v12, LH0/p;->N:LH0/p;

    if-nez v4, :cond_1c

    move-object v4, v10

    :cond_1c
    iput-object v8, v4, LH0/p;->M:LH0/p;

    iput-object v8, v12, LH0/p;->N:LH0/p;

    const/4 v1, -0x1

    iput v1, v12, LH0/p;->L:I

    iput-object v8, v12, LH0/p;->P:Lg1/j0;

    if-eq v4, v12, :cond_1d

    goto :goto_12

    :cond_1d
    const-string v1, "trimChain did not update the head"

    invoke-static {v1}, Ld1/a;->b(Ljava/lang/String;)V

    :goto_12
    iput-object v4, v7, Lg1/f0;->f:LH0/p;

    if-eqz v5, :cond_1e

    invoke-virtual {v7}, Lg1/f0;->g()V

    :cond_1e
    const/16 v1, 0x10

    invoke-virtual {v7, v1}, Lg1/f0;->d(I)Z

    move-result v1

    const/16 v2, 0x400

    invoke-virtual {v7, v2}, Lg1/f0;->d(I)Z

    move-result v2

    iget-object v3, v0, Lg1/I;->n0:Lg1/M;

    invoke-virtual {v3}, Lg1/M;->j()V

    iget-object v3, v0, Lg1/I;->O:Lg1/I;

    if-nez v3, :cond_1f

    const/16 v3, 0x200

    invoke-virtual {v7, v3}, Lg1/f0;->d(I)Z

    move-result v3

    if-eqz v3, :cond_1f

    invoke-virtual {v0, v0}, Lg1/I;->d0(Lg1/I;)V

    :cond_1f
    if-ne v9, v1, :cond_20

    if-eq v11, v2, :cond_22

    :cond_20
    invoke-static/range {p0 .. p0}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v3

    check-cast v3, Lh1/v;

    invoke-virtual {v3}, Lh1/v;->getRectManager()Lp1/a;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual/range {p0 .. p0}, Lg1/I;->H()Z

    move-result v4

    if-eqz v4, :cond_22

    iget v4, v0, Lg1/I;->J:I

    const v5, 0x3ffffff

    and-int/2addr v4, v5

    iget-object v3, v3, Lp1/a;->a:LF0/A;

    iget-object v6, v3, LF0/A;->J:Ljava/lang/Object;

    check-cast v6, [J

    iget v3, v3, LF0/A;->I:I

    const/4 v14, 0x0

    :goto_13
    array-length v7, v6

    add-int/lit8 v7, v7, -0x2

    if-ge v14, v7, :cond_22

    if-ge v14, v3, :cond_22

    add-int/lit8 v7, v14, 0x2

    aget-wide v8, v6, v7

    long-to-int v10, v8

    and-int/2addr v10, v5

    if-ne v10, v4, :cond_21

    const-wide v3, 0x3fffffffffffffffL    # 1.9999999999999998

    and-long/2addr v3, v8

    int-to-long v8, v2

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    mul-long/2addr v8, v10

    or-long v2, v3, v8

    int-to-long v4, v1

    const-wide/high16 v8, -0x8000000000000000L

    mul-long/2addr v4, v8

    or-long v1, v2, v4

    aput-wide v1, v6, v7

    goto :goto_14

    :cond_21
    add-int/lit8 v14, v14, 0x3

    goto :goto_13

    :cond_22
    :goto_14
    return-void
.end method

.method public final a0(Ljava/lang/Throwable;)V
    .locals 3

    iget-object v0, p0, Lg1/I;->i0:Lv0/z;

    sget-object v1, LG0/e;->a:Lv0/U0;

    check-cast v0, LD0/k;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, v1}, Lv0/b;->v(Lv0/l0;Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LG0/d;

    if-eqz v0, :cond_0

    new-instance v1, LG0/c;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2, p0}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {p1, v1}, LO3/K;->a(Ljava/lang/Throwable;LK4/a;)Z

    :cond_0
    throw p1
.end method

.method public final b(Lh1/v;)V
    .locals 8

    iget-object v0, p0, Lg1/I;->U:Lh1/v;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Cannot attach "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " as it already is attached.  Tree: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Lg1/I;->f(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_1
    iget-object v0, p0, Lg1/I;->T:Lg1/I;

    const/4 v3, 0x0

    if-eqz v0, :cond_5

    iget-object v0, v0, Lg1/I;->U:Lh1/v;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_3

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "Attaching to a different owner("

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ") than the parent\'s owner("

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lg1/I;->u()Lg1/I;

    move-result-object v4

    if-eqz v4, :cond_3

    iget-object v4, v4, Lg1/I;->U:Lh1/v;

    goto :goto_1

    :cond_3
    move-object v4, v3

    :goto_1
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "). This tree: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Lg1/I;->f(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " Parent tree: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lg1/I;->T:Lg1/I;

    if-eqz v4, :cond_4

    invoke-virtual {v4, v1}, Lg1/I;->f(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_4
    move-object v4, v3

    :goto_2
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_5
    :goto_3
    invoke-virtual {p0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    iget-object v4, p0, Lg1/I;->n0:Lg1/M;

    if-nez v0, :cond_6

    iget-object v5, v4, Lg1/M;->p:Lg1/a0;

    iput-boolean v2, v5, Lg1/a0;->b0:Z

    iget-object v5, v4, Lg1/M;->q:Lg1/W;

    if-eqz v5, :cond_6

    sget-object v6, Lg1/T;->I:Lg1/T;

    iput-object v6, v5, Lg1/W;->Z:Lg1/T;

    :cond_6
    iget-object v5, p0, Lg1/I;->m0:Lg1/f0;

    iget-object v6, v5, Lg1/f0;->d:Lg1/j0;

    if-eqz v0, :cond_7

    iget-object v7, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v7, v7, Lg1/f0;->c:Lg1/u;

    goto :goto_4

    :cond_7
    move-object v7, v3

    :goto_4
    iput-object v7, v6, Lg1/j0;->Y:Lg1/j0;

    iput-object p1, p0, Lg1/I;->U:Lh1/v;

    if-eqz v0, :cond_8

    iget v6, v0, Lg1/I;->W:I

    goto :goto_5

    :cond_8
    const/4 v6, -0x1

    :goto_5
    add-int/2addr v6, v2

    iput v6, p0, Lg1/I;->W:I

    iget-object v6, p0, Lg1/I;->s0:LH0/q;

    if-eqz v6, :cond_9

    invoke-virtual {p0, v6}, Lg1/I;->a(LH0/q;)V

    :cond_9
    iput-object v3, p0, Lg1/I;->s0:LH0/q;

    invoke-virtual {p1}, Lh1/v;->getLayoutNodes()LO/y;

    move-result-object v3

    iget v6, p0, Lg1/I;->J:I

    invoke-virtual {v3, v6, p0}, LO/y;->h(ILjava/lang/Object;)V

    iget-object v3, p0, Lg1/I;->T:Lg1/I;

    if-eqz v3, :cond_a

    iget-object v3, v3, Lg1/I;->O:Lg1/I;

    if-nez v3, :cond_b

    :cond_a
    iget-object v3, p0, Lg1/I;->O:Lg1/I;

    :cond_b
    invoke-virtual {p0, v3}, Lg1/I;->d0(Lg1/I;)V

    iget-object v3, p0, Lg1/I;->O:Lg1/I;

    if-nez v3, :cond_c

    const/16 v3, 0x200

    invoke-virtual {v5, v3}, Lg1/f0;->d(I)Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-virtual {p0, p0}, Lg1/I;->d0(Lg1/I;)V

    :cond_c
    iget-boolean v3, p0, Lg1/I;->x0:Z

    if-nez v3, :cond_d

    iget-object v3, v5, Lg1/f0;->f:LH0/p;

    :goto_6
    if-eqz v3, :cond_d

    invoke-virtual {v3}, LH0/p;->a1()V

    iget-object v3, v3, LH0/p;->N:LH0/p;

    goto :goto_6

    :cond_d
    iget-object v3, p0, Lg1/I;->Q:Lo0/p;

    iget-object v3, v3, Lo0/p;->J:Ljava/lang/Object;

    check-cast v3, Lx0/b;

    iget-object v6, v3, Lx0/b;->I:[Ljava/lang/Object;

    iget v3, v3, Lx0/b;->K:I

    :goto_7
    if-ge v1, v3, :cond_e

    aget-object v7, v6, v1

    check-cast v7, Lg1/I;

    invoke-virtual {v7, p1}, Lg1/I;->b(Lh1/v;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_e
    iget-boolean v1, p0, Lg1/I;->x0:Z

    if-nez v1, :cond_f

    invoke-virtual {v5}, Lg1/f0;->e()V

    :cond_f
    invoke-virtual {p0}, Lg1/I;->D()V

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lg1/I;->D()V

    :cond_10
    iget-object v0, p0, Lg1/I;->t0:LG1/f;

    if-eqz v0, :cond_11

    invoke-virtual {v0, p1}, LG1/f;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_11
    invoke-virtual {v4}, Lg1/M;->j()V

    iget-boolean v0, p0, Lg1/I;->x0:Z

    if-nez v0, :cond_12

    const/16 v0, 0x8

    invoke-virtual {v5, v0}, Lg1/f0;->d(I)Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Lg1/I;->F()V

    :cond_12
    iget-object p1, p1, Lh1/v;->q0:LI0/d;

    if-eqz p1, :cond_13

    invoke-virtual {p0}, Lg1/I;->w()Lo1/j;

    move-result-object v0

    if-eqz v0, :cond_13

    sget-object v1, Lo1/t;->p:Lo1/w;

    iget-object v0, v0, Lo1/j;->I:LO/L;

    invoke-virtual {v0, v1}, LO/L;->b(Ljava/lang/Object;)Z

    move-result v0

    if-ne v0, v2, :cond_13

    iget v0, p0, Lg1/I;->J:I

    iget-object v1, p1, LI0/d;->h:LO/z;

    invoke-virtual {v1, v0}, LO/z;->a(I)Z

    iget v0, p0, Lg1/I;->J:I

    iget-object v1, p1, LI0/d;->a:Lh4/c;

    iget-object p1, p1, LI0/d;->c:Lh1/v;

    invoke-virtual {v1, p1, v0, v2}, Lh4/c;->p(Landroid/view/View;IZ)V

    :cond_13
    return-void
.end method

.method public final b0(LD1/c;)V
    .locals 1

    iget-object v0, p0, Lg1/I;->f0:LD1/c;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iput-object p1, p0, Lg1/I;->f0:LD1/c;

    invoke-virtual {p0}, Lg1/I;->D()V

    invoke-virtual {p0}, Lg1/I;->u()Lg1/I;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lg1/I;->B()V

    :cond_0
    invoke-virtual {p0}, Lg1/I;->C()V

    iget-object p1, p0, Lg1/I;->m0:Lg1/f0;

    iget-object p1, p1, Lg1/f0;->f:LH0/p;

    :goto_0
    if-eqz p1, :cond_1

    invoke-interface {p1}, Lg1/m;->c()V

    iget-object p1, p1, LH0/p;->N:LH0/p;

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final c()V
    .locals 4

    iget-object v0, p0, Lg1/I;->V:LG1/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, LG1/n;->c()V

    :cond_0
    iget-object v0, p0, Lg1/I;->o0:Le1/H;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {v0, v1}, Le1/H;->e(Z)V

    :cond_1
    iput-boolean v1, p0, Lg1/I;->x0:Z

    iget-object v0, p0, Lg1/I;->m0:Lg1/f0;

    iget-object v1, v0, Lg1/f0;->e:Lg1/D0;

    :goto_0
    if-eqz v1, :cond_3

    iget-boolean v2, v1, LH0/p;->V:Z

    if-eqz v2, :cond_2

    invoke-virtual {v1}, LH0/p;->f1()V

    :cond_2
    iget-object v1, v1, LH0/p;->M:LH0/p;

    goto :goto_0

    :cond_3
    iget-object v0, v0, Lg1/f0;->e:Lg1/D0;

    move-object v1, v0

    :goto_1
    if-eqz v1, :cond_5

    iget-boolean v2, v1, LH0/p;->V:Z

    if-eqz v2, :cond_4

    invoke-virtual {v1}, LH0/p;->h1()V

    :cond_4
    iget-object v1, v1, LH0/p;->M:LH0/p;

    goto :goto_1

    :cond_5
    :goto_2
    if-eqz v0, :cond_7

    iget-boolean v1, v0, LH0/p;->V:Z

    if-eqz v1, :cond_6

    invoke-virtual {v0}, LH0/p;->b1()V

    :cond_6
    iget-object v0, v0, LH0/p;->M:LH0/p;

    goto :goto_2

    :cond_7
    invoke-virtual {p0}, Lg1/I;->H()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    iput-object v0, p0, Lg1/I;->Z:Lo1/j;

    iput-boolean v1, p0, Lg1/I;->Y:Z

    :cond_8
    iget-object v0, p0, Lg1/I;->U:Lh1/v;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lh1/v;->getRectManager()Lp1/a;

    move-result-object v2

    invoke-virtual {v2, p0}, Lp1/a;->j(Lg1/I;)V

    iget-object v0, v0, Lh1/v;->q0:LI0/d;

    if-eqz v0, :cond_9

    iget v2, p0, Lg1/I;->J:I

    iget-object v3, v0, LI0/d;->h:LO/z;

    invoke-virtual {v3, v2}, LO/z;->e(I)Z

    move-result v2

    if-eqz v2, :cond_9

    iget v2, p0, Lg1/I;->J:I

    iget-object v3, v0, LI0/d;->a:Lh4/c;

    iget-object v0, v0, LI0/d;->c:Lh1/v;

    invoke-virtual {v3, v0, v2, v1}, Lh4/c;->p(Landroid/view/View;IZ)V

    :cond_9
    return-void
.end method

.method public final c0(I)V
    .locals 2

    iget v0, p0, Lg1/I;->w0:I

    if-eq v0, p1, :cond_2

    if-lez p1, :cond_0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    if-eqz v0, :cond_0

    iget v1, v0, Lg1/I;->w0:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lg1/I;->c0(I)V

    :cond_0
    if-nez p1, :cond_1

    iget v0, p0, Lg1/I;->w0:I

    if-lez v0, :cond_1

    invoke-virtual {p0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    if-eqz v0, :cond_1

    iget v1, v0, Lg1/I;->w0:I

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Lg1/I;->c0(I)V

    :cond_1
    iput p1, p0, Lg1/I;->w0:I

    :cond_2
    return-void
.end method

.method public final d()V
    .locals 6

    iget-object v0, p0, Lg1/I;->j0:Lg1/G;

    iput-object v0, p0, Lg1/I;->k0:Lg1/G;

    sget-object v0, Lg1/G;->K:Lg1/G;

    iput-object v0, p0, Lg1/I;->j0:Lg1/G;

    invoke-virtual {p0}, Lg1/I;->y()Lx0/b;

    move-result-object v0

    iget-object v1, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v0, v0, Lx0/b;->K:I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, v1, v2

    check-cast v3, Lg1/I;

    iget-object v4, v3, Lg1/I;->j0:Lg1/G;

    sget-object v5, Lg1/G;->K:Lg1/G;

    if-eq v4, v5, :cond_0

    invoke-virtual {v3}, Lg1/I;->d()V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final d0(Lg1/I;)V
    .locals 2

    iget-object v0, p0, Lg1/I;->O:Lg1/I;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    iput-object p1, p0, Lg1/I;->O:Lg1/I;

    iget-object v0, p0, Lg1/I;->n0:Lg1/M;

    if-eqz p1, :cond_1

    iget-object p1, v0, Lg1/M;->q:Lg1/W;

    if-nez p1, :cond_0

    new-instance p1, Lg1/W;

    invoke-direct {p1, v0}, Lg1/W;-><init>(Lg1/M;)V

    iput-object p1, v0, Lg1/M;->q:Lg1/W;

    :cond_0
    iget-object p1, p0, Lg1/I;->m0:Lg1/f0;

    iget-object v0, p1, Lg1/f0;->d:Lg1/j0;

    iget-object p1, p1, Lg1/f0;->c:Lg1/u;

    iget-object p1, p1, Lg1/j0;->X:Lg1/j0;

    :goto_0
    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lg1/j0;->o1()V

    iget-object v0, v0, Lg1/j0;->X:Lg1/j0;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    iput-object p1, v0, Lg1/M;->q:Lg1/W;

    const/4 p1, 0x0

    iput-boolean p1, v0, Lg1/M;->f:Z

    iput-boolean p1, v0, Lg1/M;->e:Z

    :cond_2
    invoke-virtual {p0}, Lg1/I;->D()V

    :cond_3
    return-void
.end method

.method public final e()V
    .locals 6

    iget-object v0, p0, Lg1/I;->j0:Lg1/G;

    iput-object v0, p0, Lg1/I;->k0:Lg1/G;

    sget-object v0, Lg1/G;->K:Lg1/G;

    iput-object v0, p0, Lg1/I;->j0:Lg1/G;

    invoke-virtual {p0}, Lg1/I;->y()Lx0/b;

    move-result-object v0

    iget-object v1, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v0, v0, Lx0/b;->K:I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, v1, v2

    check-cast v3, Lg1/I;

    iget-object v4, v3, Lg1/I;->j0:Lg1/G;

    sget-object v5, Lg1/G;->J:Lg1/G;

    if-ne v4, v5, :cond_0

    invoke-virtual {v3}, Lg1/I;->e()V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final e0(Le1/L;)V
    .locals 1

    iget-object v0, p0, Lg1/I;->d0:Le1/L;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iput-object p1, p0, Lg1/I;->d0:Le1/L;

    iget-object v0, p0, Lg1/I;->e0:Lo0/p;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lo0/p;->K:Ljava/lang/Object;

    check-cast v0, Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_0
    invoke-virtual {p0}, Lg1/I;->D()V

    :cond_1
    return-void
.end method

.method public final f(I)Ljava/lang/String;
    .locals 7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p1, :cond_0

    const-string v3, "  "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const-string v2, "|-"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lg1/I;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lg1/I;->y()Lx0/b;

    move-result-object v2

    iget-object v3, v2, Lx0/b;->I:[Ljava/lang/Object;

    iget v2, v2, Lx0/b;->K:I

    move v4, v1

    :goto_1
    if-ge v4, v2, :cond_1

    aget-object v5, v3, v4

    check-cast v5, Lg1/I;

    add-int/lit8 v6, p1, 0x1

    invoke-virtual {v5, v6}, Lg1/I;->f(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez p1, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string p1, "substring(...)"

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_2
    return-object v0
.end method

.method public final f0(LH0/q;)V
    .locals 2

    iget-boolean v0, p0, Lg1/I;->I:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lg1/I;->r0:LH0/q;

    sget-object v1, LH0/n;->a:LH0/n;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "Modifiers are not supported on virtual LayoutNodes"

    invoke-static {v0}, Ld1/a;->a(Ljava/lang/String;)V

    :cond_1
    :goto_0
    iget-boolean v0, p0, Lg1/I;->x0:Z

    if-eqz v0, :cond_2

    const-string v0, "modifier is updated when deactivated"

    invoke-static {v0}, Ld1/a;->a(Ljava/lang/String;)V

    :cond_2
    invoke-virtual {p0}, Lg1/I;->H()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0, p1}, Lg1/I;->a(LH0/q;)V

    iget-boolean p1, p0, Lg1/I;->Y:Z

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lg1/I;->F()V

    goto :goto_1

    :cond_3
    iput-object p1, p0, Lg1/I;->s0:LH0/q;

    :cond_4
    :goto_1
    return-void
.end method

.method public final g()V
    .locals 11

    iget-object v0, p0, Lg1/I;->U:Lh1/v;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Cannot detach node that is already detached!  Tree: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lg1/I;->u()Lg1/I;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v3, v2}, Lg1/I;->f(I)Ljava/lang/String;

    move-result-object v1

    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ld1/a;->c(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_1
    invoke-virtual {p0}, Lg1/I;->u()Lg1/I;

    move-result-object v3

    iget-object v4, p0, Lg1/I;->n0:Lg1/M;

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lg1/I;->B()V

    invoke-virtual {v3}, Lg1/I;->D()V

    iget-object v3, v4, Lg1/M;->p:Lg1/a0;

    sget-object v5, Lg1/G;->K:Lg1/G;

    iput-object v5, v3, Lg1/a0;->T:Lg1/G;

    iget-object v3, v4, Lg1/M;->q:Lg1/W;

    if-eqz v3, :cond_2

    iput-object v5, v3, Lg1/W;->R:Lg1/G;

    :cond_2
    iget-object v3, v4, Lg1/M;->p:Lg1/a0;

    iget-object v3, v3, Lg1/a0;->g0:Lg1/J;

    const/4 v5, 0x1

    iput-boolean v5, v3, Lg1/J;->b:Z

    iput-boolean v2, v3, Lg1/J;->c:Z

    iput-boolean v2, v3, Lg1/J;->e:Z

    iput-boolean v2, v3, Lg1/J;->d:Z

    iput-boolean v2, v3, Lg1/J;->f:Z

    iput-boolean v2, v3, Lg1/J;->g:Z

    iput-object v1, v3, Lg1/J;->h:Lg1/a;

    iget-object v3, v4, Lg1/M;->q:Lg1/W;

    if-eqz v3, :cond_3

    iget-object v3, v3, Lg1/W;->a0:Lg1/J;

    if-eqz v3, :cond_3

    iput-boolean v5, v3, Lg1/J;->b:Z

    iput-boolean v2, v3, Lg1/J;->c:Z

    iput-boolean v2, v3, Lg1/J;->e:Z

    iput-boolean v2, v3, Lg1/J;->d:Z

    iput-boolean v2, v3, Lg1/J;->f:Z

    iput-boolean v2, v3, Lg1/J;->g:Z

    iput-object v1, v3, Lg1/J;->h:Lg1/a;

    :cond_3
    iget-object v3, p0, Lg1/I;->m0:Lg1/f0;

    iget-object v6, v3, Lg1/f0;->d:Lg1/j0;

    iget-object v7, v3, Lg1/f0;->c:Lg1/u;

    iget-object v7, v7, Lg1/j0;->X:Lg1/j0;

    :goto_0
    invoke-static {v6, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    if-eqz v6, :cond_4

    invoke-virtual {v6}, Lg1/j0;->K1()V

    iget-object v6, v6, Lg1/j0;->X:Lg1/j0;

    goto :goto_0

    :cond_4
    iget-object v6, p0, Lg1/I;->u0:LG1/g;

    if-eqz v6, :cond_5

    invoke-virtual {v6, v0}, LG1/g;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    iget-object v6, v3, Lg1/f0;->e:Lg1/D0;

    move-object v7, v6

    :goto_1
    if-eqz v7, :cond_7

    iget-boolean v8, v7, LH0/p;->V:Z

    if-eqz v8, :cond_6

    invoke-virtual {v7}, LH0/p;->h1()V

    :cond_6
    iget-object v7, v7, LH0/p;->M:LH0/p;

    goto :goto_1

    :cond_7
    iput-boolean v5, p0, Lg1/I;->X:Z

    iget-object v7, p0, Lg1/I;->Q:Lo0/p;

    iget-object v7, v7, Lo0/p;->J:Ljava/lang/Object;

    check-cast v7, Lx0/b;

    iget-object v8, v7, Lx0/b;->I:[Ljava/lang/Object;

    iget v7, v7, Lx0/b;->K:I

    move v9, v2

    :goto_2
    if-ge v9, v7, :cond_8

    aget-object v10, v8, v9

    check-cast v10, Lg1/I;

    invoke-virtual {v10}, Lg1/I;->g()V

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_8
    iput-boolean v2, p0, Lg1/I;->X:Z

    :goto_3
    if-eqz v6, :cond_a

    iget-boolean v7, v6, LH0/p;->V:Z

    if-eqz v7, :cond_9

    invoke-virtual {v6}, LH0/p;->b1()V

    :cond_9
    iget-object v6, v6, LH0/p;->M:LH0/p;

    goto :goto_3

    :cond_a
    invoke-virtual {v0}, Lh1/v;->getLayoutNodes()LO/y;

    move-result-object v6

    iget v7, p0, Lg1/I;->J:I

    invoke-virtual {v6, v7}, LO/y;->g(I)Ljava/lang/Object;

    iget-object v6, v0, Lh1/v;->z0:Lg1/Y;

    iget-object v7, v6, Lg1/Y;->b:LB/d;

    iget-object v8, v7, LB/d;->J:Ljava/lang/Object;

    check-cast v8, LC/f;

    invoke-virtual {v8, p0}, LC/f;->s(Lg1/I;)Z

    iget-object v8, v7, LB/d;->K:Ljava/lang/Object;

    check-cast v8, LC/f;

    invoke-virtual {v8, p0}, LC/f;->s(Lg1/I;)Z

    iget-object v7, v7, LB/d;->L:Ljava/lang/Object;

    check-cast v7, LC/f;

    invoke-virtual {v7, p0}, LC/f;->s(Lg1/I;)Z

    iget-object v6, v6, Lg1/Y;->e:Lo0/p;

    iget-object v6, v6, Lo0/p;->J:Ljava/lang/Object;

    check-cast v6, Lx0/b;

    invoke-virtual {v6, p0}, Lx0/b;->k(Ljava/lang/Object;)Z

    iput-boolean v5, v0, Lh1/v;->r0:Z

    invoke-virtual {v0}, Lh1/v;->getRectManager()Lp1/a;

    move-result-object v5

    invoke-virtual {v5, p0}, Lp1/a;->j(Lg1/I;)V

    iget-object v5, v0, Lh1/v;->q0:LI0/d;

    if-eqz v5, :cond_b

    iget v6, p0, Lg1/I;->J:I

    iget-object v7, v5, LI0/d;->h:LO/z;

    invoke-virtual {v7, v6}, LO/z;->e(I)Z

    move-result v6

    if-eqz v6, :cond_b

    iget v6, p0, Lg1/I;->J:I

    iget-object v7, v5, LI0/d;->a:Lh4/c;

    iget-object v5, v5, LI0/d;->c:Lh1/v;

    invoke-virtual {v7, v5, v6, v2}, Lh4/c;->p(Landroid/view/View;IZ)V

    :cond_b
    iput-object v1, p0, Lg1/I;->U:Lh1/v;

    const-wide v5, 0x7fffffff7fffffffL

    iput-wide v5, p0, Lg1/I;->K:J

    invoke-virtual {p0, v1}, Lg1/I;->d0(Lg1/I;)V

    iput v2, p0, Lg1/I;->W:I

    iget-object v5, v4, Lg1/M;->p:Lg1/a0;

    const v6, 0x7fffffff

    iput v6, v5, Lg1/a0;->Q:I

    iput v6, v5, Lg1/a0;->P:I

    iput-boolean v2, v5, Lg1/a0;->b0:Z

    iget-object v4, v4, Lg1/M;->q:Lg1/W;

    if-eqz v4, :cond_c

    iput v6, v4, Lg1/W;->Q:I

    iput v6, v4, Lg1/W;->P:I

    sget-object v5, Lg1/T;->K:Lg1/T;

    iput-object v5, v4, Lg1/W;->Z:Lg1/T;

    :cond_c
    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Lg1/f0;->d(I)Z

    move-result v3

    if-eqz v3, :cond_d

    iget-object v3, p0, Lg1/I;->Z:Lo1/j;

    iput-object v1, p0, Lg1/I;->Z:Lo1/j;

    iput-boolean v2, p0, Lg1/I;->Y:Z

    invoke-virtual {v0}, Lh1/v;->getSemanticsOwner()Lo1/q;

    move-result-object v1

    invoke-virtual {v1, p0, v3}, Lo1/q;->b(Lg1/I;Lo1/j;)V

    invoke-virtual {v0}, Lh1/v;->z()V

    :cond_d
    return-void
.end method

.method public final g0(Lh1/O0;)V
    .locals 8

    iget-object v0, p0, Lg1/I;->h0:Lh1/O0;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    iput-object p1, p0, Lg1/I;->h0:Lh1/O0;

    iget-object p1, p0, Lg1/I;->m0:Lg1/f0;

    iget-object p1, p1, Lg1/f0;->f:LH0/p;

    iget v0, p1, LH0/p;->L:I

    const/16 v1, 0x10

    and-int/2addr v0, v1

    if-eqz v0, :cond_8

    :goto_0
    if-eqz p1, :cond_8

    iget v0, p1, LH0/p;->K:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    move-object v2, p1

    move-object v3, v0

    :goto_1
    if-eqz v2, :cond_7

    instance-of v4, v2, Lg1/x0;

    if-eqz v4, :cond_0

    check-cast v2, Lg1/x0;

    invoke-interface {v2}, Lg1/x0;->n0()V

    goto :goto_4

    :cond_0
    iget v4, v2, LH0/p;->K:I

    and-int/2addr v4, v1

    if-eqz v4, :cond_6

    instance-of v4, v2, Lg1/n;

    if-eqz v4, :cond_6

    move-object v4, v2

    check-cast v4, Lg1/n;

    iget-object v4, v4, Lg1/n;->X:LH0/p;

    const/4 v5, 0x0

    :goto_2
    const/4 v6, 0x1

    if-eqz v4, :cond_5

    iget v7, v4, LH0/p;->K:I

    and-int/2addr v7, v1

    if-eqz v7, :cond_4

    add-int/lit8 v5, v5, 0x1

    if-ne v5, v6, :cond_1

    move-object v2, v4

    goto :goto_3

    :cond_1
    if-nez v3, :cond_2

    new-instance v3, Lx0/b;

    new-array v6, v1, [LH0/p;

    invoke-direct {v3, v6}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_2
    if-eqz v2, :cond_3

    invoke-virtual {v3, v2}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v2, v0

    :cond_3
    invoke-virtual {v3, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_4
    :goto_3
    iget-object v4, v4, LH0/p;->N:LH0/p;

    goto :goto_2

    :cond_5
    if-ne v5, v6, :cond_6

    goto :goto_1

    :cond_6
    :goto_4
    invoke-static {v3}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v2

    goto :goto_1

    :cond_7
    iget v0, p1, LH0/p;->L:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_8

    iget-object p1, p1, LH0/p;->N:LH0/p;

    goto :goto_0

    :cond_8
    return-void
.end method

.method public final h()V
    .locals 3

    iget-object v0, p0, Lg1/I;->V:LG1/w;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, LG1/n;->h()V

    :cond_0
    iget-object v0, p0, Lg1/I;->o0:Le1/H;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Le1/H;->h()V

    :cond_1
    iget-object v0, p0, Lg1/I;->m0:Lg1/f0;

    iget-object v1, v0, Lg1/f0;->d:Lg1/j0;

    iget-object v0, v0, Lg1/f0;->c:Lg1/u;

    iget-object v0, v0, Lg1/j0;->X:Lg1/j0;

    :goto_0
    invoke-static {v1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lg1/j0;->F1()V

    iget-object v1, v1, Lg1/j0;->X:Lg1/j0;

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final h0()V
    .locals 6

    iget v0, p0, Lg1/I;->P:I

    if-lez v0, :cond_3

    iget-boolean v0, p0, Lg1/I;->S:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lg1/I;->S:Z

    iget-object v1, p0, Lg1/I;->R:Lx0/b;

    if-nez v1, :cond_0

    new-instance v1, Lx0/b;

    const/16 v2, 0x10

    new-array v2, v2, [Lg1/I;

    invoke-direct {v1, v2}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iput-object v1, p0, Lg1/I;->R:Lx0/b;

    :cond_0
    invoke-virtual {v1}, Lx0/b;->h()V

    iget-object v2, p0, Lg1/I;->Q:Lo0/p;

    iget-object v2, v2, Lo0/p;->J:Ljava/lang/Object;

    check-cast v2, Lx0/b;

    iget-object v3, v2, Lx0/b;->I:[Ljava/lang/Object;

    iget v2, v2, Lx0/b;->K:I

    :goto_0
    if-ge v0, v2, :cond_2

    aget-object v4, v3, v0

    check-cast v4, Lg1/I;

    iget-boolean v5, v4, Lg1/I;->I:Z

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Lg1/I;->y()Lx0/b;

    move-result-object v4

    iget v5, v1, Lx0/b;->K:I

    invoke-virtual {v1, v5, v4}, Lx0/b;->d(ILx0/b;)V

    goto :goto_1

    :cond_1
    invoke-virtual {v1, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lg1/I;->n0:Lg1/M;

    iget-object v1, v0, Lg1/M;->p:Lg1/a0;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lg1/a0;->i0:Z

    iget-object v0, v0, Lg1/M;->q:Lg1/W;

    if-eqz v0, :cond_3

    iput-boolean v2, v0, Lg1/W;->c0:Z

    :cond_3
    return-void
.end method

.method public final i(LO0/s;LR0/c;)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lg1/I;->m0:Lg1/f0;

    iget-object v0, v0, Lg1/f0;->d:Lg1/j0;

    invoke-virtual {v0, p1, p2}, Lg1/j0;->m1(LO0/s;LR0/c;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {p0, p1}, Lg1/I;->a0(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public final k()V
    .locals 3

    iget-object v0, p0, Lg1/I;->O:Lg1/I;

    const/4 v1, 0x0

    const/4 v2, 0x5

    if-eqz v0, :cond_0

    invoke-static {p0, v1, v2}, Lg1/I;->V(Lg1/I;ZI)V

    goto :goto_0

    :cond_0
    invoke-static {p0, v1, v2}, Lg1/I;->X(Lg1/I;ZI)V

    :goto_0
    iget-object v0, p0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->p:Lg1/a0;

    iget-boolean v1, v0, Lg1/a0;->R:Z

    if-eqz v1, :cond_1

    iget-wide v0, v0, Le1/X;->L:J

    new-instance v2, LD1/a;

    invoke-direct {v2, v0, v1}, LD1/a;-><init>(J)V

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_2

    iget-object v0, p0, Lg1/I;->U:Lh1/v;

    if-eqz v0, :cond_3

    iget-wide v1, v2, LD1/a;->a:J

    invoke-virtual {v0, p0, v1, v2}, Lh1/v;->t(Lg1/I;J)V

    goto :goto_2

    :cond_2
    iget-object v0, p0, Lg1/I;->U:Lh1/v;

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lh1/v;->s(Z)V

    :cond_3
    :goto_2
    return-void
.end method

.method public final l()Ljava/util/List;
    .locals 10

    iget-object v0, p0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->q:Lg1/W;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v1, v0, Lg1/W;->N:Lg1/M;

    iget-object v2, v1, Lg1/M;->a:Lg1/I;

    invoke-virtual {v2}, Lg1/I;->n()Ljava/util/List;

    iget-boolean v2, v0, Lg1/W;->c0:Z

    iget-object v3, v0, Lg1/W;->b0:Lx0/b;

    if-nez v2, :cond_0

    invoke-virtual {v3}, Lx0/b;->g()Ljava/util/List;

    move-result-object v0

    goto :goto_2

    :cond_0
    iget-object v1, v1, Lg1/M;->a:Lg1/I;

    invoke-virtual {v1}, Lg1/I;->y()Lx0/b;

    move-result-object v2

    iget-object v4, v2, Lx0/b;->I:[Ljava/lang/Object;

    iget v2, v2, Lx0/b;->K:I

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v2, :cond_2

    aget-object v7, v4, v6

    check-cast v7, Lg1/I;

    iget v8, v3, Lx0/b;->K:I

    if-gt v8, v6, :cond_1

    iget-object v7, v7, Lg1/I;->n0:Lg1/M;

    iget-object v7, v7, Lg1/M;->q:Lg1/W;

    invoke-static {v7}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v3, v7}, Lx0/b;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    iget-object v7, v7, Lg1/I;->n0:Lg1/M;

    iget-object v7, v7, Lg1/M;->q:Lg1/W;

    invoke-static {v7}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v8, v3, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v9, v8, v6

    aput-object v7, v8, v6

    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Lg1/I;->n()Ljava/util/List;

    move-result-object v1

    check-cast v1, LO/F;

    iget-object v1, v1, LO/F;->J:Ljava/lang/Object;

    check-cast v1, Lx0/b;

    iget v1, v1, Lx0/b;->K:I

    iget v2, v3, Lx0/b;->K:I

    invoke-virtual {v3, v1, v2}, Lx0/b;->m(II)V

    iput-boolean v5, v0, Lg1/W;->c0:Z

    invoke-virtual {v3}, Lx0/b;->g()Ljava/util/List;

    move-result-object v0

    :goto_2
    return-object v0
.end method

.method public final m()Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->p:Lg1/a0;

    invoke-virtual {v0}, Lg1/a0;->P0()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final n()Ljava/util/List;
    .locals 1

    invoke-virtual {p0}, Lg1/I;->y()Lx0/b;

    move-result-object v0

    invoke-virtual {v0}, Lx0/b;->g()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final o()Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lg1/I;->Q:Lo0/p;

    iget-object v0, v0, Lo0/p;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    invoke-virtual {v0}, Lx0/b;->g()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final p()Z
    .locals 1

    iget-object v0, p0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->p:Lg1/a0;

    iget-boolean v0, v0, Lg1/a0;->e0:Z

    return v0
.end method

.method public final q()Z
    .locals 1

    iget-object v0, p0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->p:Lg1/a0;

    iget-boolean v0, v0, Lg1/a0;->d0:Z

    return v0
.end method

.method public final r()Lg1/G;
    .locals 1

    iget-object v0, p0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->p:Lg1/a0;

    iget-object v0, v0, Lg1/a0;->T:Lg1/G;

    return-object v0
.end method

.method public final r0()Z
    .locals 1

    invoke-virtual {p0}, Lg1/I;->H()Z

    move-result v0

    return v0
.end method

.method public final s()Lg1/G;
    .locals 1

    iget-object v0, p0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->q:Lg1/W;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lg1/W;->R:Lg1/G;

    if-nez v0, :cond_1

    :cond_0
    sget-object v0, Lg1/G;->K:Lg1/G;

    :cond_1
    return-object v0
.end method

.method public final t()Lo0/p;
    .locals 2

    iget-object v0, p0, Lg1/I;->e0:Lo0/p;

    if-nez v0, :cond_0

    new-instance v0, Lo0/p;

    iget-object v1, p0, Lg1/I;->d0:Le1/L;

    invoke-direct {v0, p0, v1}, Lo0/p;-><init>(Lg1/I;Le1/L;)V

    iput-object v0, p0, Lg1/I;->e0:Lo0/p;

    :cond_0
    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lh1/J;->t(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " children: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lg1/I;->n()Ljava/util/List;

    move-result-object v1

    check-cast v1, LO/F;

    iget-object v1, v1, LO/F;->J:Ljava/lang/Object;

    check-cast v1, Lx0/b;

    iget v1, v1, Lx0/b;->K:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " measurePolicy: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lg1/I;->d0:Le1/L;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " deactivated: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lg1/I;->x0:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final u()Lg1/I;
    .locals 3

    iget-object v0, p0, Lg1/I;->T:Lg1/I;

    :goto_0
    if-eqz v0, :cond_0

    iget-boolean v1, v0, Lg1/I;->I:Z

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    iget-object v0, v0, Lg1/I;->T:Lg1/I;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public final v()I
    .locals 1

    iget-object v0, p0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->p:Lg1/a0;

    iget v0, v0, Lg1/a0;->Q:I

    return v0
.end method

.method public final w()Lo1/j;
    .locals 2

    invoke-virtual {p0}, Lg1/I;->H()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lg1/I;->x0:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lg1/I;->m0:Lg1/f0;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lg1/f0;->d(I)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lg1/I;->Z:Lo1/j;

    return-object v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final x()Lx0/b;
    .locals 5

    iget-boolean v0, p0, Lg1/I;->c0:Z

    iget-object v1, p0, Lg1/I;->b0:Lx0/b;

    if-eqz v0, :cond_0

    invoke-virtual {v1}, Lx0/b;->h()V

    invoke-virtual {p0}, Lg1/I;->y()Lx0/b;

    move-result-object v0

    iget v2, v1, Lx0/b;->K:I

    invoke-virtual {v1, v2, v0}, Lx0/b;->d(ILx0/b;)V

    sget-object v0, Lg1/I;->A0:LR1/b;

    iget-object v2, v1, Lx0/b;->I:[Ljava/lang/Object;

    iget v3, v1, Lx0/b;->K:I

    const/4 v4, 0x0

    invoke-static {v2, v0, v4, v3}, Ly4/k;->r([Ljava/lang/Object;Ljava/util/Comparator;II)V

    iput-boolean v4, p0, Lg1/I;->c0:Z

    :cond_0
    return-object v1
.end method

.method public final y()Lx0/b;
    .locals 1

    invoke-virtual {p0}, Lg1/I;->h0()V

    iget v0, p0, Lg1/I;->P:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lg1/I;->Q:Lo0/p;

    iget-object v0, v0, Lo0/p;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lg1/I;->R:Lx0/b;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    :goto_0
    return-object v0
.end method

.method public final z(JLg1/s;IZ)V
    .locals 10

    iget-object v0, p0, Lg1/I;->m0:Lg1/f0;

    iget-object v1, v0, Lg1/f0;->d:Lg1/j0;

    sget-object v2, Lg1/j0;->s0:LO0/M;

    const/4 v2, 0x1

    invoke-virtual {v1, p1, p2, v2}, Lg1/j0;->q1(JZ)J

    move-result-wide v5

    iget-object v3, v0, Lg1/f0;->d:Lg1/j0;

    sget-object v4, Lg1/j0;->v0:Lg1/d;

    move-object v7, p3

    move v8, p4

    move v9, p5

    invoke-virtual/range {v3 .. v9}, Lg1/j0;->y1(Lg1/d;JLg1/s;IZ)V

    return-void
.end method
