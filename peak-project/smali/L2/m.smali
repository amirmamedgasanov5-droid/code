.class public final synthetic LL2/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:Z

.field public final synthetic J:LL2/g;

.field public final synthetic K:LK4/a;


# direct methods
.method public synthetic constructor <init>(ZLL2/g;LK4/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, LL2/m;->I:Z

    iput-object p2, p0, LL2/m;->J:LL2/g;

    iput-object p3, p0, LL2/m;->K:LK4/a;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    check-cast p1, LH0/q;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Integer;

    const-string p3, "$this$composed"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const p3, -0x68e593c5

    invoke-virtual {p2, p3}, Lv0/r;->Z(I)V

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p3

    sget-object v0, Lv0/n;->a:Lv0/U;

    if-ne p3, v0, :cond_0

    new-instance p3, LW/i;

    invoke-direct {p3}, LW/i;-><init>()V

    invoke-virtual {p2, p3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_0
    move-object v2, p3

    check-cast v2, LW/i;

    invoke-static {p2}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object p3

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_1

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v1

    invoke-virtual {p2, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast v1, Lv0/Y;

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    if-ne v3, v0, :cond_2

    new-instance v3, LW/o;

    invoke-direct {v3, v2, v1, v4}, LW/o;-><init>(LW/i;Lv0/Y;LB4/d;)V

    invoke-virtual {p2, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2
    check-cast v3, LK4/e;

    invoke-static {v3, v2, p2}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz v3, :cond_3

    const v3, 0x3f75c28f    # 0.96f

    goto :goto_0

    :cond_3
    move v3, v5

    :goto_0
    const/high16 v6, 0x442f0000    # 700.0f

    const/4 v7, 0x4

    const v8, 0x3f333333    # 0.7f

    invoke-static {v8, v6, v4, v7}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v6

    const/16 v7, 0xc30

    const-string v8, "pressScale"

    invoke-static {v3, v6, v8, p2, v7}, LR/g;->b(FLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v3

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_4

    const/high16 v5, 0x3f400000    # 0.75f

    :cond_4
    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_5

    const/16 v1, 0x32

    goto :goto_1

    :cond_5
    const/16 v1, 0xc8

    :goto_1
    const/4 v8, 0x0

    const/4 v6, 0x6

    invoke-static {v1, v8, v4, v6}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v1

    const/16 v4, 0xc00

    const-string v6, "pressAlpha"

    invoke-static {v5, v1, v6, p2, v4}, LR/g;->b(FLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v1

    invoke-virtual {p2, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {p2, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v4, v5

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_6

    if-ne v5, v0, :cond_7

    :cond_6
    new-instance v5, LL2/n;

    const/4 v4, 0x0

    invoke-direct {v5, v3, v4, v1}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p2, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v5, LK4/c;

    invoke-static {p1, v5}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v1

    new-instance v5, Lo1/g;

    invoke-direct {v5, v8}, Lo1/g;-><init>(I)V

    invoke-virtual {p2, p3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result p1

    iget-object v3, p0, LL2/m;->J:LL2/g;

    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    invoke-virtual {p2, v4}, Lv0/r;->d(I)Z

    move-result v4

    or-int/2addr p1, v4

    iget-object v4, p0, LL2/m;->K:LK4/a;

    invoke-virtual {p2, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr p1, v6

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez p1, :cond_8

    if-ne v6, v0, :cond_9

    :cond_8
    new-instance v6, LL2/o;

    const/4 p1, 0x0

    invoke-direct {v6, p3, v3, v4, p1}, LL2/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p2, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v6, LK4/a;

    const/4 v3, 0x0

    iget-boolean v4, p0, LL2/m;->I:Z

    const/16 v7, 0x8

    invoke-static/range {v1 .. v7}, Landroidx/compose/foundation/a;->c(LH0/q;LW/i;LT/b0;ZLo1/g;LK4/a;I)LH0/q;

    move-result-object p1

    invoke-virtual {p2, v8}, Lv0/r;->p(Z)V

    return-object p1
.end method
