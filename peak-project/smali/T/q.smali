.class public final LT/q;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, LT/q;->a:I

    iput-object p2, p0, LT/q;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(La1/u;LB4/d;)Ljava/lang/Object;
    .locals 13

    iget v0, p0, LT/q;->a:I

    packed-switch v0, :pswitch_data_0

    new-instance v0, Lf0/Y;

    const/4 v1, 0x0

    iget-object v2, p0, LT/q;->b:Ljava/lang/Object;

    check-cast v2, Lf0/d0;

    invoke-direct {v0, p1, v2, v1}, Lf0/Y;-><init>(La1/u;Lf0/d0;LB4/d;)V

    invoke-static {v0, p2}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    sget-object v0, Lx4/n;->a:Lx4/n;

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    if-ne p1, p2, :cond_1

    move-object v0, p1

    :cond_1
    return-object v0

    :pswitch_0
    new-instance v0, Ln0/a;

    iget-object v1, p0, LT/q;->b:Ljava/lang/Object;

    check-cast v1, Ln0/b;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ln0/a;-><init>(Ln0/b;LB4/d;)V

    invoke-static {p1, v0, p2}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_2

    goto :goto_1

    :cond_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_1
    return-object p1

    :pswitch_1
    new-instance v8, LT/d;

    const-class v3, Ll0/f;

    const-string v4, "tryShowContextMenu"

    const/4 v1, 0x1

    iget-object v0, p0, LT/q;->b:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Ll0/f;

    const-string v5, "tryShowContextMenu-k-4lQ0M(J)V"

    const/4 v6, 0x0

    const/4 v7, 0x7

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, LT/d;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    new-instance v0, Lj0/b;

    const/4 v1, 0x0

    invoke-direct {v0, v8, v1}, Lj0/b;-><init>(LK4/c;LB4/d;)V

    invoke-static {p1, v0, p2}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    sget-object v0, Lx4/n;->a:Lx4/n;

    if-ne p1, p2, :cond_3

    goto :goto_2

    :cond_3
    move-object p1, v0

    :goto_2
    if-ne p1, p2, :cond_4

    move-object v0, p1

    :cond_4
    return-object v0

    :pswitch_2
    new-instance v4, LX2/K;

    iget-object v0, p0, LT/q;->b:Ljava/lang/Object;

    check-cast v0, LX2/Q;

    const/4 v1, 0x1

    invoke-direct {v4, v0, v1}, LX2/K;-><init>(LX2/Q;I)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x7

    move-object v1, p1

    move-object v5, p2

    invoke-static/range {v1 .. v6}, LV/x1;->d(La1/u;LM2/a;LK4/f;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_5

    goto :goto_3

    :cond_5
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_3
    return-object p1

    :pswitch_3
    new-instance v0, LX2/q1;

    iget-object v1, p0, LT/q;->b:Ljava/lang/Object;

    check-cast v1, Lv0/e0;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, LX2/q1;-><init>(Lv0/e0;LB4/d;)V

    check-cast p1, La1/H;

    invoke-virtual {p1, v0, p2}, La1/H;->k1(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_6

    goto :goto_4

    :cond_6
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_4
    return-object p1

    :pswitch_4
    new-instance v0, LJ/g;

    invoke-direct {v0}, LJ/g;-><init>()V

    new-instance v1, Lkotlin/jvm/internal/t;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iget-object v2, p0, LT/q;->b:Ljava/lang/Object;

    check-cast v2, LV/T;

    invoke-static {v2}, Lg1/f;->x(Lg1/m;)Lg1/j0;

    move-result-object v2

    const-wide/16 v3, 0x0

    invoke-virtual {v2, v3, v4}, Lg1/j0;->m(J)J

    move-result-wide v2

    iput-wide v2, v1, Lkotlin/jvm/internal/t;->I:J

    new-instance v7, LA1/a;

    iget-object v2, p0, LT/q;->b:Ljava/lang/Object;

    move-object v6, v2

    check-cast v6, LV/T;

    const/4 v2, 0x5

    invoke-direct {v7, v6, v2, v0}, LA1/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance v8, LE0/f;

    const/4 v2, 0x7

    invoke-direct {v8, v0, p1, v6, v2}, LE0/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    new-instance v9, LV/L;

    const/4 v2, 0x0

    invoke-direct {v9, v6, v2}, LV/L;-><init>(LV/T;I)V

    new-instance v10, LV/L;

    const/4 v2, 0x1

    invoke-direct {v10, v6, v2}, LV/L;-><init>(LV/T;I)V

    new-instance v11, LP2/v;

    const/4 v2, 0x2

    invoke-direct {v11, v6, v1, v0, v2}, LP2/v;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    new-instance v0, LV/M;

    const/4 v12, 0x0

    move-object v4, v0

    move-object v5, p1

    invoke-direct/range {v4 .. v12}, LV/M;-><init>(La1/u;LV/T;LA1/a;LE0/f;LV/L;LV/L;LP2/v;LB4/d;)V

    invoke-static {v0, p2}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_7

    goto :goto_5

    :cond_7
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_5
    return-object p1

    :pswitch_5
    new-instance v0, LT/p;

    iget-object v1, p0, LT/q;->b:Ljava/lang/Object;

    check-cast v1, LT/r;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, LT/p;-><init>(LT/r;LB4/d;)V

    invoke-static {p1, v0, p2}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_8

    goto :goto_6

    :cond_8
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_6
    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
