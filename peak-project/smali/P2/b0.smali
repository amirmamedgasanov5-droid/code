.class public final LP2/b0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p2, p0, LP2/b0;->a:I

    iput-object p1, p0, LP2/b0;->c:Ljava/lang/Object;

    iput-object p3, p0, LP2/b0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lv0/Y;Lv0/Y;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, LP2/b0;->a:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/b0;->b:Ljava/lang/Object;

    iput-object p2, p0, LP2/b0;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(La1/u;LB4/d;)Ljava/lang/Object;
    .locals 7

    iget v0, p0, LP2/b0;->a:I

    packed-switch v0, :pswitch_data_0

    new-instance v0, LF0/A;

    move-object v1, p1

    check-cast v1, La1/H;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v1

    iget-object v1, v1, Lg1/I;->h0:Lh1/O0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, LF0/A;->J:Ljava/lang/Object;

    new-instance v1, Lq0/B;

    const/4 v2, 0x0

    iget-object v3, p0, LP2/b0;->c:Ljava/lang/Object;

    check-cast v3, LT3/h;

    iget-object v4, p0, LP2/b0;->b:Ljava/lang/Object;

    check-cast v4, Lf0/d0;

    invoke-direct {v1, v3, v0, v4, v2}, Lq0/B;-><init>(LT3/h;LF0/A;Lf0/d0;LB4/d;)V

    invoke-static {p1, v1, p2}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_0
    return-object p1

    :pswitch_0
    new-instance v0, Lf0/C;

    iget-object v1, p0, LP2/b0;->b:Ljava/lang/Object;

    check-cast v1, Lq0/Z;

    const/4 v2, 0x0

    iget-object v3, p0, LP2/b0;->c:Ljava/lang/Object;

    check-cast v3, Lf0/d0;

    invoke-direct {v0, p1, v3, v1, v2}, Lf0/C;-><init>(La1/u;Lf0/d0;Lq0/Z;LB4/d;)V

    invoke-static {v0, p2}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_1

    goto :goto_1

    :cond_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_1
    return-object p1

    :pswitch_1
    new-instance v2, LX2/L;

    iget-object v0, p0, LP2/b0;->c:Ljava/lang/Object;

    check-cast v0, LL2/j;

    const/4 v1, 0x0

    invoke-direct {v2, v0, v1}, LX2/L;-><init>(LL2/j;LB4/d;)V

    new-instance v3, LX2/K;

    iget-object v0, p0, LP2/b0;->b:Ljava/lang/Object;

    check-cast v0, LX2/Q;

    const/4 v1, 0x0

    invoke-direct {v3, v0, v1}, LX2/K;-><init>(LX2/Q;I)V

    const/4 v5, 0x3

    const/4 v1, 0x0

    move-object v0, p1

    move-object v4, p2

    invoke-static/range {v0 .. v5}, LV/x1;->d(La1/u;LM2/a;LK4/f;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_2

    goto :goto_2

    :cond_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_2
    return-object p1

    :pswitch_2
    new-instance v1, Lkotlin/jvm/internal/s;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, Lkotlin/jvm/internal/t;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    new-instance v6, LU2/f;

    iget-object v0, p0, LP2/b0;->b:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Lv0/Y;

    const/4 v5, 0x0

    iget-object v0, p0, LP2/b0;->c:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Landroid/content/Context;

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, LU2/f;-><init>(Lkotlin/jvm/internal/s;Lkotlin/jvm/internal/t;Landroid/content/Context;Lv0/Y;LB4/d;)V

    invoke-static {p1, v6, p2}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_3

    goto :goto_3

    :cond_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_3
    return-object p1

    :pswitch_3
    new-instance v0, LS2/j;

    iget-object v1, p0, LP2/b0;->c:Ljava/lang/Object;

    check-cast v1, Lv0/Y;

    iget-object v2, p0, LP2/b0;->b:Ljava/lang/Object;

    check-cast v2, Lv0/Y;

    const/4 v3, 0x0

    invoke-direct {v0, v2, v1, v3}, LS2/j;-><init>(Lv0/Y;Lv0/Y;LB4/d;)V

    invoke-static {p1, v0, p2}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_4

    goto :goto_4

    :cond_4
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_4
    return-object p1

    :pswitch_4
    new-instance v3, LL2/n;

    iget-object v0, p0, LP2/b0;->c:Ljava/lang/Object;

    check-cast v0, LK4/a;

    iget-object v1, p0, LP2/b0;->b:Ljava/lang/Object;

    check-cast v1, Lv0/Y;

    const/4 v2, 0x3

    invoke-direct {v3, v0, v2, v1}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v5, 0x7

    move-object v0, p1

    move-object v4, p2

    invoke-static/range {v0 .. v5}, LV/x1;->d(La1/u;LM2/a;LK4/f;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_5

    goto :goto_5

    :cond_5
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_5
    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
