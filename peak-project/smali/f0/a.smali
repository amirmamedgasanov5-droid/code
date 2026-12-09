.class public final synthetic Lf0/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lf0/a;->I:I

    iput-object p2, p0, Lf0/a;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lf0/a;LT/d;)V
    .locals 0

    .line 2
    const/4 p2, 0x5

    iput p2, p0, Lf0/a;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf0/a;->J:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    iget v0, p0, Lf0/a;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Ljava/util/Map$Entry;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lf0/a;->J:Ljava/lang/Object;

    check-cast v0, Ly4/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    const-string v3, "(this Map)"

    if-ne v2, v0, :cond_0

    move-object v2, v3

    goto :goto_0

    :cond_0
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x3d

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    :goto_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_0
    iget-object v0, p0, Lf0/a;->J:Ljava/lang/Object;

    check-cast v0, Ly4/a;

    if-ne p1, v0, :cond_2

    const-string p1, "(this Collection)"

    goto :goto_2

    :cond_2
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_2
    return-object p1

    :pswitch_1
    check-cast p1, Lv1/I;

    iget-object v2, p1, Lv1/I;->b:Lv1/y;

    new-instance v6, Lv1/I;

    const/4 v1, 0x0

    iget v3, p1, Lv1/I;->c:I

    iget v4, p1, Lv1/I;->d:I

    iget-object v5, p1, Lv1/I;->e:Ljava/lang/Object;

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lv1/I;-><init>(Lv1/n;Lv1/y;IILjava/lang/Object;)V

    iget-object p1, p0, Lf0/a;->J:Ljava/lang/Object;

    check-cast p1, Lv1/o;

    invoke-virtual {p1, v6}, Lv1/o;->a(Lv1/I;)Lv1/L;

    move-result-object p1

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :pswitch_2
    instance-of v0, p1, LF0/E;

    if-eqz v0, :cond_3

    move-object v0, p1

    check-cast v0, LF0/E;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, LF0/E;->g(I)V

    :cond_3
    iget-object v0, p0, Lf0/a;->J:Ljava/lang/Object;

    check-cast v0, LO/M;

    invoke-virtual {v0, p1}, LO/M;->a(Ljava/lang/Object;)Z

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_3
    iget-object v0, p0, Lf0/a;->J:Ljava/lang/Object;

    check-cast v0, Lv0/v0;

    check-cast p1, Ljava/lang/Throwable;

    const-string v1, "Recomposer effect job completed"

    new-instance v2, Ljava/util/concurrent/CancellationException;

    invoke-direct {v2, v1}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    iget-object v1, v0, Lv0/v0;->b:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v3, v0, Lv0/v0;->c:LU4/Y;

    const/4 v4, 0x0

    if-eqz v3, :cond_4

    iget-object v5, v0, Lv0/v0;->t:LX4/P;

    sget-object v6, Lv0/q0;->J:Lv0/q0;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5, v4, v6}, LX4/P;->j(Ljava/lang/Object;Ljava/lang/Object;)Z

    invoke-interface {v3, v2}, LU4/Y;->c(Ljava/util/concurrent/CancellationException;)V

    iput-object v4, v0, Lv0/v0;->q:LU4/g;

    new-instance v2, LZ2/d;

    const/16 v4, 0xa

    invoke-direct {v2, v0, v4, p1}, LZ2/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-interface {v3, v2}, LU4/Y;->p(LK4/c;)LU4/G;

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_4

    :cond_4
    iput-object v2, v0, Lv0/v0;->d:Ljava/lang/Throwable;

    iget-object p1, v0, Lv0/v0;->t:LX4/P;

    sget-object v0, Lv0/q0;->I:Lv0/q0;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1, v4, v0}, LX4/P;->j(Ljava/lang/Object;Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_3
    monitor-exit v1

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :goto_4
    monitor-exit v1

    throw p1

    :pswitch_4
    iget-object v0, p0, Lf0/a;->J:Ljava/lang/Object;

    check-cast v0, Lv0/x;

    invoke-virtual {v0, p1}, Lv0/x;->z(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_5
    check-cast p1, Lw1/g;

    iget-object v0, p0, Lf0/a;->J:Ljava/lang/Object;

    check-cast v0, Lo0/w;

    invoke-virtual {v0, p1}, Lo0/w;->a(Lw1/g;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_6
    check-cast p1, Lv0/H;

    new-instance p1, LH1/b;

    iget-object v0, p0, Lf0/a;->J:Ljava/lang/Object;

    check-cast v0, Lm0/c;

    const/16 v1, 0x10

    invoke-direct {p1, v1, v0}, LH1/b;-><init>(ILjava/lang/Object;)V

    return-object p1

    :pswitch_7
    check-cast p1, Lg1/G0;

    instance-of v0, p1, Ll0/a;

    if-eqz v0, :cond_5

    check-cast p1, Ll0/a;

    iget-object p1, p1, Ll0/a;->W:Lf0/a;

    iget-object v0, p0, Lf0/a;->J:Ljava/lang/Object;

    check-cast v0, Lf0/a;

    invoke-virtual {v0, p1}, Lf0/a;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "TextContextMenuDataNode.TraverseKey key must only be attached to instances of TextContextMenuDataNode."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_8
    check-cast p1, LK4/c;

    iget-object v0, p0, Lf0/a;->J:Ljava/lang/Object;

    check-cast v0, Lh0/a;

    invoke-interface {p1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_9
    check-cast p1, Lh0/a;

    iget-object v0, p0, Lf0/a;->J:Ljava/lang/Object;

    check-cast v0, Ll0/b;

    iget-object v1, v0, Ll0/b;->Y:LX2/f;

    sget-object v2, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-static {v0, v2}, Lg1/f;->i(Lg1/l;Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, LX2/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_a
    check-cast p1, LQ0/d;

    invoke-interface {p1}, LQ0/d;->B0()LB/d;

    move-result-object v0

    invoke-virtual {v0}, LB/d;->j()LO0/s;

    move-result-object v0

    invoke-interface {p1}, LQ0/d;->a()J

    move-result-wide v1

    const/16 v3, 0x20

    shr-long/2addr v1, v3

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    float-to-int v1, v1

    invoke-interface {p1}, LQ0/d;->a()J

    move-result-wide v2

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    long-to-int p1, v2

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    float-to-int p1, p1

    const/4 v2, 0x0

    iget-object v3, p0, Lf0/a;->J:Ljava/lang/Object;

    check-cast v3, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, v2, v2, v1, p1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-static {v0}, LO0/c;->a(LO0/s;)Landroid/graphics/Canvas;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_b
    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v0, p0, Lf0/a;->J:Ljava/lang/Object;

    check-cast v0, Lf0/s0;

    iget-object v1, v0, Lf0/s0;->a:Lv0/c0;

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v2

    add-float/2addr v2, p1

    iget-object v0, v0, Lf0/s0;->b:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v3

    cmpl-float v3, v2, v3

    if-lez v3, :cond_6

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result p1

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v0

    sub-float/2addr p1, v0

    goto :goto_5

    :cond_6
    const/4 v0, 0x0

    cmpg-float v0, v2, v0

    if-gez v0, :cond_7

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result p1

    neg-float p1, p1

    :cond_7
    :goto_5
    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v0

    add-float/2addr v0, p1

    invoke-virtual {v1, v0}, Lv0/c0;->i(F)V

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    return-object p1

    :pswitch_c
    check-cast p1, Lo1/j;

    sget-object v0, Lq0/G;->c:Lo1/w;

    new-instance v7, Lq0/F;

    sget-object v2, Lf0/F;->I:Lf0/F;

    iget-object v1, p0, Lf0/a;->J:Ljava/lang/Object;

    check-cast v1, Lq0/j;

    invoke-interface {v1}, Lq0/j;->a()J

    move-result-wide v3

    sget-object v5, Lq0/E;->J:Lq0/E;

    const/4 v6, 0x1

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lq0/F;-><init>(Lf0/F;JLq0/E;Z)V

    invoke-virtual {p1, v0, v7}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
