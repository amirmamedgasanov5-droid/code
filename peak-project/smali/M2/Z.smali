.class public final LM2/Z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p4, p0, LM2/Z;->a:I

    iput-object p1, p0, LM2/Z;->b:Ljava/lang/Object;

    iput-object p2, p0, LM2/Z;->c:Ljava/lang/Object;

    iput-object p3, p0, LM2/Z;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(La1/u;LB4/d;)Ljava/lang/Object;
    .locals 7

    iget v0, p0, LM2/Z;->a:I

    packed-switch v0, :pswitch_data_0

    new-instance v3, LT2/r;

    iget-object v0, p0, LM2/Z;->d:Ljava/lang/Object;

    check-cast v0, Lv0/Y;

    iget-object v1, p0, LM2/Z;->c:Ljava/lang/Object;

    check-cast v1, Lv0/Y;

    iget-object v2, p0, LM2/Z;->b:Ljava/lang/Object;

    check-cast v2, LU4/w;

    const/4 v4, 0x0

    invoke-direct {v3, v2, v1, v0, v4}, LT2/r;-><init>(LU4/w;Lv0/Y;Lv0/Y;LB4/d;)V

    const/4 v2, 0x0

    const/16 v6, 0xb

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
    new-instance v0, LM2/k0;

    iget-object v1, p0, LM2/Z;->d:Ljava/lang/Object;

    check-cast v1, LM2/c0;

    const/4 v2, 0x0

    iget-object v3, p0, LM2/Z;->b:Ljava/lang/Object;

    check-cast v3, LU4/w;

    iget-object v4, p0, LM2/Z;->c:Ljava/lang/Object;

    check-cast v4, LR/c;

    invoke-direct {v0, v3, v4, v1, v2}, LM2/k0;-><init>(LU4/w;LR/c;LM2/c0;LB4/d;)V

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
    new-instance v0, LM2/Y;

    iget-object v1, p0, LM2/Z;->d:Ljava/lang/Object;

    check-cast v1, Lv0/Y;

    iget-object v2, p0, LM2/Z;->c:Ljava/lang/Object;

    check-cast v2, Lv0/Y;

    iget-object v3, p0, LM2/Z;->b:Ljava/lang/Object;

    check-cast v3, LL2/j;

    const/4 v4, 0x0

    invoke-direct {v0, v3, v2, v1, v4}, LM2/Y;-><init>(LL2/j;Lv0/Y;Lv0/Y;LB4/d;)V

    invoke-static {p1, v0, p2}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_2

    goto :goto_2

    :cond_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_2
    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
