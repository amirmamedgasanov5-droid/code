.class public final synthetic LP2/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/g;


# instance fields
.field public final synthetic I:LL2/f;

.field public final synthetic J:LP2/F;

.field public final synthetic K:LP2/G;

.field public final synthetic L:LK4/c;


# direct methods
.method public synthetic constructor <init>(LL2/f;LP2/F;LP2/G;LK4/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/o;->I:LL2/f;

    iput-object p2, p0, LP2/o;->J:LP2/F;

    iput-object p3, p0, LP2/o;->K:LP2/G;

    iput-object p4, p0, LP2/o;->L:LK4/c;

    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    check-cast p1, LQ/l;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    check-cast p3, Lv0/r;

    check-cast p4, Ljava/lang/Integer;

    const-string p4, "$this$AnimatedContent"

    invoke-static {p1, p4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p1, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    sget-object p4, LH0/c;->I:LH0/h;

    const/4 v6, 0x0

    invoke-static {p4, v6}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object p4

    iget-wide v0, p3, Lv0/r;->T:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    invoke-virtual {p3}, Lv0/r;->l()Lv0/l0;

    move-result-object v1

    invoke-static {p1, p3}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object p1

    sget-object v2, Lg1/k;->f:Lg1/j;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lg1/j;->b:Lg1/i;

    invoke-virtual {p3}, Lv0/r;->d0()V

    iget-boolean v3, p3, Lv0/r;->S:Z

    if-eqz v3, :cond_0

    invoke-virtual {p3, v2}, Lv0/r;->k(LK4/a;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Lv0/r;->n0()V

    :goto_0
    sget-object v2, Lg1/j;->f:Lg1/h;

    invoke-static {v2, p4, p3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object p4, Lg1/j;->e:Lg1/h;

    invoke-static {p4, v1, p3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object p4, Lg1/j;->g:Lg1/h;

    iget-boolean v1, p3, Lv0/r;->S:Z

    if-nez v1, :cond_1

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    invoke-static {v0, p3, v0, p4}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_2
    sget-object p4, Lg1/j;->d:Lg1/h;

    invoke-static {p4, p1, p3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object v1, p0, LP2/o;->J:LP2/F;

    iget-object v0, p0, LP2/o;->I:LL2/f;

    if-nez p2, :cond_3

    const p1, -0x74bb3a85

    invoke-virtual {p3, p1}, Lv0/r;->Z(I)V

    iget-object v2, p0, LP2/o;->K:LP2/G;

    iget-object v3, p0, LP2/o;->L:LK4/c;

    const/16 v5, 0x40

    move-object v4, p3

    invoke-static/range {v0 .. v5}, LP2/E;->g(LL2/f;LP2/F;LP2/G;LK4/c;Lv0/r;I)V

    invoke-virtual {p3, v6}, Lv0/r;->p(Z)V

    goto :goto_1

    :cond_3
    const p1, -0x74b9e050

    invoke-virtual {p3, p1}, Lv0/r;->Z(I)V

    const/16 p1, 0x40

    invoke-static {v0, v1, p3, p1}, LP2/E;->c(LL2/f;LP2/F;Lv0/r;I)V

    invoke-virtual {p3, v6}, Lv0/r;->p(Z)V

    :goto_1
    const/4 p1, 0x1

    invoke-virtual {p3, p1}, Lv0/r;->p(Z)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
