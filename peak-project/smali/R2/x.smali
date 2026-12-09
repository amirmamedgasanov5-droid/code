.class public final LR2/x;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:J

.field public N:LQ2/f;

.field public O:Landroid/content/Context;

.field public P:Lorg/json/JSONObject;

.field public Q:I

.field public final synthetic R:Landroid/content/Context;

.field public final synthetic S:LJ2/g;

.field public final synthetic T:Lv0/Y;

.field public final synthetic U:LK4/a;

.field public final synthetic V:Lv0/Y;

.field public final synthetic W:Lv0/Y;

.field public final synthetic X:Lv0/Y;

.field public final synthetic Y:Lv0/Y;

.field public final synthetic Z:Lv0/Y;


# direct methods
.method public constructor <init>(Landroid/content/Context;LJ2/g;Lv0/Y;LK4/a;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LR2/x;->R:Landroid/content/Context;

    iput-object p2, p0, LR2/x;->S:LJ2/g;

    iput-object p3, p0, LR2/x;->T:Lv0/Y;

    iput-object p4, p0, LR2/x;->U:LK4/a;

    iput-object p5, p0, LR2/x;->V:Lv0/Y;

    iput-object p6, p0, LR2/x;->W:Lv0/Y;

    iput-object p7, p0, LR2/x;->X:Lv0/Y;

    iput-object p8, p0, LR2/x;->Y:Lv0/Y;

    iput-object p9, p0, LR2/x;->Z:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p10}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 11

    new-instance p2, LR2/x;

    iget-object v8, p0, LR2/x;->Y:Lv0/Y;

    iget-object v9, p0, LR2/x;->Z:Lv0/Y;

    iget-object v1, p0, LR2/x;->R:Landroid/content/Context;

    iget-object v2, p0, LR2/x;->S:LJ2/g;

    iget-object v3, p0, LR2/x;->T:Lv0/Y;

    iget-object v4, p0, LR2/x;->U:LK4/a;

    iget-object v5, p0, LR2/x;->V:Lv0/Y;

    iget-object v6, p0, LR2/x;->W:Lv0/Y;

    iget-object v7, p0, LR2/x;->X:Lv0/Y;

    move-object v0, p2

    move-object v10, p1

    invoke-direct/range {v0 .. v10}, LR2/x;-><init>(Landroid/content/Context;LJ2/g;Lv0/Y;LK4/a;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    const/4 v1, 0x4

    sget-object v2, LC4/a;->I:LC4/a;

    iget v3, v0, LR2/x;->Q:I

    iget-object v4, v0, LR2/x;->Y:Lv0/Y;

    const/4 v5, 0x1

    sget-object v6, LR2/b;->I:LR2/b;

    const/4 v7, 0x3

    iget-object v8, v0, LR2/x;->R:Landroid/content/Context;

    const/4 v9, 0x2

    iget-object v10, v0, LR2/x;->Z:Lv0/Y;

    const/4 v11, 0x0

    if-eqz v3, :cond_4

    if-eq v3, v5, :cond_3

    if-eq v3, v9, :cond_2

    if-eq v3, v7, :cond_1

    if-ne v3, v1, :cond_0

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-object v2, v0, LR2/x;->P:Lorg/json/JSONObject;

    iget-object v3, v0, LR2/x;->O:Landroid/content/Context;

    iget-object v6, v0, LR2/x;->N:LQ2/f;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_2
    iget-wide v8, v0, LR2/x;->M:J

    iget-object v3, v0, LR2/x;->O:Landroid/content/Context;

    iget-object v6, v0, LR2/x;->N:LQ2/f;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-wide v12, v8

    move-object/from16 v8, p1

    goto :goto_1

    :cond_3
    iget-wide v12, v0, LR2/x;->M:J

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v3, p1

    goto :goto_0

    :cond_4
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    sget-object v3, LQ2/b;->a:LQ2/b;

    iput-wide v12, v0, LR2/x;->M:J

    iput v5, v0, LR2/x;->Q:I

    invoke-virtual {v3, v8, v0}, LQ2/b;->a(Landroid/content/Context;LD4/c;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_5

    return-object v2

    :cond_5
    :goto_0
    check-cast v3, LQ2/f;

    instance-of v14, v3, LQ2/e;

    if-eqz v14, :cond_f

    move-object v6, v3

    check-cast v6, LQ2/e;

    iget-object v6, v6, LQ2/e;->a:LQ2/g;

    iget-object v14, v0, LR2/x;->T:Lv0/Y;

    iget-object v6, v6, LQ2/g;->b:Ljava/lang/String;

    invoke-interface {v14, v6}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v8}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    sget-object v8, LU4/F;->b:Lb5/d;

    new-instance v14, LR2/w;

    move-object v15, v3

    check-cast v15, LQ2/e;

    invoke-direct {v14, v6, v15, v11}, LR2/w;-><init>(Landroid/content/Context;LQ2/e;LB4/d;)V

    iput-object v3, v0, LR2/x;->N:LQ2/f;

    iput-object v6, v0, LR2/x;->O:Landroid/content/Context;

    iput-wide v12, v0, LR2/x;->M:J

    iput v9, v0, LR2/x;->Q:I

    invoke-static {v8, v14, v0}, LU4/y;->y(LB4/i;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v2, :cond_6

    return-object v2

    :cond_6
    move-object/from16 v18, v6

    move-object v6, v3

    move-object/from16 v3, v18

    :goto_1
    check-cast v8, Lorg/json/JSONObject;

    const/16 v9, 0x258

    int-to-long v14, v9

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    sub-long v16, v16, v12

    sub-long v14, v14, v16

    const-wide/16 v16, 0x0

    cmp-long v9, v14, v16

    if-lez v9, :cond_8

    iput-object v6, v0, LR2/x;->N:LQ2/f;

    iput-object v3, v0, LR2/x;->O:Landroid/content/Context;

    iput-object v8, v0, LR2/x;->P:Lorg/json/JSONObject;

    iput-wide v12, v0, LR2/x;->M:J

    iput v7, v0, LR2/x;->Q:I

    invoke-static {v14, v15, v0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v2, :cond_7

    return-object v2

    :cond_7
    move-object v2, v8

    :goto_2
    move-object v8, v2

    :cond_8
    sget-object v2, LJ2/a;->a:LJ2/a;

    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v3}, LJ2/a;->j(Landroid/content/Context;)V

    iget-object v2, v0, LR2/x;->V:Lv0/Y;

    if-eqz v8, :cond_9

    check-cast v6, LQ2/e;

    iget-object v1, v6, LQ2/e;->a:LQ2/g;

    iget-object v3, v0, LR2/x;->S:LJ2/g;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, "name"

    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "username"

    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v11, "age"

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v12

    const-string v13, "workoutsPerWeek"

    invoke-virtual {v8, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    const-string v14, "prefs"

    iget-object v3, v3, LJ2/g;->b:Landroid/content/SharedPreferences;

    invoke-static {v3, v14}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v14, "profileDirty"

    invoke-interface {v3, v14}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v14, "registered"

    invoke-interface {v3, v14, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v5, "email"

    iget-object v1, v1, LQ2/g;->b:Ljava/lang/String;

    invoke-interface {v3, v5, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v3, v4, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v3, v7, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v3, v11, v12}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v3, v13, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance v1, LM2/f;

    iget-object v3, v0, LR2/x;->U:LK4/a;

    const/4 v4, 0x5

    invoke-direct {v1, v3, v4}, LM2/f;-><init>(LK4/a;I)V

    invoke-interface {v2, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto :goto_5

    :cond_9
    check-cast v6, LQ2/e;

    iget-object v3, v6, LQ2/e;->a:LQ2/g;

    iget-object v3, v3, LQ2/g;->c:Ljava/lang/String;

    if-eqz v3, :cond_b

    invoke-static {v3}, LR2/q;->e(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_a

    goto :goto_3

    :cond_a
    move-object v3, v11

    :goto_3
    if-eqz v3, :cond_b

    iget-object v5, v0, LR2/x;->W:Lv0/Y;

    invoke-interface {v5, v3}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_b
    iget-object v3, v6, LQ2/e;->a:LQ2/g;

    const/16 v5, 0x40

    iget-object v3, v3, LQ2/g;->b:Ljava/lang/String;

    const-string v6, "<this>"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "missingDelimiterValue"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v6, 0x6

    const/4 v7, 0x0

    invoke-static {v3, v5, v7, v7, v6}, LS4/j;->p(Ljava/lang/CharSequence;CIZI)I

    move-result v5

    const/4 v6, -0x1

    if-ne v5, v6, :cond_c

    goto :goto_4

    :cond_c
    invoke-virtual {v3, v7, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const-string v5, "substring(...)"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_4
    sget-object v5, LR2/q;->a:LS4/i;

    sget-object v5, LR2/q;->d:LS4/i;

    invoke-virtual {v5, v3}, LS4/i;->a(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_d

    move-object v11, v3

    :cond_d
    if-eqz v11, :cond_e

    iget-object v3, v0, LR2/x;->X:Lv0/Y;

    invoke-interface {v3, v11}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_e
    new-instance v3, LI2/e;

    invoke-direct {v3, v4, v10, v1}, LI2/e;-><init>(Lv0/Y;Lv0/Y;I)V

    invoke-interface {v2, v3}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :goto_5
    sget-object v1, LR2/b;->K:LR2/b;

    invoke-interface {v10, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto :goto_7

    :cond_f
    sget-object v7, LQ2/c;->a:LQ2/c;

    invoke-static {v3, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_10

    invoke-interface {v10, v6}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto :goto_7

    :cond_10
    instance-of v7, v3, LQ2/d;

    if-eqz v7, :cond_13

    sget-object v7, LK2/c;->a:Lv0/g0;

    check-cast v3, LQ2/d;

    iget-object v3, v3, LQ2/d;->a:Ljava/lang/String;

    invoke-static {v3}, LK2/c;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v3, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    const-string v3, "446273687819-n3mrt7eb4nmvpm4amrland2ajbpbgsnp.apps.googleusercontent.com"

    invoke-static {v3}, LS4/j;->r(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_11

    sget-object v1, LR2/y;->J:LR2/y;

    invoke-interface {v4, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-interface {v10, v6}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto :goto_7

    :cond_11
    sget-object v3, LR2/b;->L:LR2/b;

    invoke-interface {v10, v3}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iput-object v11, v0, LR2/x;->N:LQ2/f;

    iput-wide v12, v0, LR2/x;->M:J

    iput v1, v0, LR2/x;->Q:I

    const-wide/16 v3, 0x384

    invoke-static {v3, v4, v0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v2, :cond_12

    return-object v2

    :cond_12
    :goto_6
    invoke-interface {v10, v6}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :goto_7
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :cond_13
    new-instance v1, LD2/c;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LR2/x;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LR2/x;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LR2/x;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
