.class public final LX2/x0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:LL2/j;

.field public final synthetic c:Lv0/Y;

.field public final synthetic d:Lv0/Y;

.field public final synthetic e:Lv0/Y;


# direct methods
.method public synthetic constructor <init>(LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;I)V
    .locals 0

    iput p5, p0, LX2/x0;->a:I

    iput-object p1, p0, LX2/x0;->b:LL2/j;

    iput-object p2, p0, LX2/x0;->c:Lv0/Y;

    iput-object p3, p0, LX2/x0;->d:Lv0/Y;

    iput-object p4, p0, LX2/x0;->e:Lv0/Y;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(La1/u;LB4/d;)Ljava/lang/Object;
    .locals 7

    iget v0, p0, LX2/x0;->a:I

    packed-switch v0, :pswitch_data_0

    new-instance v0, LX2/y0;

    iget-object v5, p0, LX2/x0;->e:Lv0/Y;

    iget-object v3, p0, LX2/x0;->c:Lv0/Y;

    iget-object v4, p0, LX2/x0;->d:Lv0/Y;

    iget-object v2, p0, LX2/x0;->b:LL2/j;

    const/4 v6, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, LX2/y0;-><init>(LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    invoke-static {p1, v0, p2}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_0
    return-object p1

    :pswitch_0
    new-instance v6, LX2/w0;

    iget-object v4, p0, LX2/x0;->e:Lv0/Y;

    iget-object v2, p0, LX2/x0;->c:Lv0/Y;

    iget-object v3, p0, LX2/x0;->d:Lv0/Y;

    iget-object v1, p0, LX2/x0;->b:LL2/j;

    const/4 v5, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, LX2/w0;-><init>(LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    invoke-static {p1, v6, p2}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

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
