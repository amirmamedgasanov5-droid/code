.class public final LY/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p2, p0, LY/p;->I:I

    iput-object p1, p0, LY/p;->J:Ljava/lang/Object;

    iput-object p3, p0, LY/p;->K:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    iget v0, p0, LY/p;->I:I

    packed-switch v0, :pswitch_data_0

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

    if-eqz p2, :cond_3

    iget-object p2, p0, LY/p;->J:Ljava/lang/Object;

    check-cast p2, Lm0/e;

    invoke-virtual {p1, p2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result p2

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-nez p2, :cond_1

    sget-object p2, Lv0/n;->a:Lv0/U;

    if-ne v0, p2, :cond_2

    :cond_1
    new-instance p2, LM0/g;

    const-string v8, "data()Landroidx/compose/foundation/text/contextmenu/data/TextContextMenuData;"

    const/4 v9, 0x0

    const/4 v4, 0x0

    iget-object v0, p0, LY/p;->J:Ljava/lang/Object;

    move-object v5, v0

    check-cast v5, Lm0/e;

    const-class v6, Lm0/e;

    const-string v7, "data"

    const/4 v10, 0x5

    move-object v3, p2

    invoke-direct/range {v3 .. v10}, LM0/g;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    invoke-static {p2}, Lv0/b;->m(LK4/a;)Lv0/E;

    move-result-object v0

    invoke-virtual {p1, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2
    check-cast v0, Lv0/T0;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Li0/c;

    iget-object v0, p0, LY/p;->K:Ljava/lang/Object;

    check-cast v0, Li0/g;

    invoke-static {v0, p2, p1, v2}, Lk0/l;->a(Li0/g;Li0/c;Lv0/r;I)V

    goto :goto_1

    :cond_3
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_1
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

    if-eq v0, v1, :cond_4

    move v0, v3

    goto :goto_2

    :cond_4
    move v0, v2

    :goto_2
    and-int/2addr p2, v3

    invoke-virtual {p1, p2, v0}, Lv0/r;->R(IZ)Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iget-object v0, p0, LY/p;->J:Ljava/lang/Object;

    check-cast v0, LD0/g;

    iget-object v1, p0, LY/p;->K:Ljava/lang/Object;

    check-cast v1, Lb0/W;

    invoke-virtual {v0, v1, p1, p2}, LD0/g;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_5
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    and-int/lit8 v0, p2, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v6, 0x0

    if-eq v0, v1, :cond_6

    move v0, v2

    goto :goto_4

    :cond_6
    move v0, v6

    :goto_4
    and-int/2addr p2, v2

    invoke-virtual {p1, p2, v0}, Lv0/r;->R(IZ)Z

    move-result p2

    if-eqz p2, :cond_c

    iget-object p2, p0, LY/p;->J:Ljava/lang/Object;

    check-cast p2, Lb0/F;

    iget-object v0, p2, Lb0/F;->b:LX2/M0;

    invoke-virtual {v0}, LX2/M0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La0/i;

    iget-object v1, p0, LY/p;->K:Ljava/lang/Object;

    move-object v7, v1

    check-cast v7, Lb0/E;

    iget v1, v7, Lb0/E;->c:I

    invoke-virtual {v0}, La0/i;->c()I

    move-result v2

    iget-object v8, v7, Lb0/E;->a:Ljava/lang/Object;

    const/4 v3, -0x1

    if-ge v1, v2, :cond_8

    invoke-virtual {v0, v1}, La0/i;->d(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    goto :goto_6

    :cond_7
    :goto_5
    move v2, v1

    goto :goto_7

    :cond_8
    :goto_6
    iget-object v1, v0, La0/i;->d:LF0/A;

    invoke-virtual {v1, v8}, LF0/A;->e(Ljava/lang/Object;)I

    move-result v1

    if-eq v1, v3, :cond_7

    iput v1, v7, Lb0/E;->c:I

    goto :goto_5

    :goto_7
    if-eq v2, v3, :cond_9

    const v1, -0x6339ef97

    invoke-virtual {p1, v1}, Lv0/r;->Z(I)V

    iget-object v1, p2, Lb0/F;->a:LE0/d;

    const/4 v5, 0x0

    move-object v3, v8

    move-object v4, p1

    invoke-static/range {v0 .. v5}, Lb0/D;->d(La0/i;Ljava/lang/Object;ILjava/lang/Object;Lv0/r;I)V

    invoke-virtual {p1, v6}, Lv0/r;->p(Z)V

    goto :goto_8

    :cond_9
    const p2, -0x633657e2

    invoke-virtual {p1, p2}, Lv0/r;->Z(I)V

    invoke-virtual {p1, v6}, Lv0/r;->p(Z)V

    :goto_8
    invoke-virtual {p1, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result p2

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-nez p2, :cond_a

    sget-object p2, Lv0/n;->a:Lv0/U;

    if-ne v0, p2, :cond_b

    :cond_a
    new-instance v0, LE0/e;

    const/16 p2, 0x1a

    invoke-direct {v0, p2, v7}, LE0/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v0, LK4/c;

    invoke-static {v8, v0, p1}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    goto :goto_9

    :cond_c
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_9
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    and-int/lit8 v0, p2, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_d

    move v0, v3

    goto :goto_a

    :cond_d
    move v0, v2

    :goto_a
    and-int/2addr p2, v3

    invoke-virtual {p1, p2, v0}, Lv0/r;->R(IZ)Z

    move-result p2

    if-eqz p2, :cond_e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iget-object v0, p0, LY/p;->J:Ljava/lang/Object;

    check-cast v0, LD0/g;

    iget-object v1, p0, LY/p;->K:Ljava/lang/Object;

    check-cast v1, LY/r;

    invoke-virtual {v0, v1, p1, p2}, LD0/g;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b

    :cond_e
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_b
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
