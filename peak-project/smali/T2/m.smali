.class public final LT2/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:LK4/a;


# direct methods
.method public synthetic constructor <init>(LK4/a;I)V
    .locals 0

    iput p2, p0, LT2/m;->a:I

    iput-object p1, p0, LT2/m;->b:LK4/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(La1/u;LB4/d;)Ljava/lang/Object;
    .locals 7

    iget v0, p0, LT2/m;->a:I

    packed-switch v0, :pswitch_data_0

    new-instance v2, LM2/a;

    iget-object v0, p0, LT2/m;->b:LK4/a;

    const/4 v1, 0x7

    invoke-direct {v2, v0, v1}, LM2/a;-><init>(LK4/a;I)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v6, 0xe

    move-object v1, p1

    move-object v5, p2

    invoke-static/range {v1 .. v6}, LV/x1;->d(La1/u;LM2/a;LK4/f;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_0
    return-object p1

    :pswitch_0
    new-instance v0, LX2/p;

    iget-object v1, p0, LT2/m;->b:LK4/a;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, LX2/p;-><init>(LK4/a;LB4/d;)V

    invoke-static {p1, v0, p2}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_1

    goto :goto_1

    :cond_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_1
    return-object p1

    :pswitch_1
    new-instance v3, LM2/a;

    iget-object v0, p0, LT2/m;->b:LK4/a;

    const/4 v1, 0x5

    invoke-direct {v3, v0, v1}, LM2/a;-><init>(LK4/a;I)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v5, 0x7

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
    new-instance v3, LM2/a;

    iget-object v0, p0, LT2/m;->b:LK4/a;

    const/4 v1, 0x4

    invoke-direct {v3, v0, v1}, LM2/a;-><init>(LK4/a;I)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v5, 0x7

    move-object v0, p1

    move-object v4, p2

    invoke-static/range {v0 .. v5}, LV/x1;->d(La1/u;LM2/a;LK4/f;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_3

    goto :goto_3

    :cond_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_3
    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
