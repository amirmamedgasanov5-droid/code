.class public final LT2/F;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:LK4/c;


# direct methods
.method public synthetic constructor <init>(ILK4/c;)V
    .locals 0

    iput p1, p0, LT2/F;->a:I

    iput-object p2, p0, LT2/F;->b:LK4/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(La1/u;LB4/d;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, LT2/F;->a:I

    packed-switch v0, :pswitch_data_0

    new-instance v0, Lq0/D;

    iget-object v1, p0, LT2/F;->b:LK4/c;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lq0/D;-><init>(LK4/c;LB4/d;)V

    check-cast p1, La1/H;

    invoke-virtual {p1, v0, p2}, La1/H;->k1(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_0
    return-object p1

    :pswitch_0
    new-instance v0, LT2/E;

    iget-object v1, p0, LT2/F;->b:LK4/c;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, LT2/E;-><init>(LK4/c;LB4/d;)V

    invoke-static {p1, v0, p2}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_1

    goto :goto_1

    :cond_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_1
    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
