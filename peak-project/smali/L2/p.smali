.class public final synthetic LL2/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:F


# direct methods
.method public synthetic constructor <init>(IF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, LL2/p;->I:I

    iput p2, p0, LL2/p;->J:F

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    check-cast p1, LH0/q;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Integer;

    const-string p3, "$this$composed"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const p3, -0x42e767a9

    invoke-virtual {p2, p3}, Lv0/r;->Z(I)V

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p3

    sget-object v0, Lv0/n;->a:Lv0/U;

    if-ne p3, v0, :cond_0

    const/4 p3, 0x0

    invoke-static {p3}, LR/d;->a(F)LR/c;

    move-result-object p3

    invoke-virtual {p2, p3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_0
    check-cast p3, LR/c;

    sget-object v1, Lx4/n;->a:Lx4/n;

    iget v2, p0, LL2/p;->I:I

    invoke-virtual {p2, v2}, Lv0/r;->d(I)Z

    move-result v3

    invoke-virtual {p2, p3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v3, v4

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_1

    if-ne v4, v0, :cond_2

    :cond_1
    new-instance v4, LL2/q;

    const/4 v3, 0x0

    invoke-direct {v4, v2, v3, p3}, LL2/q;-><init>(ILB4/d;LR/c;)V

    invoke-virtual {p2, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2
    check-cast v4, LK4/e;

    invoke-static {v4, v1, p2}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {p2, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LD1/c;

    iget v2, p0, LL2/p;->J:F

    invoke-interface {v1, v2}, LD1/c;->o0(F)F

    move-result v1

    invoke-virtual {p2, p3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {p2, v1}, Lv0/r;->c(F)Z

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_3

    if-ne v3, v0, :cond_4

    :cond_3
    new-instance v3, LL2/l;

    const/4 v0, 0x0

    invoke-direct {v3, p3, v1, v0}, LL2/l;-><init>(LR/c;FI)V

    invoke-virtual {p2, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    check-cast v3, LK4/c;

    invoke-static {p1, v3}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object p1

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Lv0/r;->p(Z)V

    return-object p1
.end method
