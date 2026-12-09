.class public final synthetic LR/J;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Float;LR/F;Ljava/lang/Float;LR/E;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, LR/J;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR/J;->J:Ljava/lang/Object;

    iput-object p2, p0, LR/J;->L:Ljava/lang/Object;

    iput-object p3, p0, LR/J;->K:Ljava/lang/Object;

    iput-object p4, p0, LR/J;->M:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lv0/Y;I)V
    .locals 0

    .line 2
    iput p5, p0, LR/J;->I:I

    iput-object p1, p0, LR/J;->J:Ljava/lang/Object;

    iput-object p2, p0, LR/J;->K:Ljava/lang/Object;

    iput-object p3, p0, LR/J;->L:Ljava/lang/Object;

    iput-object p4, p0, LR/J;->M:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 18

    move-object/from16 v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    sget-object v5, Lx4/n;->a:Lx4/n;

    iget-object v0, v1, LR/J;->J:Ljava/lang/Object;

    iget-object v6, v1, LR/J;->K:Ljava/lang/Object;

    iget-object v7, v1, LR/J;->M:Ljava/lang/Object;

    iget-object v8, v1, LR/J;->L:Ljava/lang/Object;

    iget v9, v1, LR/J;->I:I

    packed-switch v9, :pswitch_data_0

    new-instance v2, LV2/K0;

    check-cast v8, LV2/T0;

    check-cast v7, Lv0/Y;

    check-cast v6, Landroid/content/Context;

    invoke-direct {v2, v6, v8, v7, v3}, LV2/K0;-><init>(Landroid/content/Context;LV2/T0;Lv0/Y;LB4/d;)V

    const/4 v4, 0x3

    check-cast v0, LU4/w;

    invoke-static {v0, v3, v3, v2, v4}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    return-object v5

    :pswitch_0
    check-cast v0, Landroid/content/Context;

    const-string v9, "context"

    invoke-static {v0, v9}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v9

    const-string v0, "workout"

    invoke-virtual {v9, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v10

    check-cast v6, LP2/j0;

    const-string v11, "history"

    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    const-string v12, "[]"

    invoke-interface {v10, v11, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v0, v12}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {v0}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lx4/i;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v12

    if-nez v12, :cond_3

    check-cast v0, Lorg/json/JSONArray;

    new-instance v12, Lorg/json/JSONArray;

    invoke-direct {v12}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v13

    :goto_1
    iget-wide v14, v6, LP2/j0;->a:J

    if-ge v2, v13, :cond_1

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "finishedAt"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v16

    cmp-long v4, v16, v14

    if-eqz v4, :cond_0

    invoke-virtual {v12, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_0
    const/4 v3, 0x1

    add-int/2addr v2, v3

    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    invoke-interface {v10}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {v12}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v11, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    sget-object v0, LJ2/a;->a:LJ2/a;

    invoke-static {}, LJ2/a;->c()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, LJ2/a;->b()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v9}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v2, Lq/c0;

    const/4 v3, 0x4

    invoke-direct {v2, v0, v14, v15, v3}, Lq/c0;-><init>(Ljava/lang/Object;JI)V

    sget-object v0, LJ2/a;->b:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_3
    :goto_2
    check-cast v8, Lv0/Y;

    const/4 v2, 0x0

    invoke-interface {v8, v2}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    check-cast v7, Lv0/d0;

    invoke-virtual {v7}, Lv0/d0;->h()I

    move-result v0

    const/4 v2, 0x1

    add-int/2addr v0, v2

    invoke-virtual {v7, v0}, Lv0/d0;->i(I)V

    return-object v5

    :pswitch_1
    check-cast v6, Lv0/Y;

    invoke-interface {v6}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v9, v4

    check-cast v9, LT2/b;

    move-object v10, v8

    check-cast v10, Lv0/Y;

    invoke-interface {v10}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, LT2/b;

    if-eqz v10, :cond_4

    iget-wide v11, v9, LT2/b;->a:J

    iget-wide v9, v10, LT2/b;->a:J

    cmp-long v9, v11, v9

    if-nez v9, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_5
    invoke-interface {v6, v3}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-interface {v6}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    check-cast v0, LT2/t;

    invoke-virtual {v0, v2}, LT2/t;->b(Ljava/util/List;)V

    check-cast v7, Lv0/Y;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v7, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    return-object v5

    :pswitch_2
    check-cast v8, LR/F;

    iget-object v3, v8, LR/F;->I:Ljava/lang/Float;

    move-object v12, v0

    check-cast v12, Ljava/lang/Float;

    invoke-virtual {v12, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    move-object v13, v6

    check-cast v13, Ljava/lang/Float;

    if-eqz v0, :cond_6

    iget-object v0, v8, LR/F;->J:Ljava/lang/Float;

    invoke-virtual {v13, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    :cond_6
    iput-object v12, v8, LR/F;->I:Ljava/lang/Float;

    iput-object v13, v8, LR/F;->J:Ljava/lang/Float;

    move-object v10, v7

    check-cast v10, LR/E;

    new-instance v0, LR/o0;

    sget-object v11, LR/d;->j:LR/E0;

    const/4 v14, 0x0

    move-object v9, v0

    invoke-direct/range {v9 .. v14}, LR/o0;-><init>(LR/l;LR/E0;Ljava/lang/Object;Ljava/lang/Object;LR/r;)V

    iput-object v0, v8, LR/F;->L:LR/o0;

    iget-object v0, v8, LR/F;->P:LR/I;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v0, v0, LR/I;->b:Lv0/g0;

    invoke-virtual {v0, v3}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iput-boolean v2, v8, LR/F;->M:Z

    const/4 v2, 0x1

    iput-boolean v2, v8, LR/F;->N:Z

    :cond_7
    return-object v5

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
