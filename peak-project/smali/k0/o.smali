.class public final Lk0/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LH0/q;

.field public final synthetic J:Lv0/Y;

.field public final synthetic K:LD0/g;

.field public final synthetic L:Lm0/c;

.field public final synthetic M:LK4/a;


# direct methods
.method public constructor <init>(LH0/q;Lv0/Y;LD0/g;Lm0/c;LK4/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk0/o;->I:LH0/q;

    iput-object p2, p0, Lk0/o;->J:Lv0/Y;

    iput-object p3, p0, Lk0/o;->K:LD0/g;

    iput-object p4, p0, Lk0/o;->L:Lm0/c;

    iput-object p5, p0, Lk0/o;->M:LK4/a;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    and-int/lit8 v0, p2, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    and-int/2addr p2, v3

    invoke-virtual {p1, p2, v0}, Lv0/r;->R(IZ)Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p2

    sget-object v0, Lv0/n;->a:Lv0/U;

    if-ne p2, v0, :cond_1

    new-instance p2, LI2/h;

    iget-object v0, p0, Lk0/o;->J:Lv0/Y;

    const/16 v1, 0x16

    invoke-direct {p2, v0, v1}, LI2/h;-><init>(Lv0/Y;I)V

    invoke-virtual {p1, p2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast p2, LK4/c;

    iget-object v0, p0, Lk0/o;->I:LH0/q;

    invoke-static {v0, p2}, Landroidx/compose/ui/layout/a;->c(LH0/q;LK4/c;)LH0/q;

    move-result-object p2

    sget-object v0, LH0/c;->I:LH0/h;

    invoke-static {v0, v3}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v0

    iget-wide v4, p1, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    invoke-virtual {p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {p2, p1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object p2

    sget-object v5, Lg1/k;->f:Lg1/j;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lg1/j;->b:Lg1/i;

    invoke-virtual {p1}, Lv0/r;->d0()V

    iget-boolean v6, p1, Lv0/r;->S:Z

    if-eqz v6, :cond_2

    invoke-virtual {p1, v5}, Lv0/r;->k(LK4/a;)V

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Lv0/r;->n0()V

    :goto_1
    sget-object v5, Lg1/j;->f:Lg1/h;

    invoke-static {v5, v0, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Lg1/j;->e:Lg1/h;

    invoke-static {v0, v4, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Lg1/j;->g:Lg1/h;

    iget-boolean v4, p1, Lv0/r;->S:Z

    if-nez v4, :cond_3

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    :cond_3
    invoke-static {v1, p1, v1, v0}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_4
    sget-object v0, Lg1/j;->d:Lg1/h;

    invoke-static {v0, p2, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iget-object v0, p0, Lk0/o;->K:LD0/g;

    invoke-virtual {v0, p1, p2}, LD0/g;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, Lk0/o;->M:LK4/a;

    const/4 v0, 0x6

    iget-object v1, p0, Lk0/o;->L:Lm0/c;

    invoke-virtual {v1, p2, p1, v0}, Lm0/c;->b(LK4/a;Lv0/r;I)V

    invoke-virtual {p1, v3}, Lv0/r;->p(Z)V

    goto :goto_2

    :cond_5
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
