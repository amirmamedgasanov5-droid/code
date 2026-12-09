.class public final synthetic LM2/N;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Z

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;

.field public final synthetic N:Ljava/lang/Object;

.field public final synthetic O:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lf0/T;ZLh1/R0;Lq0/Z;Lw1/u;LV1/g;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, LM2/N;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LM2/N;->K:Ljava/lang/Object;

    iput-boolean p2, p0, LM2/N;->J:Z

    iput-object p3, p0, LM2/N;->L:Ljava/lang/Object;

    iput-object p4, p0, LM2/N;->M:Ljava/lang/Object;

    iput-object p5, p0, LM2/N;->N:Ljava/lang/Object;

    iput-object p6, p0, LM2/N;->O:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(ZLR/c;Lv0/T0;LM2/L;Lv0/Y;Lv0/Y;)V
    .locals 1

    .line 2
    const/4 v0, 0x0

    iput v0, p0, LM2/N;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, LM2/N;->J:Z

    iput-object p2, p0, LM2/N;->K:Ljava/lang/Object;

    iput-object p3, p0, LM2/N;->L:Ljava/lang/Object;

    iput-object p4, p0, LM2/N;->M:Ljava/lang/Object;

    iput-object p5, p0, LM2/N;->N:Ljava/lang/Object;

    iput-object p6, p0, LM2/N;->O:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    iget v0, p0, LM2/N;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Le1/v;

    iget-object v0, p0, LM2/N;->K:Ljava/lang/Object;

    check-cast v0, Lf0/T;

    iput-object p1, v0, Lf0/T;->h:Le1/v;

    invoke-virtual {v0}, Lf0/T;->d()Lf0/v0;

    move-result-object v1

    if-eqz v1, :cond_0

    iput-object p1, v1, Lf0/v0;->b:Le1/v;

    :cond_0
    iget-boolean p1, p0, LM2/N;->J:Z

    if-eqz p1, :cond_5

    invoke-virtual {v0}, Lf0/T;->a()Lf0/G;

    move-result-object p1

    sget-object v1, Lf0/G;->J:Lf0/G;

    iget-object v2, p0, LM2/N;->M:Ljava/lang/Object;

    check-cast v2, Lq0/Z;

    iget-object v3, p0, LM2/N;->N:Ljava/lang/Object;

    move-object v5, v3

    check-cast v5, Lw1/u;

    iget-object v3, v0, Lf0/T;->o:Lv0/g0;

    const/4 v4, 0x0

    const/4 v6, 0x1

    if-ne p1, v1, :cond_2

    iget-object p1, v0, Lf0/T;->l:Lv0/g0;

    invoke-virtual {p1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, LM2/N;->L:Ljava/lang/Object;

    check-cast p1, Lh1/R0;

    check-cast p1, Lh1/z0;

    iget-object p1, p1, Lh1/z0;->a:Lv0/g0;

    invoke-virtual {p1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {v2}, Lq0/Z;->r()V

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Lq0/Z;->o()V

    :goto_0
    invoke-static {v2, v6}, LP3/q0;->b(Lq0/Z;Z)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iget-object v1, v0, Lf0/T;->m:Lv0/g0;

    invoke-virtual {v1, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-static {v2, v4}, LP3/q0;->b(Lq0/Z;Z)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iget-object v1, v0, Lf0/T;->n:Lv0/g0;

    invoke-virtual {v1, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-wide v1, v5, Lw1/u;->b:J

    invoke-static {v1, v2}, Lr1/M;->c(J)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v3, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Lf0/T;->a()Lf0/G;

    move-result-object p1

    sget-object v1, Lf0/G;->K:Lf0/G;

    if-ne p1, v1, :cond_3

    invoke-static {v2, v6}, LP3/q0;->b(Lq0/Z;Z)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v3, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_3
    :goto_1
    iget-object p1, p0, LM2/N;->O:Ljava/lang/Object;

    move-object v6, p1

    check-cast v6, LV1/g;

    invoke-static {v0, v5, v6}, Lf0/O;->r(Lf0/T;Lw1/u;LV1/g;)V

    invoke-virtual {v0}, Lf0/T;->d()Lf0/v0;

    move-result-object p1

    if-eqz p1, :cond_5

    iget-object v1, v0, Lf0/T;->e:Lw1/B;

    if-eqz v1, :cond_5

    invoke-virtual {v0}, Lf0/T;->b()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p1, Lf0/v0;->b:Le1/v;

    if-eqz v0, :cond_5

    invoke-interface {v0}, Le1/v;->T()Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_2

    :cond_4
    iget-object v2, p1, Lf0/v0;->c:Le1/v;

    if-eqz v2, :cond_5

    new-instance v8, LV2/w0;

    const/4 v3, 0x3

    invoke-direct {v8, v3, v0}, LV2/w0;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, LP3/o0;->a(Le1/v;)LN0/c;

    move-result-object v9

    invoke-interface {v0, v2, v4}, Le1/v;->g0(Le1/v;Z)LN0/c;

    move-result-object v10

    iget-object v0, v1, Lw1/B;->a:Lw1/v;

    iget-object v0, v0, Lw1/v;->b:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lw1/B;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v7, p1, Lf0/v0;->a:Lr1/J;

    iget-object v4, v1, Lw1/B;->b:Lw1/p;

    invoke-interface/range {v4 .. v10}, Lw1/p;->h(Lw1/u;LV1/g;Lr1/J;LV2/w0;LN0/c;LN0/c;)V

    :cond_5
    :goto_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, LO0/B;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, LM2/N;->J:Z

    iget-object v1, p0, LM2/N;->L:Ljava/lang/Object;

    check-cast v1, Lv0/T0;

    if-eqz v0, :cond_6

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-object v0, p0, LM2/N;->K:Ljava/lang/Object;

    check-cast v0, LR/c;

    invoke-virtual {v0}, LR/c;->d()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    invoke-static {v4}, LM4/a;->f(F)I

    move-result v4

    invoke-virtual {v0}, LR/c;->e()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-static {v0}, LM4/a;->f(F)I

    move-result v0

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    const/16 v6, 0x64

    int-to-float v6, v6

    mul-float/2addr v5, v6

    invoke-static {v5}, LM4/a;->f(F)I

    move-result v5

    iget-object v6, p0, LM2/N;->N:Ljava/lang/Object;

    check-cast v6, Lv0/Y;

    invoke-interface {v6}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    iget-object v7, p0, LM2/N;->O:Ljava/lang/Object;

    check-cast v7, Lv0/Y;

    invoke-interface {v7}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "t="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " x="

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " v="

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " grow="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " pressed="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " travelling="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "TabAnim"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    sget-object v0, LN2/n;->f:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v0

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    mul-float/2addr v2, v0

    const/high16 v0, 0x3f800000    # 1.0f

    add-float/2addr v2, v0

    iget-object v3, p0, LM2/N;->M:Ljava/lang/Object;

    check-cast v3, LM2/L;

    iget-object v4, v3, LM2/L;->a:Lv0/c0;

    invoke-virtual {v4}, Lv0/c0;->h()F

    move-result v4

    invoke-static {v2, v4}, LM2/e;->b(FF)F

    move-result v4

    invoke-interface {p1, v4}, LO0/B;->s(F)V

    iget-object v3, v3, LM2/L;->a:Lv0/c0;

    invoke-virtual {v3}, Lv0/c0;->h()F

    move-result v3

    invoke-static {v2, v3}, LM2/e;->c(FF)F

    move-result v2

    invoke-interface {p1, v2}, LO0/B;->h(F)V

    new-instance v2, LM2/K;

    invoke-interface {p1}, LO0/B;->g()F

    move-result v3

    invoke-interface {p1}, LO0/B;->r()F

    move-result v4

    invoke-direct {v2, v3, v4}, LM2/K;-><init>(FF)V

    invoke-interface {p1, v2}, LO0/B;->R0(LO0/P;)V

    const/4 v2, 0x1

    invoke-interface {p1, v2}, LO0/B;->w(Z)V

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    const/high16 v2, 0x40200000    # 2.5f

    mul-float/2addr v1, v2

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, LO3/y3;->d(FFF)F

    move-result v1

    sub-float/2addr v0, v1

    invoke-interface {p1, v0}, LO0/B;->f(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
