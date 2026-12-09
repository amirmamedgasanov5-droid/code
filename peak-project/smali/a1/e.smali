.class public abstract La1/e;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/G0;
.implements Lg1/x0;
.implements Lg1/l;


# instance fields
.field public W:Lg1/o;

.field public X:La1/a;

.field public Y:Z

.field public Z:Z


# direct methods
.method public constructor <init>(La1/a;ZLg1/o;)V
    .locals 0

    invoke-direct {p0}, LH0/p;-><init>()V

    iput-object p3, p0, La1/e;->W:Lg1/o;

    iput-object p1, p0, La1/e;->X:La1/a;

    iput-boolean p2, p0, La1/e;->Y:Z

    return-void
.end method


# virtual methods
.method public final P0(La1/j;La1/k;J)V
    .locals 1

    sget-object p3, La1/k;->J:La1/k;

    if-ne p2, p3, :cond_2

    iget-object p2, p1, La1/j;->a:Ljava/lang/Object;

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result p3

    const/4 p4, 0x0

    :goto_0
    if-ge p4, p3, :cond_2

    invoke-interface {p2, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La1/r;

    iget v0, v0, La1/r;->i:I

    invoke-virtual {p0, v0}, La1/e;->n1(I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget p2, p1, La1/j;->e:I

    const/4 p3, 0x4

    invoke-static {p2, p3}, La1/q;->d(II)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, La1/e;->Z:Z

    invoke-virtual {p0}, La1/e;->m1()V

    goto :goto_1

    :cond_0
    iget p1, p1, La1/j;->e:I

    const/4 p2, 0x5

    invoke-static {p1, p2}, La1/q;->d(II)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, La1/e;->o1()V

    goto :goto_1

    :cond_1
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public final X()J
    .locals 5

    iget-object v0, p0, La1/e;->W:Lg1/o;

    if-eqz v0, :cond_0

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v1

    iget-object v1, v1, Lg1/I;->f0:LD1/c;

    sget v2, Lg1/E0;->b:I

    iget v2, v0, Lg1/o;->a:F

    invoke-interface {v1, v2}, LD1/c;->A(F)I

    move-result v2

    iget v3, v0, Lg1/o;->b:F

    invoke-interface {v1, v3}, LD1/c;->A(F)I

    move-result v3

    iget v4, v0, Lg1/o;->c:F

    invoke-interface {v1, v4}, LD1/c;->A(F)I

    move-result v4

    iget v0, v0, Lg1/o;->d:F

    invoke-interface {v1, v0}, LD1/c;->A(F)I

    move-result v0

    invoke-static {v2, v3, v4, v0}, Lg1/d;->c(IIII)J

    move-result-wide v0

    goto :goto_0

    :cond_0
    sget-wide v0, Lg1/E0;->a:J

    :goto_0
    return-wide v0
.end method

.method public final d1()V
    .locals 0

    invoke-virtual {p0}, La1/e;->o1()V

    return-void
.end method

.method public final k1()V
    .locals 3

    new-instance v0, Lkotlin/jvm/internal/u;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, LZ0/h;

    const/4 v2, 0x3

    invoke-direct {v1, v0, v2}, LZ0/h;-><init>(Lkotlin/jvm/internal/u;I)V

    invoke-static {p0, v1}, Lg1/f;->C(Lg1/G0;LK4/c;)V

    iget-object v0, v0, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v0, La1/e;

    if-eqz v0, :cond_0

    iget-object v0, v0, La1/e;->X:La1/a;

    if-nez v0, :cond_1

    :cond_0
    iget-object v0, p0, La1/e;->X:La1/a;

    :cond_1
    invoke-virtual {p0, v0}, La1/e;->l1(La1/o;)V

    return-void
.end method

.method public abstract l1(La1/o;)V
.end method

.method public final m1()V
    .locals 3

    new-instance v0, Lkotlin/jvm/internal/q;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x1

    iput-boolean v1, v0, Lkotlin/jvm/internal/q;->I:Z

    iget-boolean v1, p0, La1/e;->Y:Z

    if-nez v1, :cond_0

    new-instance v1, LG1/e;

    const/16 v2, 0xd

    invoke-direct {v1, v2, v0}, LG1/e;-><init>(ILjava/lang/Object;)V

    invoke-static {p0, v1}, Lg1/f;->D(Lg1/G0;LK4/c;)V

    :cond_0
    iget-boolean v0, v0, Lkotlin/jvm/internal/q;->I:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, La1/e;->k1()V

    :cond_1
    return-void
.end method

.method public abstract n1(I)Z
.end method

.method public final o1()V
    .locals 3

    iget-boolean v0, p0, La1/e;->Z:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput-boolean v0, p0, La1/e;->Z:Z

    iget-boolean v0, p0, LH0/p;->V:Z

    if-eqz v0, :cond_1

    new-instance v0, Lkotlin/jvm/internal/u;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, LZ0/h;

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, LZ0/h;-><init>(Lkotlin/jvm/internal/u;I)V

    invoke-static {p0, v1}, Lg1/f;->C(Lg1/G0;LK4/c;)V

    iget-object v0, v0, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v0, La1/e;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, La1/e;->k1()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, La1/e;->l1(La1/o;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final p1(Z)V
    .locals 2

    iget-boolean v0, p0, La1/e;->Y:Z

    if-eq v0, p1, :cond_3

    iput-boolean p1, p0, La1/e;->Y:Z

    if-eqz p1, :cond_0

    iget-boolean p1, p0, La1/e;->Z:Z

    if-eqz p1, :cond_3

    invoke-virtual {p0}, La1/e;->k1()V

    goto :goto_1

    :cond_0
    iget-boolean v0, p0, La1/e;->Z:Z

    if-eqz v0, :cond_3

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    if-nez p1, :cond_2

    new-instance p1, Lkotlin/jvm/internal/u;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    new-instance v0, LZ0/h;

    const/4 v1, 0x2

    invoke-direct {v0, p1, v1}, LZ0/h;-><init>(Lkotlin/jvm/internal/u;I)V

    invoke-static {p0, v0}, Lg1/f;->D(Lg1/G0;LK4/c;)V

    iget-object p1, p1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast p1, La1/e;

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    move-object p1, p0

    :goto_0
    invoke-virtual {p1}, La1/e;->k1()V

    :cond_3
    :goto_1
    return-void
.end method

.method public final v0()V
    .locals 0

    invoke-virtual {p0}, La1/e;->o1()V

    return-void
.end method
