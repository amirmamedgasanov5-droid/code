.class public final Lh1/e1;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lh1/f1;

.field public final synthetic K:LD0/g;


# direct methods
.method public synthetic constructor <init>(Lh1/f1;LD0/g;I)V
    .locals 0

    iput p3, p0, Lh1/e1;->I:I

    iput-object p1, p0, Lh1/e1;->J:Lh1/f1;

    iput-object p2, p0, Lh1/e1;->K:LD0/g;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    iget v0, p0, Lh1/e1;->I:I

    packed-switch v0, :pswitch_data_0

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

    if-eqz p2, :cond_f

    iget-object p2, p0, Lh1/e1;->J:Lh1/f1;

    iget-object v0, p2, Lh1/f1;->I:Lh1/v;

    const v1, 0x7f090071

    invoke-virtual {v0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v4, v0, Ljava/util/Set;

    if-eqz v4, :cond_2

    instance-of v4, v0, LL4/a;

    if-eqz v4, :cond_1

    instance-of v4, v0, LL4/f;

    if-eqz v4, :cond_2

    :cond_1
    move v3, v2

    :cond_2
    const/4 v4, 0x0

    if-eqz v3, :cond_3

    check-cast v0, Ljava/util/Set;

    goto :goto_1

    :cond_3
    move-object v0, v4

    :goto_1
    iget-object v3, p2, Lh1/f1;->I:Lh1/v;

    if-nez v0, :cond_8

    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v5, v0, Landroid/view/View;

    if-eqz v5, :cond_4

    check-cast v0, Landroid/view/View;

    goto :goto_2

    :cond_4
    move-object v0, v4

    :goto_2
    if-eqz v0, :cond_5

    invoke-virtual {v0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_3

    :cond_5
    move-object v0, v4

    :goto_3
    instance-of v1, v0, Ljava/util/Set;

    if-eqz v1, :cond_7

    instance-of v1, v0, LL4/a;

    if-eqz v1, :cond_6

    instance-of v1, v0, LL4/f;

    if-eqz v1, :cond_7

    :cond_6
    check-cast v0, Ljava/util/Set;

    goto :goto_4

    :cond_7
    move-object v0, v4

    :cond_8
    :goto_4
    if-eqz v0, :cond_a

    iget-object v1, p1, Lv0/r;->U:Lv0/w;

    if-nez v1, :cond_9

    new-instance v1, Lv0/w;

    iget-object v5, p1, Lv0/r;->h:Lv0/x;

    invoke-direct {v1, v5}, Lv0/w;-><init>(Lv0/t;)V

    iput-object v1, p1, Lv0/r;->U:Lv0/w;

    :cond_9
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iput-boolean v2, p1, Lv0/r;->q:Z

    iput-boolean v2, p1, Lv0/r;->C:Z

    iget-object v1, p1, Lv0/r;->c:Lv0/C0;

    invoke-virtual {v1}, Lv0/C0;->c()V

    iget-object v1, p1, Lv0/r;->H:Lv0/C0;

    invoke-virtual {v1}, Lv0/C0;->c()V

    iget-object v1, p1, Lv0/r;->I:Lv0/F0;

    iget-object v2, v1, Lv0/F0;->a:Lv0/C0;

    iget-object v5, v2, Lv0/C0;->R:Ljava/util/HashMap;

    iput-object v5, v1, Lv0/F0;->e:Ljava/util/HashMap;

    iget-object v2, v2, Lv0/C0;->S:LO/y;

    iput-object v2, v1, Lv0/F0;->f:LO/y;

    :cond_a
    invoke-virtual {p1, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-nez v1, :cond_b

    if-ne v2, v5, :cond_c

    :cond_b
    new-instance v2, Lh1/c1;

    invoke-direct {v2, p2, v4}, Lh1/c1;-><init>(Lh1/f1;LB4/d;)V

    invoke-virtual {p1, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v2, LK4/e;

    invoke-static {v2, v3, p1}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual {p1, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_d

    if-ne v2, v5, :cond_e

    :cond_d
    new-instance v2, Lh1/d1;

    invoke-direct {v2, p2, v4}, Lh1/d1;-><init>(Lh1/f1;LB4/d;)V

    invoke-virtual {p1, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_e
    check-cast v2, LK4/e;

    invoke-static {v2, v3, p1}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, LG0/g;->a:Lv0/U0;

    invoke-virtual {v1, v0}, Lv0/U0;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v0

    new-instance v1, Lh1/e1;

    iget-object v2, p0, Lh1/e1;->K:LD0/g;

    const/4 v3, 0x0

    invoke-direct {v1, p2, v2, v3}, Lh1/e1;-><init>(Lh1/f1;LD0/g;I)V

    const p2, -0x10b420f1

    invoke-static {p2, v1, p1}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object p2

    const/16 v1, 0x38

    invoke-static {v0, p2, p1, v1}, Lv0/b;->a(Lq/u0;LK4/e;Lv0/r;I)V

    goto :goto_5

    :cond_f
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_5
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    and-int/lit8 v0, p2, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_10

    move v0, v3

    goto :goto_6

    :cond_10
    move v0, v2

    :goto_6
    and-int/2addr p2, v3

    invoke-virtual {p1, p2, v0}, Lv0/r;->R(IZ)Z

    move-result p2

    if-eqz p2, :cond_11

    iget-object p2, p0, Lh1/e1;->J:Lh1/f1;

    iget-object p2, p2, Lh1/f1;->I:Lh1/v;

    iget-object v0, p0, Lh1/e1;->K:LD0/g;

    invoke-static {p2, v0, p1, v2}, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->a(Lh1/v;LD0/g;Lv0/r;I)V

    goto :goto_7

    :cond_11
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_7
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
