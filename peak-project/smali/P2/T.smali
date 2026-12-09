.class public final synthetic LP2/T;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lv0/Y;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;

.field public final synthetic N:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;LX2/G;Lv0/Y;Lv0/Y;Lv0/Y;)V
    .locals 1

    .line 1
    const/4 v0, 0x2

    iput v0, p0, LP2/T;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/T;->K:Ljava/lang/Object;

    iput-object p2, p0, LP2/T;->L:Ljava/lang/Object;

    iput-object p3, p0, LP2/T;->J:Lv0/Y;

    iput-object p4, p0, LP2/T;->M:Ljava/lang/Object;

    iput-object p5, p0, LP2/T;->N:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lv0/Y;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 2
    iput p6, p0, LP2/T;->I:I

    iput-object p1, p0, LP2/T;->J:Lv0/Y;

    iput-object p2, p0, LP2/T;->K:Ljava/lang/Object;

    iput-object p3, p0, LP2/T;->L:Ljava/lang/Object;

    iput-object p4, p0, LP2/T;->M:Ljava/lang/Object;

    iput-object p5, p0, LP2/T;->N:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 11

    iget v0, p0, LP2/T;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LP2/T;->L:Ljava/lang/Object;

    check-cast v0, LX2/G;

    iget-object v0, v0, LX2/G;->a:Ljava/lang/String;

    iget-object v1, p0, LP2/T;->J:Lv0/Y;

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LX2/H;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v2, p0, LP2/T;->K:Ljava/lang/Object;

    check-cast v2, Landroid/content/Context;

    const-string v3, "c"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    invoke-static {v2, v0}, LX2/r;->n(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    invoke-static {v4, v1}, Ly4/l;->D(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v1

    const/16 v4, 0x8

    invoke-static {v4, v1}, Ly4/l;->K(ILjava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LX2/H;

    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    iget-object v7, v4, LX2/H;->b:[F

    array-length v8, v7

    :goto_1
    if-ge v5, v8, :cond_0

    aget v9, v7, v5

    float-to-double v9, v9

    invoke-virtual {v6, v9, v10}, Lorg/json/JSONArray;->put(D)Lorg/json/JSONArray;

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_0
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    iget v4, v4, LX2/H;->a:F

    float-to-double v7, v4

    const-string v4, "k"

    invoke-virtual {v5, v4, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "t"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "autocount"

    invoke-virtual {v1, v2, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "smp_"

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v0, p0, LP2/T;->M:Ljava/lang/Object;

    check-cast v0, Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, LP2/T;->N:Ljava/lang/Object;

    check-cast v0, Lv0/Y;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    const/4 v0, 0x0

    iget-object v1, p0, LP2/T;->J:Lv0/Y;

    invoke-interface {v1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    new-instance v0, LS2/b;

    iget-object v1, p0, LP2/T;->K:Ljava/lang/Object;

    check-cast v1, Lv0/Y;

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LS2/p;

    new-instance v2, LE0/e;

    iget-object v3, p0, LP2/T;->L:Ljava/lang/Object;

    check-cast v3, LL2/j;

    const/4 v4, 0x5

    invoke-direct {v2, v4, v3}, LE0/e;-><init>(ILjava/lang/Object;)V

    invoke-direct {v0, v1, v2}, LS2/b;-><init>(LS2/p;LE0/e;)V

    iget-object v1, p0, LP2/T;->M:Ljava/lang/Object;

    check-cast v1, Lv0/Y;

    invoke-interface {v1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, LP2/T;->N:Ljava/lang/Object;

    check-cast v0, Lv0/d0;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lv0/d0;->i(I)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1
    iget-object v0, p0, LP2/T;->J:Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    const/4 v2, 0x3

    const/4 v3, 0x0

    iget-object v4, p0, LP2/T;->K:Ljava/lang/Object;

    check-cast v4, LU4/w;

    if-eqz v1, :cond_2

    new-instance v1, LP2/g0;

    iget-object v5, p0, LP2/T;->L:Ljava/lang/Object;

    check-cast v5, LR/c;

    invoke-direct {v1, v5, v0, v3}, LP2/g0;-><init>(LR/c;Lv0/Y;LB4/d;)V

    invoke-static {v4, v3, v3, v1, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    goto :goto_2

    :cond_2
    new-instance v0, LP2/h0;

    iget-object v1, p0, LP2/T;->M:Ljava/lang/Object;

    check-cast v1, LR/c;

    iget-object v5, p0, LP2/T;->N:Ljava/lang/Object;

    check-cast v5, LK4/a;

    invoke-direct {v0, v1, v5, v3}, LP2/h0;-><init>(LR/c;LK4/a;LB4/d;)V

    invoke-static {v4, v3, v3, v0, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :goto_2
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
