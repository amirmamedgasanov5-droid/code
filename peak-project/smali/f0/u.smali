.class public final Lf0/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Lq0/Z;

.field public final synthetic J:Lf0/T;

.field public final synthetic K:Z

.field public final synthetic L:Z

.field public final synthetic M:LK4/c;

.field public final synthetic N:Lw1/u;

.field public final synthetic O:LV1/g;

.field public final synthetic P:LD1/c;

.field public final synthetic Q:I


# direct methods
.method public constructor <init>(Lq0/Z;Lf0/T;ZZLK4/c;Lw1/u;LV1/g;LD1/c;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf0/u;->I:Lq0/Z;

    iput-object p2, p0, Lf0/u;->J:Lf0/T;

    iput-boolean p3, p0, Lf0/u;->K:Z

    iput-boolean p4, p0, Lf0/u;->L:Z

    iput-object p5, p0, Lf0/u;->M:LK4/c;

    iput-object p6, p0, Lf0/u;->N:Lw1/u;

    iput-object p7, p0, Lf0/u;->O:LV1/g;

    iput-object p8, p0, Lf0/u;->P:LD1/c;

    iput p9, p0, Lf0/u;->Q:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    and-int/lit8 v0, p2, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    and-int/2addr p2, v2

    invoke-virtual {p1, p2, v0}, Lv0/r;->R(IZ)Z

    move-result p2

    if-eqz p2, :cond_6

    new-instance p2, Lf0/t;

    iget-object v7, p0, Lf0/u;->N:Lw1/u;

    iget-object v0, p0, Lf0/u;->J:Lf0/T;

    iget-object v9, p0, Lf0/u;->P:LD1/c;

    iget v10, p0, Lf0/u;->Q:I

    iget-object v6, p0, Lf0/u;->M:LK4/c;

    iget-object v8, p0, Lf0/u;->O:LV1/g;

    move-object v4, p2

    move-object v5, v0

    invoke-direct/range {v4 .. v10}, Lf0/t;-><init>(Lf0/T;LK4/c;Lw1/u;LV1/g;LD1/c;I)V

    sget-object v1, LH0/n;->a:LH0/n;

    iget-wide v4, p1, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual {p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v1, p1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lg1/j;->b:Lg1/i;

    invoke-virtual {p1}, Lv0/r;->d0()V

    iget-boolean v7, p1, Lv0/r;->S:Z

    if-eqz v7, :cond_1

    invoke-virtual {p1, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lv0/r;->n0()V

    :goto_1
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, p2, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object p2, Lg1/j;->e:Lg1/h;

    invoke-static {p2, v5, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object p2, Lg1/j;->g:Lg1/h;

    iget-boolean v5, p1, Lv0/r;->S:Z

    if-nez v5, :cond_2

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    :cond_2
    invoke-static {v4, p1, v4, p2}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_3
    sget-object p2, Lg1/j;->d:Lg1/h;

    invoke-static {p2, v1, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual {p1, v2}, Lv0/r;->p(Z)V

    invoke-virtual {v0}, Lf0/T;->a()Lf0/G;

    move-result-object p2

    sget-object v1, Lf0/G;->I:Lf0/G;

    iget-boolean v4, p0, Lf0/u;->K:Z

    if-eq p2, v1, :cond_4

    invoke-virtual {v0}, Lf0/T;->c()Le1/v;

    move-result-object p2

    if-eqz p2, :cond_4

    invoke-virtual {v0}, Lf0/T;->c()Le1/v;

    move-result-object p2

    invoke-static {p2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {p2}, Le1/v;->T()Z

    move-result p2

    if-eqz p2, :cond_4

    if-eqz v4, :cond_4

    goto :goto_2

    :cond_4
    move v2, v3

    :goto_2
    iget-object p2, p0, Lf0/u;->I:Lq0/Z;

    invoke-static {p2, v2, p1, v3}, Lf0/O;->f(Lq0/Z;ZLv0/r;I)V

    invoke-virtual {v0}, Lf0/T;->a()Lf0/G;

    move-result-object v0

    sget-object v1, Lf0/G;->K:Lf0/G;

    if-ne v0, v1, :cond_5

    iget-boolean v0, p0, Lf0/u;->L:Z

    if-nez v0, :cond_5

    if-eqz v4, :cond_5

    const v0, -0x2a98f0d6

    invoke-virtual {p1, v0}, Lv0/r;->Z(I)V

    invoke-static {p2, p1, v3}, Lf0/O;->g(Lq0/Z;Lv0/r;I)V

    invoke-virtual {p1, v3}, Lv0/r;->p(Z)V

    goto :goto_3

    :cond_5
    const p2, -0x2a97c486

    invoke-virtual {p1, p2}, Lv0/r;->Z(I)V

    invoke-virtual {p1, v3}, Lv0/r;->p(Z)V

    goto :goto_3

    :cond_6
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
