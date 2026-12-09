.class public abstract LZ2/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LD0/g;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LM2/d;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, LM2/d;-><init>(I)V

    new-instance v1, LD0/g;

    const v2, 0x39bf858a

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    sput-object v1, LZ2/a;->a:LD0/g;

    return-void
.end method

.method public static final a(ILv0/r;)V
    .locals 16

    move/from16 v0, p0

    move-object/from16 v15, p1

    const v1, -0x180af991

    invoke-virtual {v15, v1}, Lv0/r;->b0(I)Lv0/r;

    const/4 v7, 0x0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v7

    :goto_0
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {v15, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_d

    new-array v1, v7, [Lx2/M;

    sget-object v2, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v15, v2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    invoke-static {v1, v7}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    sget-object v3, Ly2/q;->I:Ly2/q;

    new-instance v4, LG1/e;

    const/16 v5, 0x1c

    invoke-direct {v4, v5, v2}, LG1/e;-><init>(ILjava/lang/Object;)V

    new-instance v5, Lo0/p;

    const/4 v6, 0x3

    invoke-direct {v5, v3, v6, v4}, Lo0/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v15, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    sget-object v8, Lv0/n;->a:Lv0/U;

    if-nez v3, :cond_1

    if-ne v4, v8, :cond_2

    :cond_1
    new-instance v4, LH1/G;

    const/16 v3, 0x16

    invoke-direct {v4, v3, v2}, LH1/G;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v15, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2
    move-object v3, v4

    check-cast v3, LK4/a;

    const/4 v6, 0x4

    const/4 v9, 0x0

    move-object v2, v5

    move-object/from16 v4, p1

    move v5, v9

    invoke-static/range {v1 .. v6}, LE0/p;->d([Ljava/lang/Object;Lo0/p;LK4/a;Lv0/r;II)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx2/C;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v8, :cond_3

    new-instance v2, LJ2/g;

    iget-object v3, v1, Lx2/C;->a:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "getApplicationContext(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v2, v3}, LJ2/g;-><init>(Landroid/content/Context;)V

    invoke-virtual {v15, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    check-cast v2, LJ2/g;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v8, :cond_5

    const-string v3, "registered"

    iget-object v4, v2, LJ2/g;->b:Landroid/content/SharedPreferences;

    invoke-interface {v4, v3, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_4

    const-string v3, "home"

    goto :goto_1

    :cond_4
    const-string v3, "auth/register"

    :goto_1
    invoke-virtual {v15, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v3, Ljava/lang/String;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v8, :cond_6

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v4}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v4

    invoke-virtual {v15, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast v4, Lv0/Y;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v8, :cond_7

    new-instance v5, LY2/d;

    const/4 v6, 0x1

    invoke-direct {v5, v6}, LY2/d;-><init>(I)V

    invoke-virtual {v15, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    move-object v6, v5

    check-cast v6, LK4/c;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v8, :cond_8

    new-instance v5, LY2/d;

    const/16 v7, 0x9

    invoke-direct {v5, v7}, LY2/d;-><init>(I)V

    invoke-virtual {v15, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    move-object v7, v5

    check-cast v7, LK4/c;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v8, :cond_9

    new-instance v5, LY2/d;

    const/16 v9, 0xd

    invoke-direct {v5, v9}, LY2/d;-><init>(I)V

    invoke-virtual {v15, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    move-object v9, v5

    check-cast v9, LK4/c;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v8, :cond_a

    new-instance v5, LY2/d;

    const/16 v10, 0x13

    invoke-direct {v5, v10}, LY2/d;-><init>(I)V

    invoke-virtual {v15, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    move-object v10, v5

    check-cast v10, LK4/c;

    invoke-virtual {v15, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v15, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v5, v11

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v5, :cond_b

    if-ne v11, v8, :cond_c

    :cond_b
    new-instance v11, LE0/f;

    const/16 v5, 0x9

    invoke-direct {v11, v1, v2, v4, v5}, LE0/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v15, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v11, LK4/c;

    const/4 v12, 0x0

    const v13, 0x6db0030

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    const/4 v14, 0x0

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v8

    move-object v8, v9

    move-object v9, v10

    move-object v10, v12

    move-object/from16 v12, p1

    invoke-static/range {v1 .. v14}, LP3/r5;->a(Lx2/C;Ljava/lang/String;LH0/q;LH0/d;Ljava/lang/String;LK4/c;LK4/c;LK4/c;LK4/c;LK4/c;LK4/c;Lv0/r;II)V

    goto :goto_2

    :cond_d
    invoke-virtual/range {p1 .. p1}, Lv0/r;->U()V

    :goto_2
    invoke-virtual/range {p1 .. p1}, Lv0/r;->t()Lv0/p0;

    move-result-object v1

    if-eqz v1, :cond_e

    new-instance v2, LI2/d;

    const/16 v3, 0x9

    invoke-direct {v2, v0, v3}, LI2/d;-><init>(II)V

    iput-object v2, v1, Lv0/p0;->d:LK4/e;

    :cond_e
    return-void
.end method
