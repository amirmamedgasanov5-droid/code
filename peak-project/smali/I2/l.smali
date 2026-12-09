.class public final LI2/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LL/m;LK4/c;Lv0/Y;Lv0/Y;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, LI2/l;->a:I

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LI2/l;->b:Ljava/lang/Object;

    iput-object p2, p0, LI2/l;->e:Ljava/lang/Object;

    iput-object p3, p0, LI2/l;->c:Ljava/lang/Object;

    iput-object p4, p0, LI2/l;->d:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(LU4/w;Lv0/Y;LW/i;Lv0/Y;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, LI2/l;->a:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LI2/l;->b:Ljava/lang/Object;

    iput-object p2, p0, LI2/l;->c:Ljava/lang/Object;

    iput-object p3, p0, LI2/l;->e:Ljava/lang/Object;

    iput-object p4, p0, LI2/l;->d:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lv0/Y;I)V
    .locals 0

    .line 3
    iput p5, p0, LI2/l;->a:I

    iput-object p1, p0, LI2/l;->b:Ljava/lang/Object;

    iput-object p2, p0, LI2/l;->c:Ljava/lang/Object;

    iput-object p3, p0, LI2/l;->d:Ljava/lang/Object;

    iput-object p4, p0, LI2/l;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(La1/u;LB4/d;)Ljava/lang/Object;
    .locals 13

    sget-object v0, Lx4/n;->a:Lx4/n;

    sget-object v1, LC4/a;->I:LC4/a;

    iget-object v2, p0, LI2/l;->d:Ljava/lang/Object;

    iget-object v3, p0, LI2/l;->e:Ljava/lang/Object;

    iget-object v4, p0, LI2/l;->c:Ljava/lang/Object;

    iget-object v5, p0, LI2/l;->b:Ljava/lang/Object;

    iget v6, p0, LI2/l;->a:I

    packed-switch v6, :pswitch_data_0

    new-instance v9, Lf0/o0;

    check-cast v5, LU4/w;

    check-cast v4, Lv0/Y;

    check-cast v3, LW/i;

    const/4 v6, 0x0

    invoke-direct {v9, v5, v4, v3, v6}, Lf0/o0;-><init>(LU4/w;Lv0/Y;LW/i;LB4/d;)V

    new-instance v10, LI2/h;

    check-cast v2, Lv0/Y;

    const/16 v3, 0x14

    invoke-direct {v10, v2, v3}, LI2/h;-><init>(Lv0/Y;I)V

    sget-object v2, LV/x1;->a:LV/U;

    new-instance v11, LV/y0;

    invoke-direct {v11, p1}, LV/y0;-><init>(LD1/c;)V

    new-instance v2, LV/g1;

    const/4 v12, 0x0

    move-object v7, v2

    move-object v8, p1

    invoke-direct/range {v7 .. v12}, LV/g1;-><init>(La1/u;LK4/f;LK4/c;LV/y0;LB4/d;)V

    invoke-static {v2, p2}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    if-ne p1, v1, :cond_1

    move-object v0, p1

    :cond_1
    return-object v0

    :pswitch_0
    new-instance v9, LV/m0;

    move-object v7, v2

    check-cast v7, Lv0/Y;

    check-cast v5, LL/m;

    move-object v6, v3

    check-cast v6, LK4/c;

    move-object v8, v4

    check-cast v8, Lv0/Y;

    const/4 v10, 0x2

    move-object v2, v9

    move-object v3, v5

    move-object v4, v6

    move-object v5, p1

    move-object v6, v8

    move v8, v10

    invoke-direct/range {v2 .. v8}, LV/m0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x7

    move-object v2, p1

    move-object v5, v9

    move-object v6, p2

    invoke-static/range {v2 .. v7}, LV/x1;->d(La1/u;LM2/a;LK4/f;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_2

    move-object v0, p1

    :cond_2
    return-object v0

    :pswitch_1
    new-instance v6, LV2/a;

    check-cast v2, LK4/a;

    check-cast v5, LU4/w;

    check-cast v4, LR/c;

    const/4 v7, 0x4

    invoke-direct {v6, v5, v4, v2, v7}, LV2/a;-><init>(LU4/w;LR/c;LK4/a;I)V

    new-instance v7, LP2/v;

    check-cast v3, Lv0/c0;

    const/4 v2, 0x5

    invoke-direct {v7, v5, v4, v3, v2}, LP2/v;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    sget v2, LV/K;->a:F

    new-instance v3, LR/F0;

    const/16 v2, 0x18

    invoke-direct {v3, v2}, LR/F0;-><init>(I)V

    new-instance v8, LU2/b;

    const/16 v2, 0xf

    invoke-direct {v8, v2}, LU2/b;-><init>(I)V

    new-instance v9, LV/G;

    const/4 v10, 0x0

    move-object v2, v9

    move-object v4, v7

    move-object v5, v6

    move-object v6, v8

    move-object v7, v10

    invoke-direct/range {v2 .. v7}, LV/G;-><init>(LK4/c;LP2/v;LK4/a;LK4/a;LB4/d;)V

    invoke-static {p1, v9, p2}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    goto :goto_1

    :cond_3
    move-object p1, v0

    :goto_1
    if-ne p1, v1, :cond_4

    move-object v0, p1

    :cond_4
    return-object v0

    :pswitch_2
    new-instance v8, LI2/k;

    move-object v6, v2

    check-cast v6, Lv0/Y;

    move-object v7, v3

    check-cast v7, Lv0/Y;

    move-object v3, v5

    check-cast v3, Landroid/view/View;

    check-cast v4, Lv0/Y;

    const/4 v9, 0x0

    move-object v2, v8

    move-object v5, v6

    move-object v6, v7

    move v7, v9

    invoke-direct/range {v2 .. v7}, LI2/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x7

    move-object v2, p1

    move-object v5, v8

    move-object v6, p2

    invoke-static/range {v2 .. v7}, LV/x1;->d(La1/u;LM2/a;LK4/f;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_5

    move-object v0, p1

    :cond_5
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
