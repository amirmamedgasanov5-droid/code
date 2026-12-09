.class public final synthetic LV2/Z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Landroid/content/Context;

.field public final synthetic J:LK4/a;

.field public final synthetic K:LK4/a;

.field public final synthetic L:LV2/h0;

.field public final synthetic M:Ljava/lang/String;

.field public final synthetic N:LV2/h0;

.field public final synthetic O:Ljava/lang/String;

.field public final synthetic P:LK4/a;

.field public final synthetic Q:LJ2/g;

.field public final synthetic R:LK4/a;

.field public final synthetic S:LU4/w;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;LK4/a;LK4/a;LV2/h0;Ljava/lang/String;LV2/h0;Ljava/lang/String;LK4/a;LJ2/g;LK4/a;LU4/w;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/Z;->I:Landroid/content/Context;

    iput-object p2, p0, LV2/Z;->J:LK4/a;

    iput-object p3, p0, LV2/Z;->K:LK4/a;

    iput-object p4, p0, LV2/Z;->L:LV2/h0;

    iput-object p5, p0, LV2/Z;->M:Ljava/lang/String;

    iput-object p6, p0, LV2/Z;->N:LV2/h0;

    iput-object p7, p0, LV2/Z;->O:Ljava/lang/String;

    iput-object p8, p0, LV2/Z;->P:LK4/a;

    iput-object p9, p0, LV2/Z;->Q:LJ2/g;

    iput-object p10, p0, LV2/Z;->R:LK4/a;

    iput-object p11, p0, LV2/Z;->S:LU4/w;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v12, p1

    check-cast v12, Lv0/r;

    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    and-int/lit8 v2, v1, 0x3

    const/4 v9, 0x1

    const/4 v10, 0x2

    if-eq v2, v10, :cond_0

    move v2, v9

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    and-int/2addr v1, v9

    invoke-virtual {v12, v1, v2}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v11, v0, LV2/Z;->L:LV2/h0;

    invoke-static {v11}, LV2/g0;->d(LV2/h0;)I

    move-result v1

    if-nez v1, :cond_1

    move v2, v9

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    new-instance v3, LV2/S;

    const/4 v1, 0x5

    invoke-direct {v3, v11, v1}, LV2/S;-><init>(LV2/h0;I)V

    new-instance v1, LV2/b0;

    iget-object v15, v0, LV2/Z;->M:Ljava/lang/String;

    iget-object v8, v0, LV2/Z;->N:LV2/h0;

    iget-object v4, v0, LV2/Z;->P:LK4/a;

    iget-object v5, v0, LV2/Z;->O:Ljava/lang/String;

    iget-object v7, v0, LV2/Z;->I:Landroid/content/Context;

    move-object v14, v1

    move-object/from16 v16, v8

    move-object/from16 v17, v5

    move-object/from16 v18, v7

    move-object/from16 v19, v4

    invoke-direct/range {v14 .. v19}, LV2/b0;-><init>(Ljava/lang/String;LV2/h0;Ljava/lang/String;Landroid/content/Context;LK4/a;)V

    const v4, -0x1c82e2ac

    invoke-static {v4, v1, v12}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v5

    const-string v1, "Profile"

    const/4 v4, 0x0

    const/16 v14, 0x6006

    const/16 v15, 0x8

    move-object v6, v12

    move-object v13, v7

    move v7, v14

    move-object v14, v8

    move v8, v15

    invoke-static/range {v1 .. v8}, LV2/g0;->e(Ljava/lang/String;ZLK4/a;LV2/L;LD0/g;Lv0/r;II)V

    invoke-static {v11}, LV2/g0;->d(LV2/h0;)I

    move-result v1

    if-ne v1, v9, :cond_2

    move v2, v9

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    :goto_2
    new-instance v3, LV2/S;

    const/4 v1, 0x6

    invoke-direct {v3, v11, v1}, LV2/S;-><init>(LV2/h0;I)V

    new-instance v1, LE0/a;

    const/4 v4, 0x6

    invoke-direct {v1, v4, v13}, LE0/a;-><init>(ILjava/lang/Object;)V

    const v4, 0x6be7734b

    invoke-static {v4, v1, v12}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v5

    const-string v1, "units"

    const/4 v4, 0x0

    const/16 v7, 0x6006

    const/16 v8, 0x8

    move-object v6, v12

    invoke-static/range {v1 .. v8}, LV2/g0;->e(Ljava/lang/String;ZLK4/a;LV2/L;LD0/g;Lv0/r;II)V

    invoke-static {v11}, LV2/g0;->d(LV2/h0;)I

    move-result v1

    if-ne v1, v10, :cond_3

    move v2, v9

    goto :goto_3

    :cond_3
    const/4 v2, 0x0

    :goto_3
    new-instance v3, LV2/S;

    const/4 v1, 0x7

    invoke-direct {v3, v11, v1}, LV2/S;-><init>(LV2/h0;I)V

    new-instance v1, LV2/b0;

    iget-object v4, v0, LV2/Z;->R:LK4/a;

    iget-object v5, v0, LV2/Z;->S:LU4/w;

    iget-object v6, v0, LV2/Z;->Q:LJ2/g;

    move-object/from16 v16, v1

    move-object/from16 v17, v14

    move-object/from16 v18, v6

    move-object/from16 v19, v13

    move-object/from16 v20, v4

    move-object/from16 v21, v5

    invoke-direct/range {v16 .. v21}, LV2/b0;-><init>(LV2/h0;LJ2/g;Landroid/content/Context;LK4/a;LU4/w;)V

    const v4, 0x359c874c

    invoke-static {v4, v1, v12}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v5

    const-string v1, "settings"

    const/4 v4, 0x0

    const/16 v7, 0x6006

    const/16 v8, 0x8

    move-object v6, v12

    invoke-static/range {v1 .. v8}, LV2/g0;->e(Ljava/lang/String;ZLK4/a;LV2/L;LD0/g;Lv0/r;II)V

    invoke-static {v13}, LI2/a;->a(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_4

    const v1, -0x421a1691

    invoke-virtual {v12, v1}, Lv0/r;->Z(I)V

    const/4 v7, 0x0

    iget-object v8, v0, LV2/Z;->J:LK4/a;

    const-string v1, "admin console"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v10, 0xd86

    const/16 v11, 0x72

    move-object v9, v12

    invoke-static/range {v1 .. v11}, LV2/g0;->b(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;Lv0/r;II)V

    const/4 v1, 0x0

    :goto_4
    invoke-virtual {v12, v1}, Lv0/r;->p(Z)V

    goto :goto_5

    :cond_4
    const/4 v1, 0x0

    const v2, -0x42c83efc

    invoke-virtual {v12, v2}, Lv0/r;->Z(I)V

    goto :goto_4

    :goto_5
    const/4 v7, 0x0

    iget-object v8, v0, LV2/Z;->K:LK4/a;

    const-string v1, "About"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v10, 0x186

    const/16 v11, 0x7a

    move-object v9, v12

    invoke-static/range {v1 .. v11}, LV2/g0;->b(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;Lv0/r;II)V

    goto :goto_6

    :cond_5
    invoke-virtual {v12}, Lv0/r;->U()V

    :goto_6
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
