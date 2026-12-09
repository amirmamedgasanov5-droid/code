.class public final synthetic LU2/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, LU2/b;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x3

    const/4 v2, 0x1

    sget-object v3, Lx4/n;->a:Lx4/n;

    const/4 v4, 0x0

    iget v5, p0, LU2/b;->I:I

    packed-switch v5, :pswitch_data_0

    sget-object v0, Lu4/a;->e:Lu4/a;

    return-object v0

    :pswitch_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "CompositionLocal LocalLifecycleOwner not present"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_1
    sget-object v0, Lq0/h0;->b:Lq0/g0;

    return-object v0

    :pswitch_2
    sget-object v0, Lq0/K;->a:Lv0/B;

    return-object v4

    :pswitch_3
    sget-object v0, LU4/F;->b:Lb5/d;

    return-object v0

    :pswitch_4
    sget-object v0, Lm0/g;->a:Lv0/B;

    return-object v4

    :pswitch_5
    sget-object v0, Lf0/l;->a:Lv0/U0;

    return-object v4

    :pswitch_6
    sget-object v3, LY2/e;->d:Ljava/lang/String;

    const-string v4, "<this>"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, LR4/k;

    invoke-direct {v4, v2, v3}, LR4/k;-><init>(ILjava/lang/Object;)V

    new-instance v3, LV2/n;

    const/16 v5, 0x1a

    invoke-direct {v3, v5}, LV2/n;-><init>(I)V

    new-instance v5, LR4/f;

    invoke-direct {v5, v4, v1, v3}, LR4/f;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance v3, LV2/n;

    const/16 v4, 0x1b

    invoke-direct {v3, v4}, LV2/n;-><init>(I)V

    new-instance v4, LR4/e;

    invoke-direct {v4, v5, v2, v3}, LR4/e;-><init>(LR4/g;ZLK4/c;)V

    new-instance v2, LV2/n;

    const/16 v3, 0x1c

    invoke-direct {v2, v3}, LV2/n;-><init>(I)V

    new-instance v3, LR4/f;

    invoke-direct {v3, v4, v1, v2}, LR4/f;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance v1, LR/F0;

    const/16 v2, 0xb

    invoke-direct {v1, v2}, LR/F0;-><init>(I)V

    new-instance v2, LR4/e;

    invoke-direct {v2, v3, v0, v1}, LR4/e;-><init>(LR4/g;ZLK4/c;)V

    new-instance v0, LV2/n;

    const/16 v1, 0x1d

    invoke-direct {v0, v1}, LV2/n;-><init>(I)V

    new-instance v1, LR4/b;

    new-instance v3, LR4/d;

    invoke-direct {v3, v2}, LR4/d;-><init>(LR4/e;)V

    invoke-direct {v1, v3, v0}, LR4/b;-><init>(Ljava/util/Iterator;LV2/n;)V

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Ly4/s;->I:Ly4/s;

    goto :goto_1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {v0}, LP3/v5;->d(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_1

    :cond_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    move-object v0, v2

    :goto_1
    return-object v0

    :pswitch_7
    sget-object v0, LY2/e;->c:Lx4/k;

    invoke-virtual {v0}, Lx4/k;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, LY2/b;

    iget-object v3, v3, LY2/b;->d:Ljava/lang/String;

    if-eqz v3, :cond_3

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    const/16 v0, 0xa

    invoke-static {v1, v0}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-static {v0}, Ly4/y;->c(I)I

    move-result v0

    const/16 v2, 0x10

    if-ge v0, v2, :cond_5

    move v0, v2

    :cond_5
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2, v0}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LY2/b;

    iget-object v3, v1, LY2/b;->a:Ljava/lang/String;

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "toLowerCase(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v1, LY2/b;->d:Ljava/lang/String;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_6
    return-object v2

    :pswitch_8
    new-instance v0, LY/A;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    return-object v0

    :pswitch_9
    new-instance v0, LX2/Q;

    invoke-direct {v0}, LX2/Q;-><init>()V

    return-object v0

    :pswitch_a
    return-object v3

    :pswitch_b
    sget-object v0, LX2/q;->a:Ljava/util/List;

    return-object v3

    :pswitch_c
    sget-object v0, Lp4/a;->c:Lp4/a;

    invoke-static {}, Li4/g;->c()Li4/g;

    move-result-object v1

    const-class v2, Lo4/f;

    invoke-virtual {v1, v2}, Li4/g;->a(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo4/f;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lo4/e;

    iget-object v3, v1, Lo4/f;->a:Lo4/g;

    invoke-virtual {v3, v0}, LG0/a;->j(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lo4/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v1, Lo4/f;->b:Li4/d;

    iget-object v1, v1, Li4/d;->a:Ld4/a;

    invoke-interface {v1}, Ld4/a;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/Executor;

    invoke-virtual {v0}, Lp4/a;->b()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, LP3/Y7;->a(Ljava/lang/String;)LP3/V7;

    move-result-object v4

    invoke-direct {v2, v3, v1, v4, v0}, Lo4/e;-><init>(Lo4/a;Ljava/util/concurrent/Executor;LP3/V7;Lp4/a;)V

    return-object v2

    :pswitch_d
    sget v0, LV/K;->a:F

    return-object v3

    :pswitch_e
    sget v0, LV/K;->a:F

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v0

    :pswitch_f
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_10
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_11
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_12
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_13
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_14
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_15
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_16
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_17
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_18
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_19
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_1a
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_1b
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    :pswitch_1c
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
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
