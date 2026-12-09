.class public final synthetic LP2/N;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:Ljava/lang/String;

.field public final synthetic J:LY2/h;

.field public final synthetic K:LL2/j;

.field public final synthetic L:LU4/w;

.field public final synthetic M:LK4/c;

.field public final synthetic N:I

.field public final synthetic O:LF0/v;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;LY2/h;LL2/j;LU4/w;LK4/c;ILF0/v;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/N;->I:Ljava/lang/String;

    iput-object p2, p0, LP2/N;->J:LY2/h;

    iput-object p3, p0, LP2/N;->K:LL2/j;

    iput-object p4, p0, LP2/N;->L:LU4/w;

    iput-object p5, p0, LP2/N;->M:LK4/c;

    iput p6, p0, LP2/N;->N:I

    iput-object p7, p0, LP2/N;->O:LF0/v;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    check-cast p1, LQ/x;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Integer;

    const-string p3, "$this$AnimatedVisibility"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p1, LH0/n;->a:LH0/n;

    sget-object p3, LY/i;->c:LY/d;

    sget-object v0, LH0/c;->U:LH0/f;

    const/4 v1, 0x0

    invoke-static {p3, v0, p2, v1}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object p3

    iget-wide v0, p2, Lv0/r;->T:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    invoke-virtual {p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v1

    invoke-static {p1, p2}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v3, Lg1/k;->f:Lg1/j;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lg1/j;->b:Lg1/i;

    invoke-virtual {p2}, Lv0/r;->d0()V

    iget-boolean v4, p2, Lv0/r;->S:Z

    if-eqz v4, :cond_0

    invoke-virtual {p2, v3}, Lv0/r;->k(LK4/a;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lv0/r;->n0()V

    :goto_0
    sget-object v3, Lg1/j;->f:Lg1/h;

    invoke-static {v3, p3, p2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object p3, Lg1/j;->e:Lg1/h;

    invoke-static {p3, v1, p2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object p3, Lg1/j;->g:Lg1/h;

    iget-boolean v1, p2, Lv0/r;->S:Z

    if-nez v1, :cond_1

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    invoke-static {v0, p2, v0, p3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_2
    sget-object p3, Lg1/j;->d:Lg1/h;

    invoke-static {p3, v2, p2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object p3, p0, LP2/N;->J:LY2/h;

    sget-object v0, LJ2/e;->a:LJ2/e;

    iget v0, p3, LY2/h;->b:F

    invoke-static {v0}, LJ2/e;->b(F)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00d7 "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p3, LY2/h;->c:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, LP2/N;->K:LL2/j;

    invoke-virtual {p2, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    iget-object v5, p0, LP2/N;->L:LU4/w;

    invoke-virtual {p2, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p2, p3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    iget-object v8, p0, LP2/N;->M:LK4/c;

    invoke-virtual {p2, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    iget v9, p0, LP2/N;->N:I

    invoke-virtual {p2, v9}, Lv0/r;->d(I)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_3

    sget-object v0, Lv0/n;->a:Lv0/U;

    if-ne v1, v0, :cond_4

    :cond_3
    new-instance v1, LP2/Q;

    iget-object v6, p0, LP2/N;->O:LF0/v;

    move-object v3, v1

    move-object v7, p3

    invoke-direct/range {v3 .. v9}, LP2/Q;-><init>(LL2/j;LU4/w;LF0/v;LY2/h;LK4/c;I)V

    invoke-virtual {p2, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    move-object v3, v1

    check-cast v3, LK4/a;

    const/4 v5, 0x0

    iget-object v0, p0, LP2/N;->I:Ljava/lang/String;

    iget-boolean v1, p3, LY2/h;->d:Z

    move-object v4, p2

    invoke-static/range {v0 .. v5}, LP2/i0;->d(Ljava/lang/String;ZLjava/lang/String;LK4/a;Lv0/r;I)V

    const/16 p3, 0x1b

    int-to-float p3, p3

    invoke-static {p1, p3}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object p1

    invoke-static {p1, p2}, LY/c;->d(LH0/q;Lv0/r;)V

    const/4 p1, 0x1

    invoke-virtual {p2, p1}, Lv0/r;->p(Z)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
